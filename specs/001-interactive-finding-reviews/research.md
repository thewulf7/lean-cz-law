# Phase 0 Research: Interactive Finding Reviews & Community Submissions

**Feature**: `001-interactive-finding-reviews`
**Date**: 2026-12-09

## Decision 1: Single-Binary Rust/Axum 0.8 Server for Both Static Site and `/api/*`

- **Decision**: Build `tools/zurnalka-api` using **Axum 0.8**, **Tokio**, and **tower-http** (`ServeDir`, `CompressionLayer`, `SetResponseHeaderLayer`) serving both the generated static `results/` directory (`/`, `/html/*`, `/assets/*`, downloadable datasets) and `/api/v1/*` + `/healthz` from port `8080` inside the existing `zurnalka-czlaw` container.
- **Rationale**: Satisfies Constitution Principle II (native-first, single-container simplicity on `homyak`). Eliminates CORS complexity because frontend and API share the exact same origin (`https://zurnalka.cz`). Keeps `homyak`'s outer Caddy (`reverse_proxy zurnalka-czlaw:8080`) and Cloudflare Tunnel untouched.
- **Alternatives considered**:
  - *Caddy + separate API container*: Adds container orchestration overhead and violates single-container simplicity.
  - *Node.js / Express backend*: Violates Constitution Principle II (native Rust preference).
- **Key Axum 0.8 notes**: Route parameters MUST use `{id}` syntax (never `:id`). Layer ordering places outer security/compression layers after inner routes.

## Decision 2: Bundled SQLite (`rusqlite`) with WAL Mode & Separate `zurnalka.db`

- **Decision**: Persist all interactive state in a dedicated SQLite database (`/data/zurnalka.db`, mounted via Docker named volume `zurnalka_data:/data`) accessed via `rusqlite` (`features = ["bundled"]`) + `r2d2_sqlite` connection pool wrapped in `tokio::task::spawn_blocking`. Read-only automated findings remain in `results/faults.sqlite` / `results/faults.json`.
- **Rationale**: Satisfies Constitution Principle III (strict separation of Lean-proved/automated artifacts from community review state). Bundled `rusqlite` avoids `sqlx` offline `.sqlx/` macro cache friction in multi-stage Docker builds, requires no system `libsqlite3-dev`, and embeds SQLite 3.x with `PRAGMA journal_mode = WAL; PRAGMA foreign_keys = ON; PRAGMA busy_timeout = 5000;`.
- **Alternatives considered**:
  - *PostgreSQL*: Unnecessary second container for homelab traffic.
  - *`sqlx` with compile-time macros*: Requires maintaining `.sqlx/` prepared query metadata on every query edit.

## Decision 3: Authentication, Session Security & Optional GitHub OAuth

- **Decision**:
  - **Password hashing**: `argon2` crate (Argon2id with per-user random 128-bit salt, OWASP baseline params).
  - **Sessions**: 32-byte cryptographically random opaque token (`rand::rngs::OsRng`), stored as SHA-256 hash in `sessions` table, sent in cookie `zurnalka_session` with `HttpOnly; Path=/; SameSite=Lax` (plus `Secure` when `ZURNALKA_SECURE_COOKIES=true`, default `true` in production). Instant revocation on logout, password change, or account suspension.
  - **CSRF protection**: Verify `Origin` / `Referer` header matches configured `ZURNALKA_PUBLIC_ORIGIN` (e.g., `https://zurnalka.cz`) on all state-changing (`POST`/`PATCH`/`DELETE`) requests, plus `X-Requested-With: fetch` custom header check for defense in depth.
  - **Admin bootstrap**: Environment variables `ZURNALKA_ADMIN_EMAIL` + `ZURNALKA_ADMIN_PASSWORD` (and optional `ZURNALKA_ADMIN_NAME`) idempotently seed or promote the initial `admin` account on startup if configured; never exposed as a public endpoint.
  - **Optional GitHub OAuth**: Activated only when `GITHUB_CLIENT_ID` and `GITHUB_CLIENT_SECRET` are set; uses standard OAuth2 authorization code flow with signed short-lived `state` cookie (`/api/v1/auth/github/start` -> `/api/v1/auth/github/callback`). Frontend queries `/api/v1/auth/providers` to show or hide the "Sign in with GitHub" button dynamically.
- **Rationale**: Satisfies Constitution Principle IV (Argon2id, `HttpOnly` revocable sessions, least-privilege RBAC, zero PII leakage). Works standalone on day one without external OAuth setup while supporting GitHub login seamlessly when configured.
- **Alternatives considered**:
  - *Stateless JWT cookies*: Harder to revoke immediately on logout or account suspension.
  - *GitHub-only auth*: Excludes non-developer Czech lawyers and citizens.

## Decision 4: Per-IP & Per-User Rate Limiting

- **Decision**: Lightweight in-memory sliding-window token bucket keyed by client IP (`CF-Connecting-IP` -> `X-Forwarded-For` -> peer addr) and user ID, with distinct limits for auth endpoints (`10 req/min` per IP), write endpoints (`30 req/min` per user), and read endpoints (`300 req/min` per IP), returning `429 Too Many Requests` with `Retry-After`.
- **Rationale**: Zero external Redis dependency, handles Cloudflare Tunnel real client IP (`CF-Connecting-IP`) cleanly, protects Argon2id login/register from CPU exhaustion and spam floods.

## Decision 5: Progressive Enhancement in Zero-Framework Frontend (`web/`)

- **Decision**: Enhance `web/app.js`, `web/styles.css`, and `web/render_site.mjs` with modular vanilla JS components:
  - Top bar auth controls (Sign in / Register / Profile / Moderation badge / "Navrhnout chybu" button).
  - Inside each finding's expanded detail drawer: live PR-review section showing aggregated verdict pills (`Potvrdit`, `Falešný poplach`, `Vyžaduje kontext`, `Opraveno novelou`), threaded comments with reply/edit/delete/upvote/hide, and lock banner.
  - Dedicated modal/drawer views for "Navrhnout chybu" (Suggest Finding with duplicate-check hint against existing `faults` for that act/provision), "Návrhy komunity" (Community Queue + Reviewer approve/reject), and "Moderace" (Admin user role/suspension table + recent audit log).
  - **Graceful static fallback**: On GitHub Pages (where `/api/v1/*` is absent), the frontend detects API unavailability on `/api/v1/auth/me` (404/network error) and silently stays in clean read-only mode with zero console errors.
- **Rationale**: Preserves Constitution Principle II (zero JS frameworks) and keeps GitHub Pages static preview working alongside the full interactive `zurnalka.cz` homelab runtime.
