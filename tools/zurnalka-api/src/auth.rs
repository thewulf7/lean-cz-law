use argon2::password_hash::SaltString;
use argon2::{Argon2, PasswordHash, PasswordHasher, PasswordVerifier};
use axum::extract::{Request, State};
use axum::http::{HeaderMap, Method};
use axum::middleware::Next;
use axum::response::{IntoResponse, Response};
use base64::engine::general_purpose::URL_SAFE_NO_PAD;
use base64::Engine;
use chrono::{Duration, SecondsFormat, Utc};
use rand::rngs::OsRng;
use rand::RngCore;
use rusqlite::{params, Connection, OptionalExtension};
use sha2::{Digest, Sha256};

use crate::db::{now_rfc3339, run_db, DbPool};
use crate::models::{ApiError, PrivateUserDto};
use crate::ratelimit::{extract_client_ip, RateBucket};
use crate::AppState;

pub const SESSION_COOKIE_NAME: &str = "zurnalka_session";
pub const OAUTH_STATE_COOKIE_NAME: &str = "zurnalka_oauth_state";
pub const SESSION_TTL_DAYS: i64 = 14;
pub const SESSION_MAX_AGE_SECS: i64 = SESSION_TTL_DAYS * 86_400;

#[derive(Debug, Clone)]
pub struct AuthenticatedUser {
    pub user: PrivateUserDto,
    pub token_hash: String,
}

pub fn hash_password(password: &str) -> Result<String, ApiError> {
    let salt = SaltString::generate(&mut OsRng);
    Argon2::default()
        .hash_password(password.as_bytes(), &salt)
        .map(|h| h.to_string())
        .map_err(|e| ApiError::internal(format!("Password hashing failed: {e}")))
}

pub fn verify_password(password: &str, password_hash: &str) -> bool {
    let Ok(parsed) = PasswordHash::new(password_hash) else {
        return false;
    };
    Argon2::default()
        .verify_password(password.as_bytes(), &parsed)
        .is_ok()
}

pub fn generate_opaque_token() -> String {
    let mut bytes = [0u8; 32];
    OsRng.fill_bytes(&mut bytes);
    URL_SAFE_NO_PAD.encode(bytes)
}

pub fn generate_hex_token(len_bytes: usize) -> String {
    let mut bytes = vec![0u8; len_bytes];
    OsRng.fill_bytes(&mut bytes);
    hex::encode(bytes)
}

pub fn hash_token(token: &str) -> String {
    let mut hasher = Sha256::new();
    hasher.update(token.as_bytes());
    hex::encode(hasher.finalize())
}

pub fn create_session_in_db(conn: &Connection, user_id: &str) -> Result<String, ApiError> {
    let raw_token = generate_opaque_token();
    let token_hash = hash_token(&raw_token);
    let now = Utc::now();
    let created_at = now.to_rfc3339_opts(SecondsFormat::Secs, true);
    let expires_at =
        (now + Duration::days(SESSION_TTL_DAYS)).to_rfc3339_opts(SecondsFormat::Secs, true);

    conn.execute(
        "INSERT INTO sessions (token_hash, user_id, created_at, expires_at, revoked_at)
         VALUES (?1, ?2, ?3, ?4, NULL)",
        params![token_hash, user_id, created_at, expires_at],
    )
    .map_err(|e| ApiError::internal(format!("Failed to create session: {e}")))?;

    Ok(raw_token)
}

pub fn build_session_cookie(token: &str, secure: bool) -> String {
    if secure {
        format!(
            "{SESSION_COOKIE_NAME}={token}; HttpOnly; Path=/; SameSite=Lax; Secure; Max-Age={SESSION_MAX_AGE_SECS}"
        )
    } else {
        format!(
            "{SESSION_COOKIE_NAME}={token}; HttpOnly; Path=/; SameSite=Lax; Max-Age={SESSION_MAX_AGE_SECS}"
        )
    }
}

pub fn build_clear_session_cookie(secure: bool) -> String {
    if secure {
        format!("{SESSION_COOKIE_NAME}=; HttpOnly; Path=/; SameSite=Lax; Secure; Max-Age=0")
    } else {
        format!("{SESSION_COOKIE_NAME}=; HttpOnly; Path=/; SameSite=Lax; Max-Age=0")
    }
}

pub fn build_oauth_state_cookie(state: &str, secure: bool) -> String {
    if secure {
        format!("{OAUTH_STATE_COOKIE_NAME}={state}; HttpOnly; Path=/; SameSite=Lax; Secure; Max-Age=600")
    } else {
        format!("{OAUTH_STATE_COOKIE_NAME}={state}; HttpOnly; Path=/; SameSite=Lax; Max-Age=600")
    }
}

