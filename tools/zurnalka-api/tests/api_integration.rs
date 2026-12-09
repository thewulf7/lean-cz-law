use axum::body::Body;
use axum::http::{header, Method, Request, StatusCode};
use http_body_util::BodyExt;
use serde_json::{json, Value};
use tempfile::TempDir;
use tower::ServiceExt;
use zurnalka_api::config::Config;
use zurnalka_api::db::{bootstrap_admin, init_pool};
use zurnalka_api::{build_router, AppState};

struct TestApp {
    _tmp: TempDir,
    router: axum::Router,
}

impl TestApp {
    fn new(auth_limit: usize, write_limit: usize) -> Self {
        let tmp = TempDir::new().expect("tempdir");
        let static_dir = tmp.path().join("static");
        std::fs::create_dir_all(&static_dir).expect("static dir");
        std::fs::write(static_dir.join("index.html"), "<h1>Zurnalka Test</h1>")
            .expect("index.html");

        let db_path = tmp.path().join("zurnalka.db");
        let config = Config {
            static_dir,
            db_path: db_path.clone(),
            listen_addr: "127.0.0.1:0".to_string(),
            public_origin: Some("https://zurnalka.cz".to_string()),
            secure_cookies: false,
            admin_email: Some("admin@zurnalka.cz".to_string()),
            admin_password: Some("AdminSuperSecret123!".to_string()),
            admin_name: "SiteAdmin".to_string(),
            github_client_id: None,
            github_client_secret: None,
            auth_rate_limit_per_min: auth_limit,
            write_rate_limit_per_min: write_limit,
        };

        let pool = init_pool(&db_path).expect("init_pool");
        bootstrap_admin(&pool, &config).expect("bootstrap_admin");
        let state = AppState::new(config, pool);
        let router = build_router(state);
        Self { _tmp: tmp, router }
    }

    async fn send(&self, req: Request<Body>) -> (StatusCode, axum::http::HeaderMap, Vec<u8>) {
        let resp = self
            .router
            .clone()
            .oneshot(req)
            .await
            .expect("oneshot failed");
        let status = resp.status();
        let headers = resp.headers().clone();
        let bytes = resp
            .into_body()
            .collect()
            .await
            .expect("collect body")
            .to_bytes()
            .to_vec();
        (status, headers, bytes)
    }

    async fn json_req(
        &self,
        method: Method,
        uri: &str,
        cookie: Option<&str>,
        body: Option<Value>,
    ) -> (StatusCode, axum::http::HeaderMap, Value) {
        let mut builder = Request::builder().method(method.clone()).uri(uri);
        if matches!(
            method,
            Method::POST | Method::PUT | Method::PATCH | Method::DELETE
        ) {
            builder = builder
                .header("x-requested-with", "fetch")
                .header("origin", "https://zurnalka.cz");
        }
        if let Some(c) = cookie {
            builder = builder.header(header::COOKIE, c);
        }
        let req = if let Some(v) = body {
            builder
                .header(header::CONTENT_TYPE, "application/json")
                .body(Body::from(v.to_string()))
                .unwrap()
        } else {
            builder.body(Body::empty()).unwrap()
        };

        let (status, headers, bytes) = self.send(req).await;
        let json_val = if bytes.is_empty() {
            Value::Null
        } else {
            serde_json::from_slice(&bytes).unwrap_or(Value::Null)
        };
        (status, headers, json_val)
    }

    async fn register(&self, email: &str, display_name: &str, password: &str) -> (Value, String) {
        let (status, headers, body) = self
            .json_req(
                Method::POST,
                "/api/v1/auth/register",
                None,
                Some(json!({
                    "email": email,
                    "display_name": display_name,
                    "password": password,
                    "bio": "Legal reviewer"
                })),
            )
            .await;
        assert_eq!(status, StatusCode::CREATED, "register failed: {body}");
        let cookie = extract_session_cookie(&headers);
        (body, cookie)
    }

    async fn login(&self, email: &str, password: &str) -> (StatusCode, Option<String>, Value) {
        let (status, headers, body) = self
            .json_req(
                Method::POST,
                "/api/v1/auth/login",
                None,
                Some(json!({
                    "email": email,
                    "password": password
                })),
            )
            .await;
        let cookie = if status == StatusCode::OK {
            Some(extract_session_cookie(&headers))
        } else {
            None
        };
        (status, cookie, body)
    }
}

