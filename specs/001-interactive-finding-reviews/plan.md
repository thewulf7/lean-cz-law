# Implementation Plan: Interactive Finding Reviews & Community Submissions

**Branch**: `001-interactive-finding-reviews` | **Date**: 2026-12-09 | **Spec**: [specs/001-interactive-finding-reviews/spec.md](spec.md)

**Input**: Feature specification from `/specs/001-interactive-finding-reviews/spec.md`

## Summary

Add full PR-review-style interactivity, user management, community finding submissions, and moderation to `zurnalka.cz` by introducing a single native Rust **Axum 0.8 + bundled SQLite** service (`tools/zurnalka-api`) that serves both the static `results/` site and `/api/v1/*` inside the existing `zurnalka-czlaw` Docker container on `homyak`, paired with progressive-enhancement vanilla JS UI components in `web/`.

## Technical Context

**Language/Version**: Rust 1.96+ (edition 2021) for backend service; zero-framework ES2022 vanilla JS + CSS3 for browser UI
**Primary Dependencies**: `axum = "0.8"`, `tokio = "1"`, `tower-http = "0.6"` (`fs`, `compression-gzip`, `compression-zstd`, `set-header`, `trace`), `rusqlite` (`bundled`), `r2d2` + `r2d2_sqlite`, `argon2 = "0.5"`, `rand`, `sha2`, `uuid`, `chrono`, `serde`/`serde_json`, `reqwest` (rustls, optional GitHub OAuth), `tracing`/`tracing-subscriber`
**Storage**: Dedicated SQLite 3 database (`/data/zurnalka.db`, WAL mode, `PRAGMA foreign_keys = ON`) mounted on Docker named volume `zurnalka_data`; read-only automated findings remain untouched in `results/faults.sqlite` and `results/faults.json`
**Testing**: `cargo test` (unit + Axum `tower::ServiceExt::oneshot` HTTP integration tests covering all 4 user stories, auth, CSRF, rate limiting, and RBAC) + `node --check web/app.js web/render_site.mjs` + live `curl` verification against `https://zurnalka.cz`
**Target Platform**: Linux x86_64 Docker container on `homyak` behind Caddy + Cloudflare Tunnel (`zurnalka.cz`); graceful static read-only fallback on GitHub Pages
**Project Type**: Native Rust web service + zero-framework static frontend
**Performance Goals**: <50ms p95 API reads/writes on homelab SQLite; instant client-side explorer filtering preserved
**Constraints**: Single Docker container (`zurnalka-czlaw`), zero external DB containers, zero JS build toolchains, zero PII in public responses, Argon2id + `HttpOnly` revocable cookie sessions
**Scale/Scope**: Homelab community portal (100s to 10,000s users, 1,980+ automated findings expanding to full 3,280 to 8,954 Czech law corpus)

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

| Principle | Status | Verification |
| --- | --- | --- |
| I. Kernel-Verified Provenance | PASS | Automated `CzLaw/` proofs and `results/faults.sqlite` are strictly read-only; community submissions require exact Czech quote + `e-sbirka.cz` URL and are visibly badged separately from `proved` findings. |
| II. Native-First, Single-Container Simplicity | PASS | Single Rust/Axum 0.8 + bundled SQLite binary serves both `results/` and `/api/v1/*` on `:8080` in one container (`zurnalka-czlaw`); vanilla HTML/CSS/JS frontend with zero framework bloat. |
| III. Evidence-Separated Review Semantics | PASS | Separate `/data/zurnalka.db` stores all user/comment/verdict/submission/moderation tables; automated `results/` can be regenerated at any time without losing discussion history. |
| IV. Privacy, Security & Least-Privilege Auth | PASS | Argon2id password hashing, SHA-256-hashed opaque `HttpOnly`/`Secure`/`SameSite=Lax` session cookies, Origin + custom-header CSRF check, IP/user rate limiting, strict RBAC (`user`/`reviewer`/`admin`), public DTOs never include `email` or `password_hash`. |
| V. Test-First & Verifiable Delivery | PASS | Full `cargo test` contract/integration suite, `node --check` + `render_site.mjs` check, and live `https://zurnalka.cz` verification before completion. |

*Post-Design Re-Check*: All Phase 1 artifacts (`data-model.md`, `contracts/openapi.yaml`, `quickstart.md`) satisfy Principles I through V with zero violations.

## Project Structure

### Documentation (this feature)

```text
specs/001-interactive-finding-reviews/
├── plan.md              # This file
├── research.md          # Phase 0 architecture & security decisions
├── data-model.md        # Phase 1 SQLite schema & state transitions
├── quickstart.md        # Phase 1 runnable validation scenarios
├── contracts/
│   └── openapi.yaml     # Phase 1 REST API contract
└── checklists/
    └── requirements.md  # Spec quality validation checklist
```

### Source Code (repository root)

```text
tools/zurnalka-api/
├── Cargo.toml
├── src/
│   ├── main.rs            # CLI/env config, startup admin bootstrap, Axum server (:8080)
│   ├── lib.rs             # Router builder (testable via tower::ServiceExt::oneshot)
│   ├── config.rs          # Env config (static dir, DB path, origin, cookies, GitHub OAuth)
│   ├── db.rs              # SQLite pool, WAL pragmas, embedded SQL migrations
│   ├── auth.rs            # Argon2id, opaque sessions, cookie extractor, CSRF, GitHub OAuth
│   ├── ratelimit.rs       # In-memory sliding-window IP/user rate limiter
│   ├── models.rs          # Public/private DTOs (strict PII separation) & validation
│   └── routes/
│       ├── mod.rs
│       ├── auth.rs        # /api/v1/auth/*
│       ├── reviews.rs     # /api/v1/findings/*, /api/v1/comments/*, /api/v1/threads/*
│       ├── suggestions.rs # /api/v1/suggestions/*
│       └── admin.rs       # /api/v1/admin/*
├── migrations/
│   └── 001_init.sql       # 8 tables + indexes + CHECK constraints
└── tests/
    └── api_integration.rs # End-to-end HTTP integration tests for US1-US4 + security

web/
├── styles.css             # Auth bar, PR-review thread, verdict pills, modals, admin panel styles
├── app.js                 # Interactive review/auth/suggestion/moderation client (graceful static fallback)
└── render_site.mjs        # Embeds auth bar & interactive containers in index.html + family pages

Dockerfile                 # Multi-stage rust:1.96 -> debian:bookworm-slim serving results/ + /api/v1/*
docker-compose.yml         # Single zurnalka-czlaw container + persistent zurnalka_data:/data volume + optional .env
```

**Structure Decision**: Place the Rust web service in `tools/zurnalka-api/` alongside `tools/czlaw/`, keeping `CzLaw/` (Lean 4) untouched, reusing `web/` for zero-framework UI enhancement, and upgrading the root `Dockerfile` + `docker-compose.yml` to run the single compiled binary on `:8080` with a persistent `/data` volume.

## Complexity Tracking

No Constitution Check violations. Zero extra containers, zero external databases, zero frontend build tools.
