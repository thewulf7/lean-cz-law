use std::collections::{BTreeMap, HashSet};

use axum::extract::{Path, State};
use axum::http::{HeaderMap, StatusCode};
use axum::Json;
use rusqlite::{params, Connection, OptionalExtension};
use serde::Deserialize;
use serde_json::json;
use uuid::Uuid;

use crate::auth::{require_auth, require_reviewer, resolve_session};
use crate::db::{log_moderation_event, now_rfc3339, run_db};
use crate::models::{
    validate_comment_body, validate_target_type, validate_verdict, ApiError, CommentDto,
    FindingSummaryEntry, PublicAuthorDto, ThreadResponse, VerdictCounts,
};
use crate::AppState;

#[derive(Debug, Deserialize)]
pub struct CreateCommentRequest {
    pub body: String,
    #[serde(default)]
    pub parent_id: Option<String>,
    #[serde(default)]
    pub verdict: Option<String>,
}

#[derive(Debug, Deserialize)]
pub struct UpsertVerdictRequest {
    pub verdict: String,
}

#[derive(Debug, Deserialize)]
pub struct EditCommentRequest {
    pub body: String,
}

#[derive(Debug, Deserialize)]
pub struct ModerateCommentRequest {
    pub action: String,
    pub reason: String,
}

#[derive(Debug, Deserialize)]
pub struct LockThreadRequest {
    pub locked: bool,
    #[serde(default)]
    pub reason: Option<String>,
}

fn load_comment_dto(
    conn: &Connection,
    comment_id: &str,
    viewer_id: Option<&str>,
) -> Result<Option<CommentDto>, ApiError> {
    let row = conn
        .query_row(
            "SELECT c.id, c.parent_id, c.body, c.verdict, c.status, c.moderation_reason,
                    c.created_at, c.edited_at,
                    u.id, u.display_name, u.role, u.bio,
                    (SELECT COUNT(*) FROM comment_votes v WHERE v.comment_id = c.id) AS votes
             FROM finding_comments c
             JOIN users u ON u.id = c.author_id
             WHERE c.id = ?1",
            params![comment_id],
            |r| {
                let status: String = r.get(4)?;
                let raw_body: String = r.get(2)?;
                let public_body = if status == "hidden" || status == "deleted" {
                    String::new()
                } else {
                    raw_body
                };
                Ok(CommentDto {
                    id: r.get(0)?,
                    parent_id: r.get(1)?,
                    author: PublicAuthorDto {
                        id: r.get(8)?,
                        display_name: r.get(9)?,
                        role: r.get(10)?,
                        bio: r.get(11)?,
                    },
                    body: public_body,
                    verdict: r.get(3)?,
                    status,
                    moderation_reason: r.get(5)?,
                    votes: r.get(12)?,
                    voted_by_me: false,
                    created_at: r.get(6)?,
                    edited_at: r.get(7)?,
                })
            },
        )
        .optional()
        .map_err(|e| ApiError::internal(format!("Failed to load comment: {e}")))?;

    let Some(mut dto) = row else {
        return Ok(None);
    };

    if let Some(uid) = viewer_id {
        let voted: i64 = conn
            .query_row(
                "SELECT COUNT(*) FROM comment_votes WHERE comment_id = ?1 AND user_id = ?2",
                params![dto.id, uid],
                |r| r.get(0),
            )
            .map_err(|e| ApiError::internal(format!("Failed to check vote: {e}")))?;
        dto.voted_by_me = voted > 0;
    }

    Ok(Some(dto))
}

fn load_verdict_counts(conn: &Connection, fault_id: &str) -> Result<VerdictCounts, ApiError> {
    let mut counts = VerdictCounts::default();
    let mut stmt = conn
        .prepare(
            "SELECT verdict, COUNT(*) FROM finding_verdicts WHERE fault_id = ?1 GROUP BY verdict",
        )
        .map_err(|e| ApiError::internal(format!("Failed to query verdicts: {e}")))?;
    let rows = stmt
        .query_map(params![fault_id], |r| {
            Ok((r.get::<_, String>(0)?, r.get::<_, i64>(1)?))
        })
        .map_err(|e| ApiError::internal(format!("Failed to map verdicts: {e}")))?;
    for row in rows {
        let (v, c) = row.map_err(|e| ApiError::internal(format!("Verdict row error: {e}")))?;
        counts.add(&v, c);
    }
    Ok(counts)
}

