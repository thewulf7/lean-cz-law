# Tasks: Interactive Finding Reviews & Community Submissions

**Input**: Design documents from `/specs/001-interactive-finding-reviews/`
**Prerequisites**: `plan.md` (required), `spec.md` (required), `research.md`, `data-model.md`, `contracts/openapi.yaml`, `quickstart.md`

**Tests**: Required by Constitution Principle V (Test-First & Verifiable Delivery). Every user story includes HTTP integration tests in `tools/zurnalka-api/tests/api_integration.rs` verified via `cargo test`.

**Organization**: Tasks are grouped by user story to enable independent implementation and testing of each increment.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies on incomplete tasks)
- **[Story]**: User story label (`[US1]`, `[US2]`, `[US3]`, `[US4]`)
- Exact file paths are included in every task description.

---

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Initialize the native Rust Axum 0.8 service crate `tools/zurnalka-api/` and project ignore rules.

- [X] T001 Create crate scaffold and dependencies (`axum 0.8`, `tokio`, `tower-http`, `rusqlite` bundled, `r2d2_sqlite`, `argon2`, `rand`, `sha2`, `uuid`, `chrono`, `serde`, `serde_json`, `reqwest`, `tracing`) in `tools/zurnalka-api/Cargo.toml`
- [X] T002 [P] Add `tools/zurnalka-api/target/` and `*.db-wal`/`*.db-shm` ignore rules in `.gitignore`
- [X] T003 [P] Create SQLite schema migration covering all 8 tables (`users`, `sessions`, `finding_comments`, `finding_verdicts`, `comment_votes`, `thread_locks`, `suggested_findings`, `moderation_events`) and indexes in `tools/zurnalka-api/migrations/001_init.sql`

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Core runtime plumbing (config, SQLite pool, auth/CSRF middleware, rate limiter, DTOs, static file server, `/healthz`) that MUST be complete before any user story begins.

- [X] T004 Implement environment configuration loader (`ZURNALKA_STATIC_DIR`, `ZURNALKA_DB_PATH`, `ZURNALKA_LISTEN_ADDR`, `ZURNALKA_PUBLIC_ORIGIN`, `ZURNALKA_SECURE_COOKIES`, `ZURNALKA_ADMIN_*`, optional `GITHUB_CLIENT_ID`/`GITHUB_CLIENT_SECRET`) in `tools/zurnalka-api/src/config.rs`
- [X] T005 [P] Implement SQLite connection pool (`r2d2_sqlite` + `rusqlite` bundled), WAL/foreign-keys pragmas, embedded `001_init.sql` runner, and idempotent admin bootstrap in `tools/zurnalka-api/src/db.rs`
- [X] T006 [P] Implement in-memory sliding-window per-IP (`CF-Connecting-IP`/`X-Forwarded-For`) and per-user rate limiter returning `429` + `Retry-After` in `tools/zurnalka-api/src/ratelimit.rs`
- [X] T007 [P] Define shared public/private DTOs (strict PII separation: public user DTOs never include `email` or `password_hash`), role/verdict/family enums, and input validators in `tools/zurnalka-api/src/models.rs`
- [X] T008 Implement Argon2id password hashing/verification, 32-byte opaque session token creation/revocation, `HttpOnly`/`Secure`/`SameSite=Lax` cookie extractor, and `Origin`/`X-Requested-With` CSRF guard in `tools/zurnalka-api/src/auth.rs`
- [X] T009 Wire `AppState`, `/healthz`, `/api/v1/*` router mounting (Axum 0.8 `{id}` syntax), security headers, compression, and `ServeDir` static fallback in `tools/zurnalka-api/src/lib.rs` and `tools/zurnalka-api/src/main.rs`

**Checkpoint**: `cd tools/zurnalka-api && cargo test` compiles cleanly and `/healthz` + static `results/` serving work end-to-end.

---

## Phase 3: User Story 1 - Account Registration, Sign-In & Profile Management (Priority: P1) MVP

**Goal**: Visitors can register, sign in/out (plus optional GitHub OAuth when configured), and manage their public display name/bio/password with zero PII leakage.

**Independent Test**: Register a new user, sign out, sign in with wrong then right password, update display name/bio, and assert public views never expose email addresses.

### Tests for User Story 1

- [X] T010 [P] [US1] Add HTTP integration tests for `/api/v1/auth/providers`, `/register`, `/login`, `/logout`, `/me` (GET/PATCH), session revocation, CSRF rejection, and rate limiting in `tools/zurnalka-api/tests/api_integration.rs`

### Implementation for User Story 1

