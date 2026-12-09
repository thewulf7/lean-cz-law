use axum::http::StatusCode;
use axum::response::{IntoResponse, Response};
use axum::Json;
use serde::{Deserialize, Serialize};
use serde_json::json;

pub const VALID_VERDICTS: &[&str] = &[
    "confirm",
    "false_positive",
    "needs_context",
    "fixed_in_amendment",
];

pub const VALID_FAMILIES: &[&str] = &["reference", "numbering", "wording", "logic", "outdated"];

pub const VALID_FAULT_KINDS: &[&str] = &[
    "danglingRef",
    "refToInactive",
    "wrongReference",
    "duplicateDesignation",
    "designationGap",
    "wrongWord",
    "missingWord",
    "extraWord",
    "punctuation",
    "figureSlip",
    "contradiction",
    "gap",
    "impossibleRule",
    "circular",
    "conflictingDefinition",
    "invertedRule",
    "expired",
    "staleName",
    "heldUnconstitutional",
];

pub const VALID_ROLES: &[&str] = &["user", "reviewer", "admin"];
pub const VALID_USER_STATUSES: &[&str] = &["active", "suspended"];
pub const VALID_SUGGESTION_STATUSES: &[&str] = &["pending", "approved", "rejected"];
pub const VALID_TARGET_TYPES: &[&str] = &["fault", "suggestion"];

#[derive(Debug)]
pub struct ApiError {
    pub status: StatusCode,
    pub message: String,
    pub retry_after: Option<u64>,
}

impl ApiError {
    pub fn new(status: StatusCode, message: impl Into<String>) -> Self {
        Self {
            status,
            message: message.into(),
            retry_after: None,
        }
    }

    pub fn bad_request(msg: impl Into<String>) -> Self {
        Self::new(StatusCode::BAD_REQUEST, msg)
    }

    pub fn unauthorized(msg: impl Into<String>) -> Self {
        Self::new(StatusCode::UNAUTHORIZED, msg)
    }

    pub fn forbidden(msg: impl Into<String>) -> Self {
        Self::new(StatusCode::FORBIDDEN, msg)
    }

    pub fn not_found(msg: impl Into<String>) -> Self {
        Self::new(StatusCode::NOT_FOUND, msg)
    }

    pub fn conflict(msg: impl Into<String>) -> Self {
        Self::new(StatusCode::CONFLICT, msg)
    }

    pub fn locked(msg: impl Into<String>) -> Self {
        Self::new(StatusCode::LOCKED, msg)
    }

    pub fn too_many_requests(retry_after: u64) -> Self {
        Self {
            status: StatusCode::TOO_MANY_REQUESTS,
            message: "Too many requests".to_string(),
            retry_after: Some(retry_after),
        }
    }

    pub fn internal(msg: impl Into<String>) -> Self {
        Self::new(StatusCode::INTERNAL_SERVER_ERROR, msg)
    }

    pub fn not_implemented(msg: impl Into<String>) -> Self {
        Self::new(StatusCode::NOT_IMPLEMENTED, msg)
    }
}

impl IntoResponse for ApiError {
    fn into_response(self) -> Response {
        let mut resp = (self.status, Json(json!({ "error": self.message }))).into_response();
        if let Some(secs) = self.retry_after {
            if let Ok(hv) = secs.to_string().parse() {
                resp.headers_mut().insert("retry-after", hv);
            }
        }
        resp
    }
}

/// Private user DTO returned only to self (`/api/v1/auth/*`) or admins (`/api/v1/admin/users`).
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct PrivateUserDto {
    pub id: String,
    pub email: String,
    pub display_name: String,
    pub bio: String,
    pub role: String,
    pub status: String,
    pub created_at: String,
}

/// Public author DTO for comments. NEVER contains email or password_hash.
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct PublicAuthorDto {
    pub id: String,
    pub display_name: String,
    pub role: String,
    pub bio: String,
}

/// Public user ref DTO for suggestions. NEVER contains email or password_hash.
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct PublicUserRefDto {
    pub id: String,
    pub display_name: String,
    pub role: String,
}

#[derive(Debug, Clone, Serialize, Deserialize, Default)]
pub struct VerdictCounts {
    pub confirm: i64,
    pub false_positive: i64,
    pub needs_context: i64,
    pub fixed_in_amendment: i64,
}

impl VerdictCounts {
    pub fn add(&mut self, verdict: &str, count: i64) {
        match verdict {
            "confirm" => self.confirm += count,
            "false_positive" => self.false_positive += count,
            "needs_context" => self.needs_context += count,
            "fixed_in_amendment" => self.fixed_in_amendment += count,
            _ => {}
        }
    }
}

