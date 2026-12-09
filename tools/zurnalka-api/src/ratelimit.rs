use std::collections::{HashMap, VecDeque};
use std::sync::{Arc, Mutex};
use std::time::{Duration, Instant};

use axum::http::HeaderMap;

#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash)]
pub enum RateBucket {
    Auth,
    Write,
}

#[derive(Debug, Clone)]
pub struct RateLimiter {
    window: Duration,
    auth_limit: usize,
    write_limit: usize,
    entries: Arc<Mutex<HashMap<(RateBucket, String), VecDeque<Instant>>>>,
}

impl RateLimiter {
    pub fn new(auth_limit: usize, write_limit: usize) -> Self {
        Self {
            window: Duration::from_secs(60),
            auth_limit,
            write_limit,
            entries: Arc::new(Mutex::new(HashMap::new())),
        }
    }

    /// Returns `Ok(())` if allowed, or `Err(retry_after_secs)` if rate limited.
    pub fn check(&self, bucket: RateBucket, key: &str) -> Result<(), u64> {
        let limit = match bucket {
            RateBucket::Auth => self.auth_limit,
            RateBucket::Write => self.write_limit,
        };
        if limit == 0 {
            return Ok(());
        }

        let now = Instant::now();
        let cutoff = now.checked_sub(self.window).unwrap_or(now);

        let mut map = self.entries.lock().expect("rate limiter mutex poisoned");
        let queue = map.entry((bucket, key.to_string())).or_default();

        while let Some(&front) = queue.front() {
            if front <= cutoff {
                queue.pop_front();
            } else {
                break;
            }
        }

        if queue.len() >= limit {
            let retry_after = queue
                .front()
                .map(|&oldest| {
                    let elapsed = now.saturating_duration_since(oldest);
                    self.window
                        .saturating_sub(elapsed)
                        .as_secs()
                        .saturating_add(1)
                })
                .unwrap_or(1);
            return Err(retry_after);
        }

        queue.push_back(now);
        Ok(())
    }
}

pub fn extract_client_ip(headers: &HeaderMap) -> String {
    if let Some(ip) = headers
        .get("cf-connecting-ip")
        .and_then(|v| v.to_str().ok())
        .map(str::trim)
        .filter(|s| !s.is_empty())
    {
        return ip.to_string();
    }

    if let Some(xff) = headers
        .get("x-forwarded-for")
        .and_then(|v| v.to_str().ok())
        .and_then(|s| s.split(',').next())
        .map(str::trim)
        .filter(|s| !s.is_empty())
    {
        return xff.to_string();
    }

    "127.0.0.1".to_string()
}