pub fn build_clear_oauth_state_cookie(secure: bool) -> String {
    if secure {
        format!("{OAUTH_STATE_COOKIE_NAME}=; HttpOnly; Path=/; SameSite=Lax; Secure; Max-Age=0")
    } else {
        format!("{OAUTH_STATE_COOKIE_NAME}=; HttpOnly; Path=/; SameSite=Lax; Max-Age=0")
    }
}

pub fn extract_cookie(headers: &HeaderMap, name: &str) -> Option<String> {
    for hv in headers.get_all(axum::http::header::COOKIE) {
        let Ok(cookie_str) = hv.to_str() else {
            continue;
        };
        for part in cookie_str.split(';') {
            let trimmed = part.trim();
            if let Some((k, v)) = trimmed.split_once('=') {
                if k.trim() == name {
                    let val = v.trim();
                    if !val.is_empty() {
                        return Some(val.to_string());
                    }
                }
            }
        }
    }
    None
}

pub async fn resolve_session(
    pool: &DbPool,
    headers: &HeaderMap,
) -> Result<Option<AuthenticatedUser>, ApiError> {
    let Some(raw_token) = extract_cookie(headers, SESSION_COOKIE_NAME) else {
        return Ok(None);
    };
    let token_hash = hash_token(&raw_token);
    let now = now_rfc3339();

    run_db(pool, move |conn| {
        let row = conn
            .query_row(
                "SELECT u.id, u.email, u.display_name, u.bio, u.role, u.status, u.created_at
                 FROM sessions s
                 JOIN users u ON u.id = s.user_id
                 WHERE s.token_hash = ?1
                   AND s.revoked_at IS NULL
                   AND s.expires_at > ?2
                   AND u.status = 'active'",
                params![token_hash, now],
                |r| {
                    Ok(PrivateUserDto {
                        id: r.get(0)?,
                        email: r.get(1)?,
                        display_name: r.get(2)?,
                        bio: r.get(3)?,
                        role: r.get(4)?,
                        status: r.get(5)?,
                        created_at: r.get(6)?,
                    })
                },
            )
            .optional()
            .map_err(|e| ApiError::internal(format!("Session lookup failed: {e}")))?;

        Ok(row.map(|user| AuthenticatedUser { user, token_hash }))
    })
    .await
}

pub async fn require_auth(
    pool: &DbPool,
    headers: &HeaderMap,
) -> Result<AuthenticatedUser, ApiError> {
    resolve_session(pool, headers)
        .await?
        .ok_or_else(|| ApiError::unauthorized("Authentication required"))
}

pub async fn require_reviewer(
    pool: &DbPool,
    headers: &HeaderMap,
) -> Result<AuthenticatedUser, ApiError> {
    let auth = require_auth(pool, headers).await?;
    if matches!(auth.user.role.as_str(), "reviewer" | "admin") {
        Ok(auth)
    } else {
        Err(ApiError::forbidden("Reviewer or admin role required"))
    }
}

pub async fn require_admin(
    pool: &DbPool,
    headers: &HeaderMap,
) -> Result<AuthenticatedUser, ApiError> {
    let auth = require_auth(pool, headers).await?;
    if auth.user.role == "admin" {
        Ok(auth)
    } else {
        Err(ApiError::forbidden("Admin role required"))
    }
}

pub async fn csrf_middleware(State(state): State<AppState>, req: Request, next: Next) -> Response {
    let is_mutation = matches!(
        *req.method(),
        Method::POST | Method::PUT | Method::PATCH | Method::DELETE
    );
    if is_mutation {
        let valid_xrw = req
            .headers()
            .get("x-requested-with")
            .and_then(|v| v.to_str().ok())
            .map(|v| v.trim() == "fetch")
            .unwrap_or(false);

        if !valid_xrw {
            return ApiError::forbidden("Missing or invalid X-Requested-With header")
                .into_response();
        }

        if let Some(expected_origin) = state.config.public_origin.as_deref() {
            if let Some(origin) = req.headers().get(axum::http::header::ORIGIN) {
                let origin_str = origin.to_str().unwrap_or("").trim().trim_end_matches('/');
                let expected = expected_origin.trim().trim_end_matches('/');
                if origin_str != expected {
                    return ApiError::forbidden("Origin mismatch").into_response();
                }
            }
        }
    }

    next.run(req).await
}

pub async fn rate_limit_middleware(
    State(state): State<AppState>,
    req: Request,
    next: Next,
) -> Response {
    let is_mutation = matches!(
        *req.method(),
        Method::POST | Method::PUT | Method::PATCH | Method::DELETE
    );
    if is_mutation {
        let path = req.uri().path();
        let bucket = if matches!(
            path,
            "/auth/login" | "/auth/register" | "/api/v1/auth/login" | "/api/v1/auth/register"
        ) {
            RateBucket::Auth
        } else {
            RateBucket::Write
        };
        let ip = extract_client_ip(req.headers());
        if let Err(retry_after) = state.rate_limiter.check(bucket, &ip) {
            return ApiError::too_many_requests(retry_after).into_response();
        }
    }

    next.run(req).await
}
