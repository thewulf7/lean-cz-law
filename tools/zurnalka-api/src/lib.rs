pub mod auth;
pub mod config;
pub mod db;
pub mod models;
pub mod ratelimit;
pub mod routes;

use axum::extract::State;
use axum::http::{header, HeaderName, HeaderValue, StatusCode};
use axum::middleware;
use axum::response::{IntoResponse, Response};
use axum::routing::{get, patch, post, put};
use axum::Router;
use tower_http::compression::CompressionLayer;
use tower_http::services::ServeDir;
use tower_http::set_header::SetResponseHeaderLayer;
use tower_http::trace::TraceLayer;

use crate::config::Config;
use crate::db::{run_db, DbPool};
use crate::ratelimit::RateLimiter;

#[derive(Clone)]
pub struct AppState {
    pub config: Config,
    pub pool: DbPool,
    pub rate_limiter: RateLimiter,
    pub http_client: reqwest::Client,
}

impl AppState {
    pub fn new(config: Config, pool: DbPool) -> Self {
        let rate_limiter = RateLimiter::new(
            config.auth_rate_limit_per_min,
            config.write_rate_limit_per_min,
        );
        let http_client = reqwest::Client::builder()
            .user_agent("zurnalka-api/0.1")
            .build()
            .expect("failed to build reqwest client");
        Self {
            config,
            pool,
            rate_limiter,
            http_client,
        }
    }
}

async fn healthz(State(state): State<AppState>) -> Response {
    let ping = run_db(&state.pool, |conn| {
        conn.query_row("SELECT 1", [], |r| r.get::<_, i64>(0))
            .map_err(|e| models::ApiError::internal(format!("DB ping failed: {e}")))
    })
    .await;

    match ping {
        Ok(_) => (
            StatusCode::OK,
            [(
                header::CONTENT_TYPE,
                HeaderValue::from_static("text/plain; charset=utf-8"),
            )],
            "ok",
        )
            .into_response(),
        Err(_) => (
            StatusCode::SERVICE_UNAVAILABLE,
            [(
                header::CONTENT_TYPE,
                HeaderValue::from_static("text/plain; charset=utf-8"),
            )],
            "db_unavailable",
        )
            .into_response(),
    }
}

pub fn build_router(state: AppState) -> Router {
    let static_dir = state.config.static_dir.clone();

    let api_routes = Router::new()
        // Auth
        .route("/auth/providers", get(routes::auth::providers))
        .route(
            "/auth/me",
            get(routes::auth::me).patch(routes::auth::update_me),
        )
        .route("/auth/register", post(routes::auth::register))
        .route("/auth/login", post(routes::auth::login))
        .route("/auth/logout", post(routes::auth::logout))
        .route("/auth/github/start", get(routes::auth::github_start))
        .route("/auth/github/callback", get(routes::auth::github_callback))
        // Reviews & Verdicts
        .route("/findings/summary", get(routes::reviews::findings_summary))
        .route(
            "/findings/{fault_id}/thread",
            get(routes::reviews::get_thread),
        )
        .route(
            "/findings/{fault_id}/comments",
            post(routes::reviews::create_comment),
        )
        .route(
            "/findings/{fault_id}/verdict",
            put(routes::reviews::upsert_verdict),
        )
        .route(
            "/comments/{comment_id}",
            patch(routes::reviews::edit_comment).delete(routes::reviews::delete_comment),
        )
        .route(
            "/comments/{comment_id}/vote",
            post(routes::reviews::toggle_vote),
        )
        .route(
            "/comments/{comment_id}/moderate",
            post(routes::reviews::moderate_comment),
        )
        .route(
            "/threads/{target_type}/{target_id}/lock",
            post(routes::reviews::lock_thread),
        )
        // Suggestions
        .route(
            "/suggestions",
            get(routes::suggestions::list_suggestions).post(routes::suggestions::create_suggestion),
        )
        .route(
            "/suggestions/{suggestion_id}/decision",
            post(routes::suggestions::decide_suggestion),
        )
        // Admin & Audit
        .route("/admin/users", get(routes::admin::list_users))
        .route("/admin/users/{user_id}", patch(routes::admin::update_user))
        .route("/admin/audit", get(routes::admin::list_audit))
        .layer(middleware::from_fn_with_state(
            state.clone(),
            auth::rate_limit_middleware,
        ))
        .layer(middleware::from_fn_with_state(
            state.clone(),
            auth::csrf_middleware,
        ));

    Router::new()
        .route("/healthz", get(healthz))
        .nest("/api/v1", api_routes)
        .fallback_service(ServeDir::new(static_dir))
        .layer(CompressionLayer::new())
        .layer(SetResponseHeaderLayer::overriding(
            HeaderName::from_static("x-content-type-options"),
            HeaderValue::from_static("nosniff"),
        ))
        .layer(SetResponseHeaderLayer::overriding(
            HeaderName::from_static("x-frame-options"),
            HeaderValue::from_static("SAMEORIGIN"),
        ))
        .layer(SetResponseHeaderLayer::overriding(
            HeaderName::from_static("referrer-policy"),
            HeaderValue::from_static("strict-origin-when-cross-origin"),
        ))
        .layer(TraceLayer::new_for_http())
        .with_state(state)
}