fn extract_session_cookie(headers: &axum::http::HeaderMap) -> String {
    let raw = headers
        .get(header::SET_COOKIE)
        .expect("missing Set-Cookie")
        .to_str()
        .unwrap();
    assert!(raw.contains("HttpOnly"));
    assert!(raw.contains("SameSite=Lax"));
    raw.split(';').next().unwrap().to_string()
}

fn assert_no_pii_in_json(val: &Value) {
    match val {
        Value::Object(map) => {
            for (k, v) in map {
                assert_ne!(k, "email", "PII leak: 'email' found in public response");
                assert_ne!(
                    k, "password_hash",
                    "PII leak: 'password_hash' found in public response"
                );
                assert_no_pii_in_json(v);
            }
        }
        Value::Array(arr) => {
            for item in arr {
                assert_no_pii_in_json(item);
            }
        }
        _ => {}
    }
}

#[tokio::test]
async fn healthz_static_and_security_headers() {
    let app = TestApp::new(100, 100);

    let (status, headers, body) = app
        .send(
            Request::builder()
                .uri("/healthz")
                .body(Body::empty())
                .unwrap(),
        )
        .await;
    assert_eq!(status, StatusCode::OK);
    assert_eq!(String::from_utf8_lossy(&body), "ok");
    assert_eq!(headers.get("x-content-type-options").unwrap(), "nosniff");
    assert_eq!(headers.get("x-frame-options").unwrap(), "SAMEORIGIN");
    assert_eq!(
        headers.get("referrer-policy").unwrap(),
        "strict-origin-when-cross-origin"
    );

    let (status, _, body) = app
        .send(Request::builder().uri("/").body(Body::empty()).unwrap())
        .await;
    assert_eq!(status, StatusCode::OK);
    assert!(String::from_utf8_lossy(&body).contains("Zurnalka Test"));
}

#[tokio::test]
async fn us1_auth_lifecycle_and_profile() {
    let app = TestApp::new(100, 100);

    // Providers
    let (status, _, body) = app
        .json_req(Method::GET, "/api/v1/auth/providers", None, None)
        .await;
    assert_eq!(status, StatusCode::OK);
    assert_eq!(body, json!({"local": true, "github": false}));

    // GitHub unconfigured -> 501
    let (status, _, _) = app
        .json_req(Method::GET, "/api/v1/auth/github/start", None, None)
        .await;
    assert_eq!(status, StatusCode::NOT_IMPLEMENTED);

    let (status, _, _) = app
        .json_req(Method::GET, "/api/v1/auth/github/callback", None, None)
        .await;
    assert_eq!(status, StatusCode::NOT_IMPLEMENTED);

    // Anonymous /me -> 401
    let (status, _, _) = app
        .json_req(Method::GET, "/api/v1/auth/me", None, None)
        .await;
    assert_eq!(status, StatusCode::UNAUTHORIZED);

    // Register
    let (user, cookie1) = app
        .register("alice@example.cz", "Alice Novak", "StrongPass1234!")
        .await;
    assert_eq!(user["email"], "alice@example.cz");
    assert_eq!(user["role"], "user");
    assert_eq!(user["status"], "active");

    // Duplicate email -> 409
    let (status, _, _) = app
        .json_req(
            Method::POST,
            "/api/v1/auth/register",
            None,
            Some(json!({
                "email": "ALICE@example.cz",
                "display_name": "Alice2",
                "password": "StrongPass1234!"
            })),
        )
        .await;
    assert_eq!(status, StatusCode::CONFLICT);

    // /me works
    let (status, _, me) = app
        .json_req(Method::GET, "/api/v1/auth/me", Some(&cookie1), None)
        .await;
    assert_eq!(status, StatusCode::OK);
    assert_eq!(me["display_name"], "Alice Novak");

    // Login second session
    let (status, cookie2_opt, _) = app.login("alice@example.cz", "StrongPass1234!").await;
    assert_eq!(status, StatusCode::OK);
    let cookie2 = cookie2_opt.unwrap();

    // Wrong password -> 401
    let (status, _, _) = app.login("alice@example.cz", "WrongPass1234!").await;
    assert_eq!(status, StatusCode::UNAUTHORIZED);

    // Update profile + password on cookie1 -> revokes cookie2
    let (status, _, updated) = app
        .json_req(
            Method::PATCH,
            "/api/v1/auth/me",
            Some(&cookie1),
            Some(json!({
                "display_name": "Alice N.",
                "bio": "Constitutional law",
                "current_password": "StrongPass1234!",
                "new_password": "NewStrongPass999!"
            })),
        )
        .await;
    assert_eq!(status, StatusCode::OK);
    assert_eq!(updated["display_name"], "Alice N.");
    assert_eq!(updated["bio"], "Constitutional law");

    // cookie1 still works, cookie2 revoked
    let (status, _, _) = app
        .json_req(Method::GET, "/api/v1/auth/me", Some(&cookie1), None)
        .await;
    assert_eq!(status, StatusCode::OK);

    let (status, _, _) = app
        .json_req(Method::GET, "/api/v1/auth/me", Some(&cookie2), None)
        .await;
    assert_eq!(status, StatusCode::UNAUTHORIZED);

    // Logout cookie1 -> 204 and revoked
    let (status, _, _) = app
        .json_req(Method::POST, "/api/v1/auth/logout", Some(&cookie1), None)
        .await;
    assert_eq!(status, StatusCode::NO_CONTENT);

    let (status, _, _) = app
        .json_req(Method::GET, "/api/v1/auth/me", Some(&cookie1), None)
        .await;
    assert_eq!(status, StatusCode::UNAUTHORIZED);
}

