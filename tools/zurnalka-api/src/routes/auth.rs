use axum::extract::{Query, State};
use axum::http::{header, HeaderMap, HeaderValue, StatusCode};
use axum::response::{IntoResponse, Redirect, Response};
use axum::Json;
use rusqlite::{params, OptionalExtension};
use serde::Deserialize;
use serde_json::json;
use uuid::Uuid;

use crate::auth::{
    build_clear_oauth_state_cookie, build_clear_session_cookie, build_oauth_state_cookie,
    build_session_cookie, create_session_in_db, extract_cookie, generate_hex_token, hash_password,
    hash_token, require_auth, verify_password, OAUTH_STATE_COOKIE_NAME, SESSION_COOKIE_NAME,
};
use crate::db::{is_unique_violation, now_rfc3339, run_db};
use crate::models::{
    validate_bio, validate_display_name, validate_email, validate_password, ApiError,
    PrivateUserDto,
};
use crate::AppState;

#[derive(Debug, Deserialize)]
pub struct RegisterRequest {
    pub email: String,
    pub display_name: String,
    pub password: String,
    #[serde(default)]
    pub bio: Option<String>,
}

#[derive(Debug, Deserialize)]
pub struct LoginRequest {
    pub email: String,
    pub password: String,
}

#[derive(Debug, Deserialize)]
pub struct UpdateMeRequest {
    #[serde(default)]
    pub display_name: Option<String>,
    #[serde(default)]
    pub bio: Option<String>,
    #[serde(default)]
    pub current_password: Option<String>,
    #[serde(default)]
    pub new_password: Option<String>,
}

#[derive(Debug, Deserialize)]
pub struct GithubCallbackQuery {
    pub code: Option<String>,
    pub state: Option<String>,
}

#[derive(Debug, Deserialize)]
struct GithubTokenResponse {
    access_token: Option<String>,
}

#[derive(Debug, Deserialize)]
struct GithubUserResponse {
    id: i64,
    login: String,
    name: Option<String>,
    email: Option<String>,
}

#[derive(Debug, Deserialize)]
struct GithubEmailEntry {
    email: String,
    primary: bool,
    verified: bool,
}

pub async fn providers(State(state): State<AppState>) -> Json<serde_json::Value> {
    Json(json!({
        "local": true,
        "github": state.config.github_oauth_enabled(),
    }))
}

pub async fn me(
    State(state): State<AppState>,
    headers: HeaderMap,
) -> Result<Json<PrivateUserDto>, ApiError> {
    let auth = require_auth(&state.pool, &headers).await?;
    Ok(Json(auth.user))
}

pub async fn register(
    State(state): State<AppState>,
    Json(req): Json<RegisterRequest>,
) -> Result<Response, ApiError> {
    let email = validate_email(&req.email)?;
    let display_name = validate_display_name(&req.display_name)?;
    validate_password(&req.password)?;
    let bio = validate_bio(req.bio.as_deref().unwrap_or(""))?;

    let password_raw = req.password;
    let password_hash = tokio::task::spawn_blocking(move || hash_password(&password_raw))
        .await
        .map_err(|e| ApiError::internal(format!("Hash task failed: {e}")))??;

    let secure_cookies = state.config.secure_cookies;
    let (user, raw_token) = run_db(&state.pool, move |conn| {
        let id = Uuid::new_v4().to_string();
        let now = now_rfc3339();

        let res = conn.execute(
            "INSERT INTO users (id, email, display_name, bio, password_hash, role, status, created_at, updated_at)
             VALUES (?1, ?2, ?3, ?4, ?5, 'user', 'active', ?6, ?6)",
            params![id, email, display_name, bio, password_hash, now],
        );

        if let Err(err) = res {
            if is_unique_violation(&err) {
                return Err(ApiError::conflict("Email or display name is already taken"));
            }
            return Err(ApiError::internal(format!("Failed to register user: {err}")));
        }

        let token = create_session_in_db(conn, &id)?;
        let user = PrivateUserDto {
            id,
            email,
            display_name,
            bio,
            role: "user".to_string(),
            status: "active".to_string(),
            created_at: now,
        };
        Ok((user, token))
    })
    .await?;

    let cookie = build_session_cookie(&raw_token, secure_cookies);
    let mut resp = (StatusCode::CREATED, Json(user)).into_response();
    if let Ok(hv) = HeaderValue::from_str(&cookie) {
        resp.headers_mut().insert(header::SET_COOKIE, hv);
    }
    Ok(resp)
}

