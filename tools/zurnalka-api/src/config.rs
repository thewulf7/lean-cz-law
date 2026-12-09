use std::env;
use std::path::PathBuf;

#[derive(Debug, Clone)]
pub struct Config {
    pub static_dir: PathBuf,
    pub db_path: PathBuf,
    pub listen_addr: String,
    pub public_origin: Option<String>,
    pub secure_cookies: bool,
    pub admin_email: Option<String>,
    pub admin_password: Option<String>,
    pub admin_name: String,
    pub github_client_id: Option<String>,
    pub github_client_secret: Option<String>,
    pub auth_rate_limit_per_min: usize,
    pub write_rate_limit_per_min: usize,
}

impl Config {
    pub fn from_env() -> Self {
        let static_dir = PathBuf::from(
            env::var("ZURNALKA_STATIC_DIR").unwrap_or_else(|_| "results".to_string()),
        );
        let db_path = PathBuf::from(
            env::var("ZURNALKA_DB_PATH").unwrap_or_else(|_| "data/zurnalka.db".to_string()),
        );
        let listen_addr =
            env::var("ZURNALKA_LISTEN_ADDR").unwrap_or_else(|_| "0.0.0.0:8080".to_string());
        let public_origin = env_non_empty("ZURNALKA_PUBLIC_ORIGIN");
        let secure_cookies = env::var("ZURNALKA_SECURE_COOKIES")
            .map(|v| matches!(v.to_ascii_lowercase().as_str(), "1" | "true" | "yes"))
            .unwrap_or(true);
        let admin_email = env_non_empty("ZURNALKA_ADMIN_EMAIL");
        let admin_password = env_non_empty("ZURNALKA_ADMIN_PASSWORD");
        let admin_name =
            env_non_empty("ZURNALKA_ADMIN_NAME").unwrap_or_else(|| "Admin".to_string());
        let github_client_id = env_non_empty("GITHUB_CLIENT_ID");
        let github_client_secret = env_non_empty("GITHUB_CLIENT_SECRET");
        let auth_rate_limit_per_min = env::var("ZURNALKA_AUTH_RATE_LIMIT")
            .ok()
            .and_then(|v| v.parse().ok())
            .unwrap_or(15);
        let write_rate_limit_per_min = env::var("ZURNALKA_WRITE_RATE_LIMIT")
            .ok()
            .and_then(|v| v.parse().ok())
            .unwrap_or(60);

        Self {
            static_dir,
            db_path,
            listen_addr,
            public_origin,
            secure_cookies,
            admin_email,
            admin_password,
            admin_name,
            github_client_id,
            github_client_secret,
            auth_rate_limit_per_min,
            write_rate_limit_per_min,
        }
    }

    pub fn github_oauth_enabled(&self) -> bool {
        self.github_client_id.is_some() && self.github_client_secret.is_some()
    }
}

fn env_non_empty(key: &str) -> Option<String> {
    env::var(key)
        .ok()
        .map(|s| s.trim().to_string())
        .filter(|s| !s.is_empty())
}