#[tokio::test]
async fn us2_reviews_verdicts_votes_and_pii_exclusion() {
    let app = TestApp::new(100, 100);
    let (_, alice_cookie) = app
        .register("alice@example.cz", "Alice", "Password12345!")
        .await;
    let (_, bob_cookie) = app
        .register("bob@example.cz", "Bob", "Password12345!")
        .await;

    let fault_id = "f_aecd659e40ec";

    // Post comment + verdict
    let (status, _, c1) = app
        .json_req(
            Method::POST,
            &format!("/api/v1/findings/{fault_id}/comments"),
            Some(&alice_cookie),
            Some(json!({
                "body": "Confirmed dangling reference in § 42.",
                "verdict": "confirm"
            })),
        )
        .await;
    assert_eq!(status, StatusCode::CREATED);
    let c1_id = c1["id"].as_str().unwrap().to_string();
    assert_eq!(c1["verdict"], "confirm");
    assert_no_pii_in_json(&c1);

    // Bob replies to c1
    let (status, _, c2) = app
        .json_req(
            Method::POST,
            &format!("/api/v1/findings/{fault_id}/comments"),
            Some(&bob_cookie),
            Some(json!({
                "body": "Agreed, saw this in 2024 amendment too.",
                "parent_id": c1_id
            })),
        )
        .await;
    assert_eq!(status, StatusCode::CREATED);
    let c2_id = c2["id"].as_str().unwrap().to_string();

    // Second-level reply rejected (400)
    let (status, _, _) = app
        .json_req(
            Method::POST,
            &format!("/api/v1/findings/{fault_id}/comments"),
            Some(&alice_cookie),
            Some(json!({
                "body": "Nested too deep",
                "parent_id": c2_id
            })),
        )
        .await;
    assert_eq!(status, StatusCode::BAD_REQUEST);

    // Bob upvotes c1 twice (toggle on then off then on)
    let (status, _, v1) = app
        .json_req(
            Method::POST,
            &format!("/api/v1/comments/{c1_id}/vote"),
            Some(&bob_cookie),
            None,
        )
        .await;
    assert_eq!(status, StatusCode::OK);
    assert_eq!(v1, json!({"voted": true, "votes": 1}));

    let (status, _, v2) = app
        .json_req(
            Method::POST,
            &format!("/api/v1/comments/{c1_id}/vote"),
            Some(&bob_cookie),
            None,
        )
        .await;
    assert_eq!(status, StatusCode::OK);
    assert_eq!(v2, json!({"voted": false, "votes": 0}));

    let (status, _, _) = app
        .json_req(
            Method::POST,
            &format!("/api/v1/comments/{c1_id}/vote"),
            Some(&bob_cookie),
            None,
        )
        .await;
    assert_eq!(status, StatusCode::OK);

    // Alice updates verdict via PUT
    let (status, _, vr) = app
        .json_req(
            Method::PUT,
            &format!("/api/v1/findings/{fault_id}/verdict"),
            Some(&alice_cookie),
            Some(json!({"verdict": "needs_context"})),
        )
        .await;
    assert_eq!(status, StatusCode::OK);
    assert_eq!(vr["my_verdict"], "needs_context");
    assert_eq!(vr["verdicts"]["confirm"], 0);
    assert_eq!(vr["verdicts"]["needs_context"], 1);

    // Summary reflects counts
    let (status, _, summary) = app
        .json_req(Method::GET, "/api/v1/findings/summary", None, None)
        .await;
    assert_eq!(status, StatusCode::OK);
    assert_eq!(summary[fault_id]["comment_count"], 2);
    assert_eq!(summary[fault_id]["verdicts"]["needs_context"], 1);
    assert_eq!(summary[fault_id]["locked"], false);

    // Bob cannot edit Alice's comment -> 403
    let (status, _, _) = app
        .json_req(
            Method::PATCH,
            &format!("/api/v1/comments/{c1_id}"),
            Some(&bob_cookie),
            Some(json!({"body": "hijack"})),
        )
        .await;
    assert_eq!(status, StatusCode::FORBIDDEN);

    // Alice edits her comment -> 200 with edited_at
    let (status, _, edited) = app
        .json_req(
            Method::PATCH,
            &format!("/api/v1/comments/{c1_id}"),
            Some(&alice_cookie),
            Some(json!({"body": "Updated legal note."})),
        )
        .await;
    assert_eq!(status, StatusCode::OK);
    assert_eq!(edited["body"], "Updated legal note.");
    assert!(edited["edited_at"].is_string());

    // Bob cannot delete Alice's comment -> 403
    let (status, _, _) = app
        .json_req(
            Method::DELETE,
            &format!("/api/v1/comments/{c1_id}"),
            Some(&bob_cookie),
            None,
        )
        .await;
    assert_eq!(status, StatusCode::FORBIDDEN);

    // Alice soft-deletes her comment -> 204
    let (status, _, _) = app
        .json_req(
            Method::DELETE,
            &format!("/api/v1/comments/{c1_id}"),
            Some(&alice_cookie),
            None,
        )
        .await;
    assert_eq!(status, StatusCode::NO_CONTENT);

    // Public thread shows deleted body as "" and leaks zero PII
    let (status, _, thread) = app
        .json_req(
            Method::GET,
            &format!("/api/v1/findings/{fault_id}/thread"),
            Some(&bob_cookie),
            None,
        )
        .await;
    assert_eq!(status, StatusCode::OK);
    assert_no_pii_in_json(&thread);
    let comments = thread["comments"].as_array().unwrap();
    assert_eq!(comments.len(), 2);
    assert_eq!(comments[0]["status"], "deleted");
    assert_eq!(comments[0]["body"], "");
    assert_eq!(comments[0]["votes"], 1);
    assert_eq!(comments[0]["voted_by_me"], true);
}