pub async fn findings_summary(
    State(state): State<AppState>,
) -> Result<Json<BTreeMap<String, FindingSummaryEntry>>, ApiError> {
    let summary = run_db(&state.pool, |conn| {
        let mut map: BTreeMap<String, FindingSummaryEntry> = BTreeMap::new();

        {
            let mut stmt = conn
                .prepare(
                    "SELECT target_id, COUNT(*)
                     FROM finding_comments
                     WHERE target_type = 'fault' AND status = 'visible'
                     GROUP BY target_id",
                )
                .map_err(|e| ApiError::internal(format!("Summary comments query failed: {e}")))?;
            let rows = stmt
                .query_map([], |r| Ok((r.get::<_, String>(0)?, r.get::<_, i64>(1)?)))
                .map_err(|e| ApiError::internal(format!("Summary comments map failed: {e}")))?;
            for row in rows {
                let (fid, cnt) =
                    row.map_err(|e| ApiError::internal(format!("Summary row error: {e}")))?;
                map.entry(fid).or_default().comment_count = cnt;
            }
        }

        {
            let mut stmt = conn
                .prepare(
                    "SELECT fault_id, verdict, COUNT(*)
                     FROM finding_verdicts
                     GROUP BY fault_id, verdict",
                )
                .map_err(|e| ApiError::internal(format!("Summary verdicts query failed: {e}")))?;
            let rows = stmt
                .query_map([], |r| {
                    Ok((
                        r.get::<_, String>(0)?,
                        r.get::<_, String>(1)?,
                        r.get::<_, i64>(2)?,
                    ))
                })
                .map_err(|e| ApiError::internal(format!("Summary verdicts map failed: {e}")))?;
            for row in rows {
                let (fid, v, cnt) =
                    row.map_err(|e| ApiError::internal(format!("Summary row error: {e}")))?;
                map.entry(fid).or_default().verdicts.add(&v, cnt);
            }
        }

        {
            let mut stmt = conn
                .prepare("SELECT target_id FROM thread_locks WHERE target_type = 'fault'")
                .map_err(|e| ApiError::internal(format!("Summary locks query failed: {e}")))?;
            let rows = stmt
                .query_map([], |r| r.get::<_, String>(0))
                .map_err(|e| ApiError::internal(format!("Summary locks map failed: {e}")))?;
            for row in rows {
                let fid = row.map_err(|e| ApiError::internal(format!("Summary row error: {e}")))?;
                map.entry(fid).or_default().locked = true;
            }
        }

        Ok(map)
    })
    .await?;

    Ok(Json(summary))
}

