use axum::extract::{Path, Query, State};
use axum::http::{HeaderMap, StatusCode};
use axum::Json;
use rusqlite::{params, Connection, OptionalExtension};
use serde::Deserialize;
use serde_json::json;

use crate::auth::{generate_hex_token, require_auth, require_reviewer, resolve_session};
use crate::db::{log_moderation_event, now_rfc3339, run_db};
use crate::models::{
    validate_family, validate_fault_kind, validate_official_url, validate_suggestion_status,
    ApiError, PublicUserRefDto, SuggestionDto,
};
use crate::AppState;

#[derive(Debug, Deserialize)]
pub struct ListSuggestionsQuery {
    #[serde(default)]
    pub status: Option<String>,
}

#[derive(Debug, Deserialize)]
pub struct CreateSuggestionRequest {
    pub act_citation: String,
    pub provision_citation: String,
    pub official_url: String,
    pub words: String,
    pub family: String,
    pub kind: String,
    pub explanation: String,
}

#[derive(Debug, Deserialize)]
pub struct SuggestionDecisionRequest {
    pub decision: String,
    #[serde(default)]
    pub note: Option<String>,
}

fn load_suggestion_dto(
    conn: &Connection,
    suggestion_id: &str,
) -> Result<Option<SuggestionDto>, ApiError> {
    conn.query_row(
        "SELECT s.id, s.act_citation, s.provision_citation, s.official_url, s.words,
                s.family, s.kind, s.explanation, s.status, s.decision_note,
                s.created_at, s.reviewed_at,
                sub.id, sub.display_name, sub.role,
                rev.id, rev.display_name, rev.role
         FROM suggested_findings s
         JOIN users sub ON sub.id = s.submitter_id
         LEFT JOIN users rev ON rev.id = s.reviewer_id
         WHERE s.id = ?1",
        params![suggestion_id],
        |r| {
            let rev_id: Option<String> = r.get(15)?;
            let reviewer = match rev_id {
                Some(id) => Some(PublicUserRefDto {
                    id,
                    display_name: r.get(16)?,
                    role: r.get(17)?,
                }),
                None => None,
            };
            Ok(SuggestionDto {
                id: r.get(0)?,
                act_citation: r.get(1)?,
                provision_citation: r.get(2)?,
                official_url: r.get(3)?,
                words: r.get(4)?,
                family: r.get(5)?,
                kind: r.get(6)?,
                explanation: r.get(7)?,
                status: r.get(8)?,
                decision_note: r.get(9)?,
                submitter: PublicUserRefDto {
                    id: r.get(12)?,
                    display_name: r.get(13)?,
                    role: r.get(14)?,
                },
                reviewer,
                created_at: r.get(10)?,
                reviewed_at: r.get(11)?,
            })
        },
    )
    .optional()
    .map_err(|e| ApiError::internal(format!("Failed to load suggestion: {e}")))
}