pub async fn login(
    State(state): State<AppState>,
    Json(req): Json<LoginRequest>,
) -> Result<Response, ApiError> {
    let email = req.email.trim().to_ascii_lowercase();
    let password = req.password;
    if email.is_empty() || password.is_empty() {
        return Err(ApiError::unauthorized("Invalid email or password"));
    }

    let secure_cookies = state.config.secure_cookies;
    let (user, raw_token) = run_db(&state.pool, move |conn| {
        let row = conn
            .query_row(
                "SELECT id, email, display_name, bio, password_hash, role, status, created_at
                 FROM users
                 WHERE email = ?1",
                params![email],
                |r| {
                    Ok((
                        PrivateUserDto {
                            id: r.get(0)?,
                            email: r.get(1)?,
                            display_name: r.get(2)?,
                            bio: r.get(3)?,
                            role: r.get(5)?,
                            status: r.get(6)?,
                            created_at: r.get(7)?,
                        },
                        r.get::<_, Option<String>>(4)?,
                    ))
                },
            )
            .optional()
            .map_err(|e| ApiError::internal(format!("Login query failed: {e}")))?;

        let Some((user, password_hash_opt)) = row else {
            return Err(ApiError::unauthorized("Invalid email or password"));
        };

        let Some(password_hash) = password_hash_opt else {
            return Err(ApiError::unauthorized("Invalid email or password"));
        };

        if !verify_password(&password, &password_hash) {
            return Err(ApiError::unauthorized("Invalid email or password"));
        }

        if user.status == "suspended" {
            return Err(ApiError::forbidden("Account is suspended"));
        }

        let token = create_session_in_db(conn, &user.id)?;
        Ok((user, token))
    })
    .await?;

    let cookie = build_session_cookie(&raw_token, secure_cookies);
    let mut resp = (StatusCode::OK, Json(user)).into_response();
    if let Ok(hv) = HeaderValue::from_str(&cookie) {
        resp.headers_mut().insert(header::SET_COOKIE, hv);
    }
    Ok(resp)
}

pub async fn logout(
    State(state): State<AppState>,
    headers: HeaderMap,
) -> Result<Response, ApiError> {
    if let Some(raw_token) = extract_cookie(&headers, SESSION_COOKIE_NAME) {
        let token_hash = hash_token(&raw_token);
        run_db(&state.pool, move |conn| {
            let now = now_rfc3339();
            conn.execute(
                "UPDATE sessions SET revoked_at = ?1 WHERE token_hash = ?2 AND revoked_at IS NULL",
                params![now, token_hash],
            )
            .map_err(|e| ApiError::internal(format!("Failed to revoke session: {e}")))?;
            Ok(())
        })
        .await?;
    }

    let clear_cookie = build_clear_session_cookie(state.config.secure_cookies);
    let mut resp = StatusCode::NO_CONTENT.into_response();
    if let Ok(hv) = HeaderValue::from_str(&clear_cookie) {
        resp.headers_mut().insert(header::SET_COOKIE, hv);
    }
    Ok(resp)
}