pub async fn get_thread(
    State(state): State<AppState>,
    Path(fault_id): Path<String>,
    headers: HeaderMap,
) -> Result<Json<ThreadResponse>, ApiError> {
    let viewer = resolve_session(&state.pool, &headers).await?;
    let viewer_id = viewer.map(|a| a.user.id);

    let thread = run_db(&state.pool, move |conn| {
        let lock_reason: Option<String> = conn
            .query_row(
                "SELECT reason FROM thread_locks WHERE target_type = 'fault' AND target_id = ?1",
                params![fault_id],
                |r| r.get(0),
            )
            .optional()
            .map_err(|e| ApiError::internal(format!("Lock query failed: {e}")))?;

        let verdicts = load_verdict_counts(conn, &fault_id)?;

        let my_verdict: Option<String> = if let Some(ref uid) = viewer_id {
            conn.query_row(
                "SELECT verdict FROM finding_verdicts WHERE fault_id = ?1 AND user_id = ?2",
                params![fault_id, uid],
                |r| r.get(0),
            )
            .optional()
            .map_err(|e| ApiError::internal(format!("My verdict query failed: {e}")))?
        } else {
            None
        };

        let my_voted_ids: HashSet<String> = if let Some(ref uid) = viewer_id {
            let mut stmt = conn
                .prepare("SELECT comment_id FROM comment_votes WHERE user_id = ?1")
                .map_err(|e| ApiError::internal(format!("Vote lookup failed: {e}")))?;
            let rows = stmt
                .query_map(params![uid], |r| r.get::<_, String>(0))
                .map_err(|e| ApiError::internal(format!("Vote map failed: {e}")))?;
            let mut set = HashSet::new();
            for r in rows {
                set.insert(r.map_err(|e| ApiError::internal(format!("Vote row error: {e}")))?);
            }
            set
        } else {
            HashSet::new()
        };

        let mut stmt = conn
            .prepare(
                "SELECT c.id, c.parent_id, c.body, c.verdict, c.status, c.moderation_reason,
                        c.created_at, c.edited_at,
                        u.id, u.display_name, u.role, u.bio,
                        (SELECT COUNT(*) FROM comment_votes v WHERE v.comment_id = c.id) AS votes
                 FROM finding_comments c
                 JOIN users u ON u.id = c.author_id
                 WHERE c.target_type = 'fault' AND c.target_id = ?1
                 ORDER BY c.created_at ASC, c.rowid ASC",
            )
            .map_err(|e| ApiError::internal(format!("Comments query failed: {e}")))?;

        let rows = stmt
            .query_map(params![fault_id], |r| {
                let id: String = r.get(0)?;
                let status: String = r.get(4)?;
                let raw_body: String = r.get(2)?;
                let public_body = if status == "hidden" || status == "deleted" {
                    String::new()
                } else {
                    raw_body
                };
                let voted_by_me = my_voted_ids.contains(&id);
                Ok(CommentDto {
                    id,
                    parent_id: r.get(1)?,
                    author: PublicAuthorDto {
                        id: r.get(8)?,
                        display_name: r.get(9)?,
                        role: r.get(10)?,
                        bio: r.get(11)?,
                    },
                    body: public_body,
                    verdict: r.get(3)?,
                    status,
                    moderation_reason: r.get(5)?,
                    votes: r.get(12)?,
                    voted_by_me,
                    created_at: r.get(6)?,
                    edited_at: r.get(7)?,
                })
            })
            .map_err(|e| ApiError::internal(format!("Comments map failed: {e}")))?;

        let mut comments = Vec::new();
        for row in rows {
            comments.push(row.map_err(|e| ApiError::internal(format!("Comment row error: {e}")))?);
        }

        let locked = lock_reason.is_some();
        Ok(ThreadResponse {
            fault_id,
            locked,
            lock_reason,
            verdicts,
            my_verdict,
            comments,
        })
    })
    .await?;

    Ok(Json(thread))
}

pub async fn create_comment(
    State(state): State<AppState>,
    Path(fault_id): Path<String>,
    headers: HeaderMap,
    Json(req): Json<CreateCommentRequest>,
) -> Result<(StatusCode, Json<CommentDto>), ApiError> {
    let auth = require_auth(&state.pool, &headers).await?;
    let body = validate_comment_body(&req.body)?;
    let verdict = match req.verdict.as_deref() {
        Some(v) if !v.is_empty() => Some(validate_verdict(v)?),
        _ => None,
    };
    let parent_id = req
        .parent_id
        .map(|s| s.trim().to_string())
        .filter(|s| !s.is_empty());

    let user_id = auth.user.id.clone();

    let comment = run_db(&state.pool, move |conn| {
        let locked: Option<String> = conn
            .query_row(
                "SELECT reason FROM thread_locks WHERE target_type = 'fault' AND target_id = ?1",
                params![fault_id],
                |r| r.get(0),
            )
            .optional()
            .map_err(|e| ApiError::internal(format!("Lock check failed: {e}")))?;
        if locked.is_some() {
            return Err(ApiError::locked("Thread is locked"));
        }

        if let Some(ref pid) = parent_id {
            let parent_info: Option<(String, String, Option<String>)> = conn
                .query_row(
                    "SELECT target_type, target_id, parent_id FROM finding_comments WHERE id = ?1",
                    params![pid],
                    |r| Ok((r.get(0)?, r.get(1)?, r.get(2)?)),
                )
                .optional()
                .map_err(|e| ApiError::internal(format!("Parent lookup failed: {e}")))?;
            match parent_info {
                None => return Err(ApiError::bad_request("Parent comment not found")),
                Some((tt, tid, gp)) => {
                    if tt != "fault" || tid != fault_id {
                        return Err(ApiError::bad_request(
                            "Parent comment belongs to a different thread",
                        ));
                    }
                    if gp.is_some() {
                        return Err(ApiError::bad_request(
                            "Replies cannot be nested more than one level deep",
                        ));
                    }
                }
            }
        }

        let id = Uuid::new_v4().to_string();
        let now = now_rfc3339();

        conn.execute(
            "INSERT INTO finding_comments
             (id, target_type, target_id, parent_id, author_id, body, verdict, status, moderation_reason, created_at, updated_at, edited_at)
             VALUES (?1, 'fault', ?2, ?3, ?4, ?5, ?6, 'visible', NULL, ?7, ?7, NULL)",
            params![id, fault_id, parent_id, user_id, body, verdict, now],
        )
        .map_err(|e| ApiError::internal(format!("Failed to insert comment: {e}")))?;

        if let Some(v) = verdict {
            conn.execute(
                "INSERT INTO finding_verdicts (fault_id, user_id, verdict, updated_at)
                 VALUES (?1, ?2, ?3, ?4)
                 ON CONFLICT(fault_id, user_id) DO UPDATE SET verdict = excluded.verdict, updated_at = excluded.updated_at",
                params![fault_id, user_id, v, now],
            )
            .map_err(|e| ApiError::internal(format!("Failed to upsert verdict: {e}")))?;
        }

        load_comment_dto(conn, &id, Some(&user_id))?
            .ok_or_else(|| ApiError::internal("Inserted comment missing"))
    })
    .await?;

    Ok((StatusCode::CREATED, Json(comment)))
}

