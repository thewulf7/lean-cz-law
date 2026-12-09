use std::path::Path;

use chrono::{SecondsFormat, Utc};
use r2d2::{CustomizeConnection, Pool, PooledConnection};
use r2d2_sqlite::SqliteConnectionManager;
use rusqlite::{params, Connection};
use uuid::Uuid;

use crate::auth::hash_password;
use crate::config::Config;
use crate::models::ApiError;

pub type DbPool = Pool<SqliteConnectionManager>;
pub type DbConn = PooledConnection<SqliteConnectionManager>;

const INIT_SQL: &str = include_str!("../migrations/001_init.sql");

#[derive(Debug)]
struct SqlitePragmas;

impl CustomizeConnection<Connection, rusqlite::Error> for SqlitePragmas {
    fn on_acquire(&self, conn: &mut Connection) -> Result<(), rusqlite::Error> {
        conn.execute_batch(
            "PRAGMA journal_mode = WAL;
             PRAGMA foreign_keys = ON;
             PRAGMA busy_timeout = 5000;",
        )
    }
}

pub fn init_pool(db_path: &Path) -> Result<DbPool, Box<dyn std::error::Error + Send + Sync>> {
    if let Some(parent) = db_path.parent() {
        if !parent.as_os_str().is_empty() {
            std::fs::create_dir_all(parent)?;
        }
    }

    let manager = SqliteConnectionManager::file(db_path);
    let pool = Pool::builder()
        .max_size(16)
        .connection_customizer(Box::new(SqlitePragmas))
        .build(manager)?;

    {
        let conn = pool.get()?;
        conn.execute_batch(INIT_SQL)?;
    }

    Ok(pool)
}

pub fn bootstrap_admin(
    pool: &DbPool,
    config: &Config,
) -> Result<(), Box<dyn std::error::Error + Send + Sync>> {
    let (Some(raw_email), Some(raw_password)) = (&config.admin_email, &config.admin_password)
    else {
        return Ok(());
    };

    let email = raw_email.trim().to_ascii_lowercase();
    if email.is_empty() || raw_password.is_empty() {
        return Ok(());
    }

    let conn = pool.get()?;
    let existing: Option<String> = conn
        .query_row(
            "SELECT id FROM users WHERE email = ?1",
            params![email],
            |row| row.get(0),
        )
        .ok();

    let now = now_rfc3339();
    if let Some(user_id) = existing {
        conn.execute(
            "UPDATE users SET role = 'admin', status = 'active', updated_at = ?1 WHERE id = ?2",
            params![now, user_id],
        )?;
    } else {
        let password_hash = hash_password(raw_password).map_err(|e| e.message)?;
        let id = Uuid::new_v4().to_string();
        let display_name = config.admin_name.trim().to_string();
        let display_name = if display_name.chars().count() < 2 {
            "Admin".to_string()
        } else {
            display_name
        };

        conn.execute(
            "INSERT INTO users (id, email, display_name, bio, password_hash, role, status, created_at, updated_at)
             VALUES (?1, ?2, ?3, '', ?4, 'admin', 'active', ?5, ?5)",
            params![id, email, display_name, password_hash, now],
        )?;
    }

    Ok(())
}

pub async fn run_db<F, T>(pool: &DbPool, f: F) -> Result<T, ApiError>
where
    F: FnOnce(&mut Connection) -> Result<T, ApiError> + Send + 'static,
    T: Send + 'static,
{
    let pool = pool.clone();
    tokio::task::spawn_blocking(move || {
        let mut conn: DbConn = pool
            .get()
            .map_err(|e| ApiError::internal(format!("Database pool error: {e}")))?;
        f(&mut conn)
    })
    .await
    .map_err(|e| ApiError::internal(format!("Database task failed: {e}")))?
}

pub fn now_rfc3339() -> String {
    Utc::now().to_rfc3339_opts(SecondsFormat::Secs, true)
}

pub fn log_moderation_event(
    conn: &Connection,
    actor_id: &str,
    action: &str,
    target_type: &str,
    target_id: &str,
    reason: &str,
) -> Result<(), ApiError> {
    let now = now_rfc3339();
    conn.execute(
        "INSERT INTO moderation_events (actor_id, action, target_type, target_id, reason, created_at)
         VALUES (?1, ?2, ?3, ?4, ?5, ?6)",
        params![actor_id, action, target_type, target_id, reason, now],
    )
    .map_err(|e| ApiError::internal(format!("Failed to record moderation event: {e}")))?;
    Ok(())
}

pub fn is_unique_violation(err: &rusqlite::Error) -> bool {
    match err {
        rusqlite::Error::SqliteFailure(e, _) => {
            e.code == rusqlite::ErrorCode::ConstraintViolation
                && (e.extended_code == 2067 || e.extended_code == 1555)
        }
        _ => false,
    }
}