#[tokio::test]
async fn us3_suggestions_validation_and_triage() {
    let app = TestApp::new(100, 100);
    let (_, user_cookie) = app
        .register("citizen@example.cz", "Citizen", "Password12345!")
        .await;
    let (_, admin_cookie_opt, _) = app.login("admin@zurnalka.cz", "AdminSuperSecret123!").await;
    let admin_cookie = admin_cookie_opt.unwrap();

    // Non-e-sbirka URL rejected -> 400
    let (status, _, _) = app
        .json_req(
            Method::POST,
            "/api/v1/suggestions",
            Some(&user_cookie),
            Some(json!({
                "act_citation": "89/2012 Sb.",
                "provision_citation": "§ 123 odst. 4",
                "official_url": "https://example.com/fake",
                "words": "Odkaz na neexistující odstavec.",
                "family": "reference",
                "kind": "danglingRef",
                "explanation": "Odstavec 9 neexistuje v tomto zákoně."
            })),
        )
        .await;
    assert_eq!(status, StatusCode::BAD_REQUEST);

    // Valid e-sbirka URL -> 201
    let (status, _, sug) = app
        .json_req(
            Method::POST,
            "/api/v1/suggestions",
            Some(&user_cookie),
            Some(json!({
                "act_citation": "89/2012 Sb.",
                "provision_citation": "§ 123 odst. 4",
                "official_url": "https://www.e-sbirka.cz/sb/2012/89",
                "words": "Odkaz na neexistující odstavec.",
                "family": "reference",
                "kind": "danglingRef",
                "explanation": "Odstavec 9 neexistuje v tomto zákoně."
            })),
        )
        .await;
    assert_eq!(status, StatusCode::CREATED);
    assert!(sug["id"].as_str().unwrap().starts_with("sug_"));
    assert_eq!(sug["status"], "pending");
    assert_no_pii_in_json(&sug);
    let sug_id = sug["id"].as_str().unwrap().to_string();

    // Regular user cannot decide -> 403
    let (status, _, _) = app
        .json_req(
            Method::POST,
            &format!("/api/v1/suggestions/{sug_id}/decision"),
            Some(&user_cookie),
            Some(json!({"decision": "approved"})),
        )
        .await;
    assert_eq!(status, StatusCode::FORBIDDEN);

    // Reject without note -> 400
    let (status, _, _) = app
        .json_req(
            Method::POST,
            &format!("/api/v1/suggestions/{sug_id}/decision"),
            Some(&admin_cookie),
            Some(json!({"decision": "rejected"})),
        )
        .await;
    assert_eq!(status, StatusCode::BAD_REQUEST);

    // Approve as admin -> 200
    let (status, _, approved) = app
        .json_req(
            Method::POST,
            &format!("/api/v1/suggestions/{sug_id}/decision"),
            Some(&admin_cookie),
            Some(json!({"decision": "approved", "note": "Verified against e-Sbirka"})),
        )
        .await;
    assert_eq!(status, StatusCode::OK);
    assert_eq!(approved["status"], "approved");
    assert_eq!(approved["reviewer"]["display_name"], "SiteAdmin");
    assert_no_pii_in_json(&approved);

    // List approved suggestions
    let (status, _, list) = app
        .json_req(
            Method::GET,
            "/api/v1/suggestions?status=approved",
            None,
            None,
        )
        .await;
    assert_eq!(status, StatusCode::OK);
    assert_no_pii_in_json(&list);
    assert_eq!(list["suggestions"].as_array().unwrap().len(), 1);
}