pub async fn upsert_verdict(
    State(state): State<AppState>,
    Path(fault_id): Path<String>,
    headers: HeaderMap,
    Json(req): Json<UpsertVerdictRequest>,
) -> Result<Json<serde_json::Value>, ApiError> {
    let auth = require_auth(&state.pool, &headers).await?;
    let verdict = validate_verdict(&req.verdict)?;
    let user_id = auth.user.id.clone();

    let verdicts = run_db(&state.pool, move |conn| {
        let now = now_rfc3339();
        conn.execute(
            "INSERT INTO finding_verdicts (fault_id, user_id, verdict, updated_at)
             VALUES (?1, ?2, ?3, ?4)
             ON CONFLICT(fault_id, user_id) DO UPDATE SET verdict = excluded.verdict, updated_at = excluded.updated_at",
            params![fault_id, user_id, verdict, now],
        )
        .map_err(|e| ApiError::internal(format!("Failed to upsert verdict: {e}")))?;

        load_verdict_counts(conn, &fault_id)
    })
    .await?;

    Ok(Json(json!({
        "verdicts": verdicts,
        "my_verdict": verdict,
    })))
}

pub async fn edit_comment(
    State(state): State<AppState>,
    Path(comment_id): Path<String>,
    headers: HeaderMap,
    Json(req): Json<EditCommentRequest>,
) -> Result<Json<CommentDto>, ApiError> {
    let auth = require_auth(&state.pool, &headers).await?;
    let body = validate_comment_body(&req.body)?;
    let user_id = auth.user.id.clone();

    let updated = run_db(&state.pool, move |conn| {
        let row: Option<(String, String, String, String)> = conn
            .query_row(
                "SELECT author_id, status, target_type, target_id FROM finding_comments WHERE id = ?1",
                params![comment_id],
                |r| Ok((r.get(0)?, r.get(1)?, r.get(2)?, r.get(3)?)),
            )
            .optional()
            .map_err(|e| ApiError::internal(format!("Comment lookup failed: {e}")))?;

        let Some((author_id, status, target_type, target_id)) = row else {
            return Err(ApiError::not_found("Comment not found"));
        };

        if author_id != user_id {
            return Err(ApiError::forbidden("Only the comment author can edit it"));
        }

        if status != "visible" {
            return Err(ApiError::bad_request(
                "Cannot edit a hidden or deleted comment",
            ));
        }

        let locked: Option<String> = conn
            .query_row(
                "SELECT reason FROM thread_locks WHERE target_type = ?1 AND target_id = ?2",
                params![target_type, target_id],
                |r| r.get(0),
            )
            .optional()
            .map_err(|e| ApiError::internal(format!("Lock check failed: {e}")))?;
        if locked.is_some() {
            return Err(ApiError::locked("Thread is locked"));
        }

        let now = now_rfc3339();
        conn.execute(
            "UPDATE finding_comments SET body = ?1, updated_at = ?2, edited_at = ?2 WHERE id = ?3",
            params![body, now, comment_id],
        )
        .map_err(|e| ApiError::internal(format!("Failed to update comment: {e}")))?;

        load_comment_dto(conn, &comment_id, Some(&user_id))?
            .ok_or_else(|| ApiError::internal("Updated comment missing"))
    })
    .await?;

    Ok(Json(updated))
}