pub async fn update_me(
    State(state): State<AppState>,
    headers: HeaderMap,
    Json(req): Json<UpdateMeRequest>,
) -> Result<Json<PrivateUserDto>, ApiError> {
    let auth = require_auth(&state.pool, &headers).await?;

    let new_display_name = match req.display_name {
        Some(ref dn) => Some(validate_display_name(dn)?),
        None => None,
    };
    let new_bio = match req.bio {
        Some(ref b) => Some(validate_bio(b)?),
        None => None,
    };

    if let Some(ref new_pw) = req.new_password {
        validate_password(new_pw)?;
        if req.current_password.as_deref().unwrap_or("").is_empty() {
            return Err(ApiError::bad_request(
                "current_password is required to change password",
            ));
        }
    }

    let user_id = auth.user.id.clone();
    let current_token_hash = auth.token_hash.clone();
    let current_password = req.current_password;
    let new_password = req.new_password;

    let updated = run_db(&state.pool, move |conn| {
        let now = now_rfc3339();

        let (cur_display_name, cur_bio, cur_pw_hash): (String, String, Option<String>) = conn
            .query_row(
                "SELECT display_name, bio, password_hash FROM users WHERE id = ?1",
                params![user_id],
                |r| Ok((r.get(0)?, r.get(1)?, r.get(2)?)),
            )
            .map_err(|e| ApiError::internal(format!("Failed to load user: {e}")))?;

        let mut next_pw_hash = cur_pw_hash.clone();
        let mut password_changed = false;

        if let Some(ref new_pw) = new_password {
            let cur_pw = current_password.as_deref().unwrap_or("");
            let valid = cur_pw_hash
                .as_deref()
                .map(|h| verify_password(cur_pw, h))
                .unwrap_or(false);
            if !valid {
                return Err(ApiError::unauthorized("Current password is incorrect"));
            }
            next_pw_hash = Some(hash_password(new_pw)?);
            password_changed = true;
        }

        let final_display_name = new_display_name.unwrap_or(cur_display_name);
        let final_bio = new_bio.unwrap_or(cur_bio);

        let res = conn.execute(
            "UPDATE users
             SET display_name = ?1, bio = ?2, password_hash = ?3, updated_at = ?4
             WHERE id = ?5",
            params![final_display_name, final_bio, next_pw_hash, now, user_id],
        );

        if let Err(err) = res {
            if is_unique_violation(&err) {
                return Err(ApiError::conflict("Display name is already taken"));
            }
            return Err(ApiError::internal(format!(
                "Failed to update profile: {err}"
            )));
        }

        if password_changed {
            conn.execute(
                "UPDATE sessions
                 SET revoked_at = ?1
                 WHERE user_id = ?2 AND token_hash != ?3 AND revoked_at IS NULL",
                params![now, user_id, current_token_hash],
            )
            .map_err(|e| ApiError::internal(format!("Failed to revoke other sessions: {e}")))?;
        }

        let user = conn
            .query_row(
                "SELECT id, email, display_name, bio, role, status, created_at
                 FROM users WHERE id = ?1",
                params![user_id],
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
            .map_err(|e| ApiError::internal(format!("Failed to reload user: {e}")))?;

        Ok(user)
    })
    .await?;

    Ok(Json(updated))
}

pub async fn github_start(State(state): State<AppState>) -> Result<Response, ApiError> {
    let Some(client_id) = state.config.github_client_id.as_deref() else {
        return Err(ApiError::not_implemented("GitHub OAuth is not configured"));
    };
    if state.config.github_client_secret.is_none() {
        return Err(ApiError::not_implemented("GitHub OAuth is not configured"));
    }

    let oauth_state = generate_hex_token(24);
    let origin = state
        .config
        .public_origin
        .as_deref()
        .unwrap_or("http://localhost:8088")
        .trim_end_matches('/');
    let redirect_uri = format!("{origin}/api/v1/auth/github/callback");

    let authorize_url = format!(
        "https://github.com/login/oauth/authorize?client_id={}&redirect_uri={}&scope=read%3Auser%20user%3Aemail&state={}",
        urlencoding::encode(client_id),
        urlencoding::encode(&redirect_uri),
        urlencoding::encode(&oauth_state),
    );

    let state_cookie = build_oauth_state_cookie(&oauth_state, state.config.secure_cookies);
    let mut resp = Redirect::temporary(&authorize_url).into_response();
    if let Ok(hv) = HeaderValue::from_str(&state_cookie) {
        resp.headers_mut().insert(header::SET_COOKIE, hv);
    }
    Ok(resp)
}

pub async fn github_callback(
    State(state): State<AppState>,
    headers: HeaderMap,
    Query(query): Query<GithubCallbackQuery>,
) -> Result<Response, ApiError> {
    let (Some(client_id), Some(client_secret)) = (
        state.config.github_client_id.clone(),
        state.config.github_client_secret.clone(),
    ) else {
        return Err(ApiError::not_implemented("GitHub OAuth is not configured"));
    };

    let code = query
        .code
        .filter(|s| !s.is_empty())
        .ok_or_else(|| ApiError::bad_request("Missing OAuth code"))?;
    let returned_state = query
        .state
        .filter(|s| !s.is_empty())
        .ok_or_else(|| ApiError::bad_request("Missing OAuth state"))?;
    let cookie_state = extract_cookie(&headers, OAUTH_STATE_COOKIE_NAME)
        .ok_or_else(|| ApiError::bad_request("Missing OAuth state cookie"))?;

    if returned_state != cookie_state {
        return Err(ApiError::bad_request("OAuth state mismatch"));
    }

    let token_resp = state
        .http_client
        .post("https://github.com/login/oauth/access_token")
        .header(header::ACCEPT, "application/json")
        .form(&[
            ("client_id", client_id.as_str()),
            ("client_secret", client_secret.as_str()),
            ("code", code.as_str()),
        ])
        .send()
        .await
        .map_err(|e| ApiError::internal(format!("GitHub token request failed: {e}")))?
        .json::<GithubTokenResponse>()
        .await
        .map_err(|e| ApiError::internal(format!("GitHub token parse failed: {e}")))?;

    let access_token = token_resp
        .access_token
        .filter(|s| !s.is_empty())
        .ok_or_else(|| ApiError::unauthorized("GitHub OAuth exchange failed"))?;

    let gh_user = state
        .http_client
        .get("https://api.github.com/user")
        .header(header::USER_AGENT, "zurnalka-api")
        .bearer_auth(&access_token)
        .send()
        .await
        .map_err(|e| ApiError::internal(format!("GitHub user fetch failed: {e}")))?
        .json::<GithubUserResponse>()
        .await
        .map_err(|e| ApiError::internal(format!("GitHub user parse failed: {e}")))?;

    let mut email = gh_user.email.clone();
    if email.is_none() {
        if let Ok(resp) = state
            .http_client
            .get("https://api.github.com/user/emails")
            .header(header::USER_AGENT, "zurnalka-api")
            .bearer_auth(&access_token)
            .send()
            .await
        {
            if let Ok(emails) = resp.json::<Vec<GithubEmailEntry>>().await {
                email = emails
                    .iter()
                    .find(|e| e.primary && e.verified)
                    .or_else(|| emails.iter().find(|e| e.verified))
                    .map(|e| e.email.clone());
            }
        }
    }

    let email = email
        .unwrap_or_else(|| format!("{}@users.noreply.github.com", gh_user.id))
        .trim()
        .to_ascii_lowercase();
    let github_id = gh_user.id.to_string();
    let base_display = gh_user
        .name
        .filter(|s| s.trim().chars().count() >= 2)
        .unwrap_or(gh_user.login)
        .trim()
        .chars()
        .take(36)
        .collect::<String>();

    let raw_token = run_db(&state.pool, move |conn| {
        let now = now_rfc3339();
        let existing: Option<(String, String)> = conn
            .query_row(
                "SELECT id, status FROM users WHERE github_id = ?1 OR email = ?2",
                params![github_id, email],
                |r| Ok((r.get(0)?, r.get(1)?)),
            )
            .optional()
            .map_err(|e| ApiError::internal(format!("User lookup failed: {e}")))?;

        let user_id = if let Some((uid, status)) = existing {
            if status == "suspended" {
                return Err(ApiError::forbidden("Account is suspended"));
            }
            conn.execute(
                "UPDATE users SET github_id = COALESCE(github_id, ?1), updated_at = ?2 WHERE id = ?3",
                params![github_id, now, uid],
            )
            .map_err(|e| ApiError::internal(format!("Failed to link GitHub ID: {e}")))?;
            uid
        } else {
            let uid = Uuid::new_v4().to_string();
            let mut candidate = if base_display.chars().count() < 2 {
                format!("gh_{}", &github_id)
            } else {
                base_display.clone()
            };

            let mut inserted = false;
            for attempt in 0..5 {
                let res = conn.execute(
                    "INSERT INTO users (id, email, display_name, bio, password_hash, github_id, role, status, created_at, updated_at)
                     VALUES (?1, ?2, ?3, '', NULL, ?4, 'user', 'active', ?5, ?5)",
                    params![uid, email, candidate, github_id, now],
                );
                match res {
                    Ok(_) => {
                        inserted = true;
                        break;
                    }
                    Err(err) if is_unique_violation(&err) => {
                        let suffix = format!("_{}", attempt + 1);
                        let prefix: String = base_display.chars().take(36 - suffix.len()).collect();
                        candidate = format!("{prefix}{suffix}");
                    }
                    Err(err) => {
                        return Err(ApiError::internal(format!(
                            "Failed to create GitHub user: {err}"
                        )));
                    }
                }
            }
            if !inserted {
                return Err(ApiError::conflict("Could not allocate unique display name"));
            }
            uid
        };

        create_session_in_db(conn, &user_id)
    })
    .await?;

    let session_cookie = build_session_cookie(&raw_token, state.config.secure_cookies);
    let clear_state = build_clear_oauth_state_cookie(state.config.secure_cookies);
    let mut resp = Redirect::temporary("/").into_response();
    if let Ok(hv) = HeaderValue::from_str(&session_cookie) {
        resp.headers_mut().append(header::SET_COOKIE, hv);
    }
    if let Ok(hv) = HeaderValue::from_str(&clear_state) {
        resp.headers_mut().append(header::SET_COOKIE, hv);
    }
    Ok(resp)
}