pub async fn list_suggestions(
    State(state): State<AppState>,
    Query(query): Query<ListSuggestionsQuery>,
    headers: HeaderMap,
) -> Result<Json<serde_json::Value>, ApiError> {
    let status_filter = match query.status.as_deref() {
        Some(s) if !s.trim().is_empty() => Some(validate_suggestion_status(s.trim())?),
        _ => None,
    };

    let viewer = resolve_session(&state.pool, &headers).await?;
    let is_mod = viewer
        .as_ref()
        .map(|a| matches!(a.user.role.as_str(), "reviewer" | "admin"))
        .unwrap_or(false);

    let suggestions = run_db(&state.pool, move |conn| {
        let sql = if status_filter.is_some() {
            "SELECT s.id, s.act_citation, s.provision_citation, s.official_url, s.words,
                    s.family, s.kind, s.explanation, s.status, s.decision_note,
                    s.created_at, s.reviewed_at,
                    sub.id, sub.display_name, sub.role,
                    rev.id, rev.display_name, rev.role
             FROM suggested_findings s
             JOIN users sub ON sub.id = s.submitter_id
             LEFT JOIN users rev ON rev.id = s.reviewer_id
             WHERE s.status = ?1
             ORDER BY s.created_at DESC, s.rowid DESC"
        } else if is_mod {
            "SELECT s.id, s.act_citation, s.provision_citation, s.official_url, s.words,
                    s.family, s.kind, s.explanation, s.status, s.decision_note,
                    s.created_at, s.reviewed_at,
                    sub.id, sub.display_name, sub.role,
                    rev.id, rev.display_name, rev.role
             FROM suggested_findings s
             JOIN users sub ON sub.id = s.submitter_id
             LEFT JOIN users rev ON rev.id = s.reviewer_id
             ORDER BY s.created_at DESC, s.rowid DESC"
        } else {
            "SELECT s.id, s.act_citation, s.provision_citation, s.official_url, s.words,
                    s.family, s.kind, s.explanation, s.status, s.decision_note,
                    s.created_at, s.reviewed_at,
                    sub.id, sub.display_name, sub.role,
                    rev.id, rev.display_name, rev.role
             FROM suggested_findings s
             JOIN users sub ON sub.id = s.submitter_id
             LEFT JOIN users rev ON rev.id = s.reviewer_id
             WHERE s.status IN ('approved', 'pending')
             ORDER BY s.created_at DESC, s.rowid DESC"
        };

        let mut stmt = conn
            .prepare(sql)
            .map_err(|e| ApiError::internal(format!("Suggestions query failed: {e}")))?;

        let map_row = |r: &rusqlite::Row<'_>| {
            let rev_id: Option<String> = r.get(15)?;
            let reviewer = match rev_id {
                Some(id) => Some(PublicUserRefDto {
                    id,
                    display_name: r.get(16)?,
                    role: r.get(17)?,
                }),
                None => None,
            };
            Ok(SuggestionDto {
                id: r.get(0)?,
                act_citation: r.get(1)?,
                provision_citation: r.get(2)?,
                official_url: r.get(3)?,
                words: r.get(4)?,
                family: r.get(5)?,
                kind: r.get(6)?,
                explanation: r.get(7)?,
                status: r.get(8)?,
                decision_note: r.get(9)?,
                submitter: PublicUserRefDto {
                    id: r.get(12)?,
                    display_name: r.get(13)?,
                    role: r.get(14)?,
                },
                reviewer,
                created_at: r.get(10)?,
                reviewed_at: r.get(11)?,
            })
        };

        let mut list = Vec::new();
        if let Some(status) = status_filter {
            let rows = stmt
                .query_map(params![status], map_row)
                .map_err(|e| ApiError::internal(format!("Suggestions map failed: {e}")))?;
            for row in rows {
                list.push(
                    row.map_err(|e| ApiError::internal(format!("Suggestion row error: {e}")))?,
                );
            }
        } else {
            let rows = stmt
                .query_map([], map_row)
                .map_err(|e| ApiError::internal(format!("Suggestions map failed: {e}")))?;
            for row in rows {
                list.push(
                    row.map_err(|e| ApiError::internal(format!("Suggestion row error: {e}")))?,
                );
            }
        }

        Ok(list)
    })
    .await?;

    Ok(Json(json!({ "suggestions": suggestions })))
}