pub async fn delete_comment(
    State(state): State<AppState>,
    Path(comment_id): Path<String>,
    headers: HeaderMap,
) -> Result<StatusCode, ApiError> {
    let auth = require_auth(&state.pool, &headers).await?;
    let user_id = auth.user.id.clone();

    run_db(&state.pool, move |conn| {
        let author_id: Option<String> = conn
            .query_row(
                "SELECT author_id FROM finding_comments WHERE id = ?1",
                params![comment_id],
                |r| r.get(0),
            )
            .optional()
            .map_err(|e| ApiError::internal(format!("Comment lookup failed: {e}")))?;

        let Some(author_id) = author_id else {
            return Err(ApiError::not_found("Comment not found"));
        };

        if author_id != user_id {
            return Err(ApiError::forbidden("Only the comment author can delete it"));
        }

        let now = now_rfc3339();
        conn.execute(
            "UPDATE finding_comments SET status = 'deleted', body = '', updated_at = ?1 WHERE id = ?2",
            params![now, comment_id],
        )
        .map_err(|e| ApiError::internal(format!("Failed to delete comment: {e}")))?;

        Ok(())
    })
    .await?;

    Ok(StatusCode::NO_CONTENT)
}

pub async fn toggle_vote(
    State(state): State<AppState>,
    Path(comment_id): Path<String>,
    headers: HeaderMap,
) -> Result<Json<serde_json::Value>, ApiError> {
    let auth = require_auth(&state.pool, &headers).await?;
    let user_id = auth.user.id.clone();

    let (voted, votes) = run_db(&state.pool, move |conn| {
        let exists: Option<String> = conn
            .query_row(
                "SELECT id FROM finding_comments WHERE id = ?1",
                params![comment_id],
                |r| r.get(0),
            )
            .optional()
            .map_err(|e| ApiError::internal(format!("Comment lookup failed: {e}")))?;
        if exists.is_none() {
            return Err(ApiError::not_found("Comment not found"));
        }

        let already_voted: i64 = conn
            .query_row(
                "SELECT COUNT(*) FROM comment_votes WHERE comment_id = ?1 AND user_id = ?2",
                params![comment_id, user_id],
                |r| r.get(0),
            )
            .map_err(|e| ApiError::internal(format!("Vote check failed: {e}")))?;

        let voted = if already_voted > 0 {
            conn.execute(
                "DELETE FROM comment_votes WHERE comment_id = ?1 AND user_id = ?2",
                params![comment_id, user_id],
            )
            .map_err(|e| ApiError::internal(format!("Failed to remove vote: {e}")))?;
            false
        } else {
            let now = now_rfc3339();
            conn.execute(
                "INSERT INTO comment_votes (comment_id, user_id, created_at) VALUES (?1, ?2, ?3)",
                params![comment_id, user_id, now],
            )
            .map_err(|e| ApiError::internal(format!("Failed to add vote: {e}")))?;
            true
        };

        let votes: i64 = conn
            .query_row(
                "SELECT COUNT(*) FROM comment_votes WHERE comment_id = ?1",
                params![comment_id],
                |r| r.get(0),
            )
            .map_err(|e| ApiError::internal(format!("Vote count failed: {e}")))?;

        Ok((voted, votes))
    })
    .await?;

    Ok(Json(json!({
        "voted": voted,
        "votes": votes,
    })))
}