- [X] T011 [US1] Implement `/api/v1/auth/providers`, `/register`, `/login`, `/logout`, `/me` (GET/PATCH), and optional `/github/start` + `/github/callback` handlers in `tools/zurnalka-api/src/routes/auth.rs`
- [X] T012 [P] [US1] Add top-bar auth controls, Sign-In / Register / Profile modal markup, and responsive modal/auth CSS in `web/render_site.mjs` and `web/styles.css`
- [X] T013 [US1] Implement client-side auth session state (`/api/v1/auth/me`, `/providers`, register/login/logout/profile forms, graceful read-only fallback when API is absent) in `web/app.js`

**Checkpoint**: User Story 1 is independently runnable and testable via `cargo test` and browser sign-in flow.

---

## Phase 4: User Story 2 - PR-Review-Style Comments & Verdicts on Findings (Priority: P1)

**Goal**: Any visitor can read comments and verdict tallies on every finding; signed-in users can post comments, single-level replies, edit/delete their own comments, upvote comments, and set/update PR-style verdicts (`confirm`, `false_positive`, `needs_context`, `fixed_in_amendment`) without altering automated/proved records.

**Independent Test**: Post a comment + `confirm` verdict as User A, reply and upvote as User B, update User A's verdict to `needs_context`, edit/delete User A's comment, and confirm `results/faults.sqlite` is untouched.

### Tests for User Story 2

- [X] T014 [P] [US2] Add HTTP integration tests for `/api/v1/findings/summary`, `/findings/{fault_id}/thread`, `/findings/{fault_id}/comments`, `/findings/{fault_id}/verdict`, `/comments/{comment_id}` (PATCH/DELETE), and `/comments/{comment_id}/vote` in `tools/zurnalka-api/tests/api_integration.rs`

### Implementation for User Story 2

- [X] T015 [US2] Implement findings summary, thread retrieval, comment/reply creation, author-only edit/soft-delete, single-vote toggle, and upsert verdict handlers in `tools/zurnalka-api/src/routes/reviews.rs`
- [X] T016 [P] [US2] Add PR-review thread, verdict tally pills, comment/reply cards, and upvote button styling in `web/styles.css`
- [X] T017 [US2] Integrate live verdict summary badges on explorer rows and interactive PR-review thread (verdict buttons, comment/reply composer, edit/delete, upvote, XSS-safe escaping) inside the expanded finding drawer in `web/app.js`

**Checkpoint**: User Stories 1 and 2 work together end-to-end; every finding supports PR-style peer review.

---

## Phase 5: User Story 3 - Suggesting New Statutory Findings (Priority: P2)

**Goal**: Signed-in users can submit structured Czech statutory finding proposals (`e-sbirka.cz` URL + exact Czech quote) into a `pending` triage queue, see duplicate hints for existing provisions, and reviewers can approve or reject submissions with rationale.

**Independent Test**: Submit a valid finding proposal as a regular user, verify invalid/non-`e-sbirka` URLs are rejected (`400`), verify regular users get `403` on `/decision`, and approve/reject as a reviewer so approved findings appear publicly badged as community-verified.

### Tests for User Story 3

- [X] T018 [P] [US3] Add HTTP integration tests for `GET/POST /api/v1/suggestions` (including `e-sbirka.cz` URL validation and required quote checks) and `POST /api/v1/suggestions/{id}/decision` (approve/reject + reviewer RBAC) in `tools/zurnalka-api/tests/api_integration.rs`

### Implementation for User Story 3

- [X] T019 [US3] Implement community suggestion listing, submission validation, and reviewer/admin approve/reject handlers with audit logging in `tools/zurnalka-api/src/routes/suggestions.rs`
- [X] T020 [P] [US3] Add "Navrhnout chybu" submission modal and "Návrhy komunity" triage drawer/section markup and styling in `web/render_site.mjs` and `web/styles.css`
- [X] T021 [US3] Implement suggestion submission form (with client-side duplicate check against existing `faults` for the same act/provision), public community queue view, and reviewer approve/reject controls in `web/app.js`

**Checkpoint**: User Story 3 works end-to-end alongside US1 and US2.

---

## Phase 6: User Story 4 - Role Management & Moderation Tools (Priority: P3)

**Goal**: Reviewers and admins can hide/restore spam comments, lock/unlock threads, and view the moderation audit log; admins can manage user roles (`user`/`reviewer`/`admin`) and suspend/unsuspend accounts (immediately revoking sessions).

**Independent Test**: Promote User B to `reviewer` as `admin`, hide a spam comment and lock a thread as User B, suspend User A as `admin` and confirm User A's active session is immediately rejected (`401`/`403`), and inspect `/api/v1/admin/audit`.

### Tests for User Story 4

