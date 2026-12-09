use std::net::SocketAddr;

use tracing_subscriber::EnvFilter;
use zurnalka_api::config::Config;
use zurnalka_api::db::{bootstrap_admin, init_pool};
use zurnalka_api::{build_router, AppState};

#[tokio::main]
async fn main() -> Result<(), Box<dyn std::error::Error + Send + Sync>> {
    tracing_subscriber::fmt()
        .with_env_filter(
            EnvFilter::try_from_default_env()
                .unwrap_or_else(|_| EnvFilter::new("zurnalka_api=info,tower_http=info")),
        )
        .init();

    let config = Config::from_env();
    let pool = init_pool(&config.db_path)?;
    bootstrap_admin(&pool, &config)?;

    let addr: SocketAddr = config.listen_addr.parse()?;
    let state = AppState::new(config, pool);
    let app = build_router(state);

    tracing::info!("zurnalka-api listening on {}", addr);
    let listener = tokio::net::TcpListener::bind(addr).await?;
    axum::serve(listener, app)
        .with_graceful_shutdown(shutdown_signal())
        .await?;
    Ok(())
}

async fn shutdown_signal() {
    let ctrl_c = async {
        let _ = tokio::signal::ctrl_c().await;
    };

    #[cfg(unix)]
    let terminate = async {
        if let Ok(mut sig) =
            tokio::signal::unix::signal(tokio::signal::unix::SignalKind::terminate())
        {
            sig.recv().await;
        }
    };

    #[cfg(not(unix))]
    let terminate = std::future::pending::<()>();

    tokio::select! {
        _ = ctrl_c => {},
        _ = terminate => {},
    }
}