pub async fn moderate_comment(
    State(state): State<AppState>,
    Path(comment_id): Path<String>,
    headers: HeaderMap,
    Json(req): Json<ModerateCommentRequest>,
) -> Result<Json<CommentDto>, ApiError> {
    let auth = require_reviewer(&state.pool, &headers).await?;
    let action = req.action.trim().to_string();
    if action != "hide" && action != "restore" {
        return Err(ApiError::bad_request("action must be 'hide' or 'restore'"));
    }
    let reason = req.reason.trim().to_string();
    let reason_len = reason.chars().count();
    if !(3..=500).contains(&reason_len) {
        return Err(ApiError::bad_request(
            "reason must be between 3 and 500 characters",
        ));
    }

    let actor_id = auth.user.id.clone();

    let updated = run_db(&state.pool, move |conn| {
        let exists: Option<String> = conn
            .query_row(
                "SELECT status FROM finding_comments WHERE id = ?1",
                params![comment_id],
                |r| r.get(0),
            )
            .optional()
            .map_err(|e| ApiError::internal(format!("Comment lookup failed: {e}")))?;
        let Some(current_status) = exists else {
            return Err(ApiError::not_found("Comment not found"));
        };
        if current_status == "deleted" {
            return Err(ApiError::bad_request("Cannot moderate a deleted comment"));
        }

        let now = now_rfc3339();
        if action == "hide" {
            conn.execute(
                "UPDATE finding_comments
                 SET status = 'hidden', moderation_reason = ?1, updated_at = ?2
                 WHERE id = ?3",
                params![reason, now, comment_id],
            )
            .map_err(|e| ApiError::internal(format!("Failed to hide comment: {e}")))?;
            log_moderation_event(
                conn,
                &actor_id,
                "hide_comment",
                "comment",
                &comment_id,
                &reason,
            )?;
        } else {
            conn.execute(
                "UPDATE finding_comments
                 SET status = 'visible', moderation_reason = NULL, updated_at = ?1
                 WHERE id = ?2",
                params![now, comment_id],
            )
            .map_err(|e| ApiError::internal(format!("Failed to restore comment: {e}")))?;
            log_moderation_event(
                conn,
                &actor_id,
                "restore_comment",
                "comment",
                &comment_id,
                &reason,
            )?;
        }

        load_comment_dto(conn, &comment_id, Some(&actor_id))?
            .ok_or_else(|| ApiError::internal("Moderated comment missing"))
    })
    .await?;

    Ok(Json(updated))
}

pub async fn lock_thread(
    State(state): State<AppState>,
    Path((target_type, target_id)): Path<(String, String)>,
    headers: HeaderMap,
    Json(req): Json<LockThreadRequest>,
) -> Result<Json<serde_json::Value>, ApiError> {
    let auth = require_reviewer(&state.pool, &headers).await?;
    let target_type = validate_target_type(&target_type)?;
    let reason = req.reason.unwrap_or_default().trim().to_string();
    if reason.chars().count() > 500 {
        return Err(ApiError::bad_request(
            "reason must be at most 500 characters",
        ));
    }

    let actor_id = auth.user.id.clone();
    let locked = req.locked;

    let lock_reason = run_db(&state.pool, move |conn| {
        let audit_target_id = format!("{target_type}:{target_id}");
        if locked {
            let now = now_rfc3339();
            conn.execute(
                "INSERT INTO thread_locks (target_type, target_id, locked_by, reason, locked_at)
                 VALUES (?1, ?2, ?3, ?4, ?5)
                 ON CONFLICT(target_type, target_id) DO UPDATE SET
                   locked_by = excluded.locked_by,
                   reason = excluded.reason,
                   locked_at = excluded.locked_at",
                params![target_type, target_id, actor_id, reason, now],
            )
            .map_err(|e| ApiError::internal(format!("Failed to lock thread: {e}")))?;
            log_moderation_event(
                conn,
                &actor_id,
                "lock_thread",
                "thread",
                &audit_target_id,
                &reason,
            )?;
            Ok(Some(reason))
        } else {
            conn.execute(
                "DELETE FROM thread_locks WHERE target_type = ?1 AND target_id = ?2",
                params![target_type, target_id],
            )
            .map_err(|e| ApiError::internal(format!("Failed to unlock thread: {e}")))?;
            log_moderation_event(
                conn,
                &actor_id,
                "unlock_thread",
                "thread",
                &audit_target_id,
                &reason,
            )?;
            Ok(None)
        }
    })
    .await?;

    Ok(Json(json!({
        "locked": locked,
        "lock_reason": lock_reason,
    })))
}