pub async fn create_suggestion(
    State(state): State<AppState>,
    headers: HeaderMap,
    Json(req): Json<CreateSuggestionRequest>,
) -> Result<(StatusCode, Json<SuggestionDto>), ApiError> {
    let auth = require_auth(&state.pool, &headers).await?;

    let act_citation = req.act_citation.trim().to_string();
    let act_len = act_citation.chars().count();
    if !(2..=120).contains(&act_len) {
        return Err(ApiError::bad_request(
            "act_citation must be between 2 and 120 characters",
        ));
    }

    let provision_citation = req.provision_citation.trim().to_string();
    let prov_len = provision_citation.chars().count();
    if !(1..=120).contains(&prov_len) {
        return Err(ApiError::bad_request(
            "provision_citation must be between 1 and 120 characters",
        ));
    }

    let official_url = validate_official_url(&req.official_url)?;

    let words = req.words.trim().to_string();
    let words_len = words.chars().count();
    if !(5..=2000).contains(&words_len) {
        return Err(ApiError::bad_request(
            "words must be between 5 and 2000 characters",
        ));
    }

    let family = validate_family(req.family.trim())?;
    let kind = validate_fault_kind(req.kind.trim())?;

    let explanation = req.explanation.trim().to_string();
    let exp_len = explanation.chars().count();
    if !(10..=4000).contains(&exp_len) {
        return Err(ApiError::bad_request(
            "explanation must be between 10 and 4000 characters",
        ));
    }

    let submitter_id = auth.user.id.clone();

    let created = run_db(&state.pool, move |conn| {
        let id = format!("sug_{}", generate_hex_token(6));
        let now = now_rfc3339();

        conn.execute(
            "INSERT INTO suggested_findings
             (id, submitter_id, act_citation, provision_citation, official_url, words, family, kind, explanation, status, reviewer_id, decision_note, created_at, reviewed_at)
             VALUES (?1, ?2, ?3, ?4, ?5, ?6, ?7, ?8, ?9, 'pending', NULL, NULL, ?10, NULL)",
            params![
                id,
                submitter_id,
                act_citation,
                provision_citation,
                official_url,
                words,
                family,
                kind,
                explanation,
                now
            ],
        )
        .map_err(|e| ApiError::internal(format!("Failed to create suggestion: {e}")))?;

        load_suggestion_dto(conn, &id)?
            .ok_or_else(|| ApiError::internal("Created suggestion missing"))
    })
    .await?;

    Ok((StatusCode::CREATED, Json(created)))
}

pub async fn decide_suggestion(
    State(state): State<AppState>,
    Path(suggestion_id): Path<String>,
    headers: HeaderMap,
    Json(req): Json<SuggestionDecisionRequest>,
) -> Result<Json<SuggestionDto>, ApiError> {
    let auth = require_reviewer(&state.pool, &headers).await?;
    let decision = req.decision.trim().to_string();
    if decision != "approved" && decision != "rejected" {
        return Err(ApiError::bad_request(
            "decision must be 'approved' or 'rejected'",
        ));
    }

    let note = req
        .note
        .map(|s| s.trim().to_string())
        .filter(|s| !s.is_empty());

    if let Some(ref n) = note {
        if n.chars().count() > 1000 {
            return Err(ApiError::bad_request(
                "note must be at most 1000 characters",
            ));
        }
    }

    if decision == "rejected" && note.is_none() {
        return Err(ApiError::bad_request(
            "A non-empty note is required when rejecting a suggestion",
        ));
    }

    let reviewer_id = auth.user.id.clone();

    let updated = run_db(&state.pool, move |conn| {
        let exists: Option<String> = conn
            .query_row(
                "SELECT id FROM suggested_findings WHERE id = ?1",
                params![suggestion_id],
                |r| r.get(0),
            )
            .optional()
            .map_err(|e| ApiError::internal(format!("Suggestion lookup failed: {e}")))?;
        if exists.is_none() {
            return Err(ApiError::not_found("Suggestion not found"));
        }

        let now = now_rfc3339();
        conn.execute(
            "UPDATE suggested_findings
             SET status = ?1, reviewer_id = ?2, decision_note = ?3, reviewed_at = ?4
             WHERE id = ?5",
            params![decision, reviewer_id, note, now, suggestion_id],
        )
        .map_err(|e| ApiError::internal(format!("Failed to update suggestion: {e}")))?;

        let action = if decision == "approved" {
            "approve_suggestion"
        } else {
            "reject_suggestion"
        };
        let reason = note.as_deref().unwrap_or("");
        log_moderation_event(
            conn,
            &reviewer_id,
            action,
            "suggestion",
            &suggestion_id,
            reason,
        )?;

        load_suggestion_dto(conn, &suggestion_id)?
            .ok_or_else(|| ApiError::internal("Updated suggestion missing"))
    })
    .await?;

    Ok(Json(updated))
}