#[tokio::test]
async fn us4_rbac_moderation_thread_lock_and_suspend_revocation() {
    let app = TestApp::new(100, 100);
    let (user_a, a_cookie) = app
        .register("usera@example.cz", "UserA", "Password12345!")
        .await;
    let (user_b, b_cookie) = app
        .register("userb@example.cz", "UserB", "Password12345!")
        .await;
    let (_, admin_cookie_opt, _) = app.login("admin@zurnalka.cz", "AdminSuperSecret123!").await;
    let admin_cookie = admin_cookie_opt.unwrap();

    let user_a_id = user_a["id"].as_str().unwrap().to_string();
    let user_b_id = user_b["id"].as_str().unwrap().to_string();

    // Regular user gets 403 on admin endpoints
    let (status, _, _) = app
        .json_req(Method::GET, "/api/v1/admin/users", Some(&a_cookie), None)
        .await;
    assert_eq!(status, StatusCode::FORBIDDEN);
    let (status, _, _) = app
        .json_req(Method::GET, "/api/v1/admin/audit", Some(&a_cookie), None)
        .await;
    assert_eq!(status, StatusCode::FORBIDDEN);

    // Admin promotes UserB to reviewer
    let (status, _, promoted) = app
        .json_req(
            Method::PATCH,
            &format!("/api/v1/admin/users/{user_b_id}"),
            Some(&admin_cookie),
            Some(json!({"role": "reviewer", "reason": "Trusted legal reviewer"})),
        )
        .await;
    assert_eq!(status, StatusCode::OK);
    assert_eq!(promoted["role"], "reviewer");

    // Reviewer still cannot access /admin/users (admin only -> 403)
    let (status, _, _) = app
        .json_req(Method::GET, "/api/v1/admin/users", Some(&b_cookie), None)
        .await;
    assert_eq!(status, StatusCode::FORBIDDEN);

    // UserA posts a spam comment
    let fault_id = "f_mod_test";
    let (status, _, comment) = app
        .json_req(
            Method::POST,
            &format!("/api/v1/findings/{fault_id}/comments"),
            Some(&a_cookie),
            Some(json!({"body": "Buy cheap crypto now!"})),
        )
        .await;
    assert_eq!(status, StatusCode::CREATED);
    let comment_id = comment["id"].as_str().unwrap().to_string();

    // Reviewer hides comment -> body becomes ""
    let (status, _, hidden) = app
        .json_req(
            Method::POST,
            &format!("/api/v1/comments/{comment_id}/moderate"),
            Some(&b_cookie),
            Some(json!({"action": "hide", "reason": "Off-topic spam"})),
        )
        .await;
    assert_eq!(status, StatusCode::OK);
    assert_eq!(hidden["status"], "hidden");
    assert_eq!(hidden["body"], "");
    assert_eq!(hidden["moderation_reason"], "Off-topic spam");

    // Reviewer restores comment -> body comes back
    let (status, _, restored) = app
        .json_req(
            Method::POST,
            &format!("/api/v1/comments/{comment_id}/moderate"),
            Some(&b_cookie),
            Some(json!({"action": "restore", "reason": "Mistaken hide"})),
        )
        .await;
    assert_eq!(status, StatusCode::OK);
    assert_eq!(restored["status"], "visible");
    assert_eq!(restored["body"], "Buy cheap crypto now!");

    // Reviewer locks thread -> UserA gets 423 Locked
    let (status, _, lock_res) = app
        .json_req(
            Method::POST,
            &format!("/api/v1/threads/fault/{fault_id}/lock"),
            Some(&b_cookie),
            Some(json!({"locked": true, "reason": "Resolved by amendment"})),
        )
        .await;
    assert_eq!(status, StatusCode::OK);
    assert_eq!(lock_res["locked"], true);

    let (status, _, _) = app
        .json_req(
            Method::POST,
            &format!("/api/v1/findings/{fault_id}/comments"),
            Some(&a_cookie),
            Some(json!({"body": "Should fail while locked"})),
        )
        .await;
    assert_eq!(status, StatusCode::LOCKED);

    // Admin suspends UserA -> active session immediately revoked (401 on /me, 403 on /login)
    let (status, _, suspended) = app
        .json_req(
            Method::PATCH,
            &format!("/api/v1/admin/users/{user_a_id}"),
            Some(&admin_cookie),
            Some(json!({"status": "suspended", "reason": "Repeated spam"})),
        )
        .await;
    assert_eq!(status, StatusCode::OK);
    assert_eq!(suspended["status"], "suspended");

    let (status, _, _) = app
        .json_req(Method::GET, "/api/v1/auth/me", Some(&a_cookie), None)
        .await;
    assert_eq!(status, StatusCode::UNAUTHORIZED);

    let (status, _, _) = app.login("usera@example.cz", "Password12345!").await;
    assert_eq!(status, StatusCode::FORBIDDEN);

    // Audit log visible to reviewer & admin and records all actions
    let (status, _, audit) = app
        .json_req(Method::GET, "/api/v1/admin/audit", Some(&b_cookie), None)
        .await;
    assert_eq!(status, StatusCode::OK);
    let events = audit["events"].as_array().unwrap();
    assert!(events.len() >= 5);
}