- [X] T022 [P] [US4] Add HTTP integration tests for `/api/v1/comments/{id}/moderate`, `/api/v1/threads/{target_type}/{target_id}/lock`, `/api/v1/admin/users` (GET/PATCH role + immediate session revocation on suspend), `/api/v1/admin/audit`, and strict `403` enforcement for regular users in `tools/zurnalka-api/tests/api_integration.rs`

### Implementation for User Story 4

- [X] T023 [US4] Implement comment hide/restore, thread lock/unlock, admin user listing, role/suspension management (with immediate session revocation), and audit log endpoints in `tools/zurnalka-api/src/routes/admin.rs` and `tools/zurnalka-api/src/routes/reviews.rs`
- [X] T024 [P] [US4] Add moderation action controls (hide/restore comment, lock/unlock thread) and Admin/Moderation drawer (user role selector, suspend toggle, audit log table) in `web/app.js` and `web/styles.css`

**Checkpoint**: All 4 user stories (US1–US4) are complete and independently verified.

---

## Phase 7: Polish, Single-Container Docker & Homelab Rollout

**Purpose**: Package `zurnalka-api` + rendered `results/` into the single `zurnalka-czlaw` container, verify all gates locally, push to GitHub, and deploy live to `https://zurnalka.cz` on `homyak`.

- [X] T025 Update multi-stage `Dockerfile` (`rust:1.96` builder -> `debian:bookworm-slim` runtime with `ca-certificates` and `curl`, copying `zurnalka-api` binary + `results/` to `/srv`, exposing `:8080`, `/healthz` healthcheck) in `Dockerfile`
- [X] T026 [P] Update `docker-compose.yml` to mount persistent `zurnalka_data:/data` volume, pass `ZURNALKA_*` environment defaults, and support optional `.env` file (for admin bootstrap / GitHub OAuth secrets) in `docker-compose.yml`
- [X] T027 Re-render `results/` via `node web/render_site.mjs --results-dir results` and run all pre-merge quality gates (`cd tools/zurnalka-api && cargo fmt --all && cargo test && cargo build --release`, `cd tools/czlaw && cargo test`, `node --check web/app.js web/render_site.mjs`, `./tools/run_lake.sh && ./tools/audit.sh`)
- [X] T028 Update `README.md` with interactive review architecture, environment variables (`ZURNALKA_ADMIN_*`, optional `GITHUB_CLIENT_*`), and homelab persistent volume notes in `README.md`
- [X] T029 Commit all changes cleanly to `main`, push to `https://github.com/thewulf7/lean-cz-law`, and update GitHub issue `#5`
- [X] T030 Deploy updated `zurnalka-czlaw` container to `homyak` (`~/docker/zurnalka`, configuring operator admin credentials in untracked `.env`), verify live `https://zurnalka.cz/healthz`, `https://zurnalka.cz/api/v1/auth/providers`, and `https://zurnalka.cz/api/v1/findings/summary`, and close GitHub issue `#5`

---

## Dependencies & Execution Order

### Phase Dependencies

- **Phase 1 (Setup, T001–T003)**: No dependencies; start immediately.
- **Phase 2 (Foundational, T004–T009)**: Depends on Phase 1; BLOCKS all user stories.
- **Phase 3 (US1 Auth & Profile, T010–T013)**: Depends on Phase 2; MVP foundation for signed-in actions.
- **Phase 4 (US2 PR Reviews & Verdicts, T014–T017)**: Depends on Phase 2 (and US1 auth helpers for integration tests).
- **Phase 5 (US3 Community Suggestions, T018–T021)**: Depends on Phase 2 (can run in parallel with US2 backend routes).
- **Phase 6 (US4 Moderation & Admin, T022–T024)**: Depends on Phase 2 and US1–US3 route hooks.
- **Phase 7 (Docker, Gates & Rollout, T025–T030)**: Depends on Phases 3–6.

### Parallel Opportunities

- **Phase 1**: `T002` and `T003` can run in parallel after `T001`.
- **Phase 2**: `T005`, `T006`, `T007` can run in parallel with `T004`.
- **Per User Story**: CSS/markup tasks (`T012`, `T016`, `T020`) can run in parallel with backend route implementation (`T011`, `T015`, `T019`).
- **Phase 7**: `T025`, `T026`, `T028` can be authored in parallel before `T027` validation and `T029`/`T030` rollout.

## Implementation Strategy

- **MVP First**: Complete Phases 1–3 (US1 Auth + static serving) and Phase 4 (US2 PR-review comments & verdicts) to deliver core interactive review value.
- **Full Delivery**: Complete Phase 5 (US3 Community Suggestions), Phase 6 (US4 Moderation/Admin), and Phase 7 (single-container Docker build + live `https://zurnalka.cz` rollout on `homyak`).