#[derive(Debug, Clone, Serialize, Deserialize, Default)]
pub struct FindingSummaryEntry {
    pub comment_count: i64,
    pub verdicts: VerdictCounts,
    pub locked: bool,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct CommentDto {
    pub id: String,
    pub parent_id: Option<String>,
    pub author: PublicAuthorDto,
    pub body: String,
    pub verdict: Option<String>,
    pub status: String,
    pub moderation_reason: Option<String>,
    pub votes: i64,
    pub voted_by_me: bool,
    pub created_at: String,
    pub edited_at: Option<String>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct ThreadResponse {
    pub fault_id: String,
    pub locked: bool,
    pub lock_reason: Option<String>,
    pub verdicts: VerdictCounts,
    pub my_verdict: Option<String>,
    pub comments: Vec<CommentDto>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct SuggestionDto {
    pub id: String,
    pub act_citation: String,
    pub provision_citation: String,
    pub official_url: String,
    pub words: String,
    pub family: String,
    pub kind: String,
    pub explanation: String,
    pub status: String,
    pub decision_note: Option<String>,
    pub submitter: PublicUserRefDto,
    pub reviewer: Option<PublicUserRefDto>,
    pub created_at: String,
    pub reviewed_at: Option<String>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct AuditEventDto {
    pub id: i64,
    pub actor_name: String,
    pub action: String,
    pub target_type: String,
    pub target_id: String,
    pub reason: String,
    pub created_at: String,
}

// --- Validation helpers ---

pub fn validate_email(raw: &str) -> Result<String, ApiError> {
    let email = raw.trim().to_ascii_lowercase();
    if email.is_empty() || email.len() > 254 || email.chars().any(char::is_whitespace) {
        return Err(ApiError::bad_request("Invalid email address"));
    }
    let Some((local, domain)) = email.split_once('@') else {
        return Err(ApiError::bad_request("Invalid email address"));
    };
    if local.is_empty() || domain.is_empty() || !domain.contains('.') || domain.contains('@') {
        return Err(ApiError::bad_request("Invalid email address"));
    }
    Ok(email)
}

pub fn validate_display_name(raw: &str) -> Result<String, ApiError> {
    let name = raw.trim().to_string();
    let len = name.chars().count();
    if !(2..=40).contains(&len) {
        return Err(ApiError::bad_request(
            "Display name must be between 2 and 40 characters",
        ));
    }
    Ok(name)
}

pub fn validate_bio(raw: &str) -> Result<String, ApiError> {
    let bio = raw.trim().to_string();
    if bio.chars().count() > 240 {
        return Err(ApiError::bad_request("Bio must be at most 240 characters"));
    }
    Ok(bio)
}

pub fn validate_password(raw: &str) -> Result<(), ApiError> {
    let len = raw.chars().count();
    if !(10..=128).contains(&len) {
        return Err(ApiError::bad_request(
            "Password must be between 10 and 128 characters",
        ));
    }
    Ok(())
}

pub fn validate_verdict(raw: &str) -> Result<&'static str, ApiError> {
    VALID_VERDICTS
        .iter()
        .copied()
        .find(|&v| v == raw)
        .ok_or_else(|| ApiError::bad_request("Invalid verdict value"))
}

pub fn validate_comment_body(raw: &str) -> Result<String, ApiError> {
    let body = raw.trim().to_string();
    let len = body.chars().count();
    if !(1..=4000).contains(&len) {
        return Err(ApiError::bad_request(
            "Comment body must be between 1 and 4000 characters",
        ));
    }
    Ok(body)
}

pub fn validate_official_url(raw: &str) -> Result<String, ApiError> {
    let url = raw.trim().to_string();
    if url.len() > 500 || url.chars().any(char::is_whitespace) {
        return Err(ApiError::bad_request("Invalid official_url"));
    }
    if !(url.starts_with("https://www.e-sbirka.cz/") || url.starts_with("https://e-sbirka.gov.cz/"))
    {
        return Err(ApiError::bad_request(
            "official_url must start with https://www.e-sbirka.cz/ or https://e-sbirka.gov.cz/",
        ));
    }
    Ok(url)
}

pub fn validate_family(raw: &str) -> Result<&'static str, ApiError> {
    VALID_FAMILIES
        .iter()
        .copied()
        .find(|&f| f == raw)
        .ok_or_else(|| ApiError::bad_request("Invalid family value"))
}

pub fn validate_fault_kind(raw: &str) -> Result<&'static str, ApiError> {
    VALID_FAULT_KINDS
        .iter()
        .copied()
        .find(|&k| k == raw)
        .ok_or_else(|| ApiError::bad_request("Invalid kind value"))
}

pub fn validate_role(raw: &str) -> Result<&'static str, ApiError> {
    VALID_ROLES
        .iter()
        .copied()
        .find(|&r| r == raw)
        .ok_or_else(|| ApiError::bad_request("Invalid role value"))
}

pub fn validate_user_status(raw: &str) -> Result<&'static str, ApiError> {
    VALID_USER_STATUSES
        .iter()
        .copied()
        .find(|&s| s == raw)
        .ok_or_else(|| ApiError::bad_request("Invalid status value"))
}

pub fn validate_suggestion_status(raw: &str) -> Result<&'static str, ApiError> {
    VALID_SUGGESTION_STATUSES
        .iter()
        .copied()
        .find(|&s| s == raw)
        .ok_or_else(|| ApiError::bad_request("Invalid suggestion status filter"))
}

pub fn validate_target_type(raw: &str) -> Result<&'static str, ApiError> {
    VALID_TARGET_TYPES
        .iter()
        .copied()
        .find(|&t| t == raw)
        .ok_or_else(|| ApiError::bad_request("Invalid target_type"))
}
