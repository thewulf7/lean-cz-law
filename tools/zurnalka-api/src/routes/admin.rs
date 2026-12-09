use axum::extract::{Path, State};
use axum::http::HeaderMap;
use axum::Json;
use rusqlite::{params, OptionalExtension};
use serde::Deserialize;
use serde_json::json;

use crate::auth::{require_admin, require_reviewer};
use crate::db::{log_moderation_event, now_rfc3339, run_db};
use crate::models::{validate_role, validate_user_status, ApiError, AuditEventDto, PrivateUserDto};
use crate::AppState;

#[derive(Debug, Deserialize)]
pub struct AdminUpdateUserRequest {
    #[serde(default)]
    pub role: Option<String>,
    #[serde(default)]
    pub status: Option<String>,
    #[serde(default)]
    pub reason: Option<String>,
}

pub async fn list_users(
    State(state): State<AppState>,
    headers: HeaderMap,
) -> Result<Json<serde_json::Value>, ApiError> {
    let _admin = require_admin(&state.pool, &headers).await?;

    let users = run_db(&state.pool, |conn| {
        let mut stmt = conn
            .prepare(
                "SELECT id, email, display_name, bio, role, status, created_at
                 FROM users
                 ORDER BY created_at DESC, rowid DESC",
            )
            .map_err(|e| ApiError::internal(format!("Users query failed: {e}")))?;
        let rows = stmt
            .query_map([], |r| {
                Ok(PrivateUserDto {
                    id: r.get(0)?,
                    email: r.get(1)?,
                    display_name: r.get(2)?,
                    bio: r.get(3)?,
                    role: r.get(4)?,
                    status: r.get(5)?,
                    created_at: r.get(6)?,
                })
            })
            .map_err(|e| ApiError::internal(format!("Users map failed: {e}")))?;

        let mut list = Vec::new();
        for row in rows {
            list.push(row.map_err(|e| ApiError::internal(format!("User row error: {e}")))?);
        }
        Ok(list)
    })
    .await?;

    Ok(Json(json!({ "users": users })))
}

pub async fn update_user(
    State(state): State<AppState>,
    Path(user_id): Path<String>,
    headers: HeaderMap,
    Json(req): Json<AdminUpdateUserRequest>,
) -> Result<Json<PrivateUserDto>, ApiError> {
    let admin = require_admin(&state.pool, &headers).await?;

    let next_role = match req.role.as_deref() {
        Some(r) => Some(validate_role(r.trim())?),
        None => None,
    };
    let next_status = match req.status.as_deref() {
        Some(s) => Some(validate_user_status(s.trim())?),
        None => None,
    };
    if next_role.is_none() && next_status.is_none() {
        return Err(ApiError::bad_request(
            "At least one of role or status must be provided",
        ));
    }

    let reason = req.reason.unwrap_or_default().trim().to_string();
    if reason.chars().count() > 500 {
        return Err(ApiError::bad_request(
            "reason must be at most 500 characters",
        ));
    }

    let actor_id = admin.user.id.clone();

    let updated = run_db(&state.pool, move |conn| {
        let existing: Option<(String, String)> = conn
            .query_row(
                "SELECT role, status FROM users WHERE id = ?1",
                params![user_id],
                |r| Ok((r.get(0)?, r.get(1)?)),
            )
            .optional()
            .map_err(|e| ApiError::internal(format!("User lookup failed: {e}")))?;

        let Some((cur_role, cur_status)) = existing else {
            return Err(ApiError::not_found("User not found"));
        };

        let final_role = next_role.unwrap_or(&cur_role);
        let final_status = next_status.unwrap_or(&cur_status);
        let now = now_rfc3339();

        conn.execute(
            "UPDATE users SET role = ?1, status = ?2, updated_at = ?3 WHERE id = ?4",
            params![final_role, final_status, now, user_id],
        )
        .map_err(|e| ApiError::internal(format!("Failed to update user: {e}")))?;

        if final_status == "suspended" {
            conn.execute(
                "UPDATE sessions SET revoked_at = ?1 WHERE user_id = ?2 AND revoked_at IS NULL",
                params![now, user_id],
            )
            .map_err(|e| ApiError::internal(format!("Failed to revoke user sessions: {e}")))?;
        }

        if let Some(r) = next_role {
            if r != cur_role {
                let role_reason = if reason.is_empty() {
                    format!("{cur_role} -> {r}")
                } else {
                    reason.clone()
                };
                log_moderation_event(
                    conn,
                    &actor_id,
                    "change_role",
                    "user",
                    &user_id,
                    &role_reason,
                )?;
            }
        }

        if let Some(s) = next_status {
            if s != cur_status {
                let action = if s == "suspended" {
                    "suspend_user"
                } else {
                    "unsuspend_user"
                };
                log_moderation_event(conn, &actor_id, action, "user", &user_id, &reason)?;
            }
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

pub async fn list_audit(
    State(state): State<AppState>,
    headers: HeaderMap,
) -> Result<Json<serde_json::Value>, ApiError> {
    let _mod_user = require_reviewer(&state.pool, &headers).await?;

    let events = run_db(&state.pool, |conn| {
        let mut stmt = conn
            .prepare(
                "SELECT e.id, u.display_name, e.action, e.target_type, e.target_id, e.reason, e.created_at
                 FROM moderation_events e
                 JOIN users u ON u.id = e.actor_id
                 ORDER BY e.id DESC
                 LIMIT 200",
            )
            .map_err(|e| ApiError::internal(format!("Audit query failed: {e}")))?;

        let rows = stmt
            .query_map([], |r| {
                Ok(AuditEventDto {
                    id: r.get(0)?,
                    actor_name: r.get(1)?,
                    action: r.get(2)?,
                    target_type: r.get(3)?,
                    target_id: r.get(4)?,
                    reason: r.get(5)?,
                    created_at: r.get(6)?,
                })
            })
            .map_err(|e| ApiError::internal(format!("Audit map failed: {e}")))?;

        let mut list = Vec::new();
        for row in rows {
            list.push(row.map_err(|e| ApiError::internal(format!("Audit row error: {e}")))?);
        }
        Ok(list)
    })
    .await?;

    Ok(Json(json!({ "events": events })))
}