#[tokio::test]
async fn csrf_guard_and_rate_limiter_429() {
    let app = TestApp::new(3, 60);

    // Missing X-Requested-With -> 403
    let req = Request::builder()
        .method(Method::POST)
        .uri("/api/v1/auth/login")
        .header(header::CONTENT_TYPE, "application/json")
        .body(Body::from(
            json!({"email": "x@y.cz", "password": "Password12345!"}).to_string(),
        ))
        .unwrap();
    let (status, _, _) = app.send(req).await;
    assert_eq!(status, StatusCode::FORBIDDEN);

    // Mismatched Origin -> 403
    let req = Request::builder()
        .method(Method::POST)
        .uri("/api/v1/auth/login")
        .header("x-requested-with", "fetch")
        .header("origin", "https://evil.example")
        .header(header::CONTENT_TYPE, "application/json")
        .body(Body::from(
            json!({"email": "x@y.cz", "password": "Password12345!"}).to_string(),
        ))
        .unwrap();
    let (status, _, _) = app.send(req).await;
    assert_eq!(status, StatusCode::FORBIDDEN);

    // Rate limit: 3 allowed, 4th returns 429 + Retry-After
    for _ in 0..3 {
        let req = Request::builder()
            .method(Method::POST)
            .uri("/api/v1/auth/login")
            .header("x-requested-with", "fetch")
            .header("origin", "https://zurnalka.cz")
            .header("cf-connecting-ip", "203.0.113.42")
            .header(header::CONTENT_TYPE, "application/json")
            .body(Body::from(
                json!({"email": "nope@y.cz", "password": "Password12345!"}).to_string(),
            ))
            .unwrap();
        let (status, _, _) = app.send(req).await;
        assert_eq!(status, StatusCode::UNAUTHORIZED);
    }

    let req = Request::builder()
        .method(Method::POST)
        .uri("/api/v1/auth/login")
        .header("x-requested-with", "fetch")
        .header("origin", "https://zurnalka.cz")
        .header("cf-connecting-ip", "203.0.113.42")
        .header(header::CONTENT_TYPE, "application/json")
        .body(Body::from(
            json!({"email": "nope@y.cz", "password": "Password12345!"}).to_string(),
        ))
        .unwrap();
    let (status, headers, _) = app.send(req).await;
    assert_eq!(status, StatusCode::TOO_MANY_REQUESTS);
    assert!(headers.get("retry-after").is_some());
}
