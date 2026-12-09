<!--
Sync Impact Report:
- Version change: none (initial ratification) -> 1.0.0
- Modified principles: initial creation (I through V)
- Added sections: Core Principles (I-V), Technical & Operational Constraints, Development Workflow & Quality Gates, Governance
- Removed sections: none
- Templates checked:
  - .specify/templates/plan-template.md (OK - Constitution Check gate aligns with v1.0.0)
  - .specify/templates/spec-template.md (OK - User Scenarios, Requirements, Success Criteria align)
  - .specify/templates/tasks-template.md (OK - Phased independent story tasks align)
  - .specify/feature.json (updated - cleared donor feature_directory)
- Follow-up TODOs: none
-->

# lean-cz-law (Žurnálka) Constitution

## Core Principles

### I. Kernel-Verified Provenance (NON-NEGOTIABLE)
Every fault classified as `proved` MUST compile and verify directly inside the Lean 4 kernel (`CzLaw/Kernel/*`) using `by decide +kernel` with zero `sorry`, zero `native_decide`, zero custom `axiom`s, and zero `@[extern]` or `implemented_by` escapes, enforced by `./tools/audit.sh`. Every fault record (whether proved, mechanical, reading, or community-submitted) MUST quote exact Czech statutory text (`words`) and reference a stable ELI / `staleUrl` anchor on `e-sbirka.cz` rather than volatile numeric e-Sbírka fragment IDs.

**Rationale**: Credibility of a legal debugger depends on auditable, zero-trust proof boundaries and verbatim citations that any lawyer or citizen can verify against the official *Sbírka zákonů*.

### II. Native-First, Single-Container Simplicity
All pipeline tools and backend web services MUST be implemented in native compiled Rust (stable Rust, Axum 0.8 for HTTP APIs, SQLite in WAL mode for persistence). Browser UI MUST remain zero-framework HTML5, CSS, and vanilla JavaScript. The `zurnalka.cz` production runtime MUST ship as a single self-contained Docker container deployed on `homyak` behind the existing Caddy reverse proxy and Cloudflare Tunnel, with zero additional database servers or sidecars.

**Rationale**: Minimizes operational surface area on a single-host homelab, keeps cold starts and memory footprints tiny, and avoids JavaScript/Python dependency drift.

### III. Evidence-Separated Review Semantics
Human peer review (PR-style comments, threaded replies, status verdicts such as `confirm`, `false_positive`, `needs_context`, and `fixed_in_amendment`, and community-suggested findings) MUST be stored and presented separately from machine-generated statutory proof artifacts (`results/faults.sqlite` and `CzLaw/`). Community reviews MUST NEVER silently overwrite, delete, or fabricate Lean-proved records; community-submitted findings MUST enter an explicit triage queue before publication alongside automated findings.

**Rationale**: Preserves strict epistemic separation between formal kernel proofs, mechanical heuristics, and human legal interpretation.

### IV. Privacy, Security & Least-Privilege Auth (NON-NEGOTIABLE)
User accounts MUST hash passwords with Argon2id (never plaintext, MD5, or SHA). Authenticated sessions MUST use opaque cryptographically random tokens stored in `HttpOnly`, `Secure`, `SameSite=Lax` cookies (with server-side revocation). Every state-changing endpoint MUST enforce authentication, explicit role-based authorization (`user`, `reviewer`, `admin`), input validation, CSRF protection, and per-IP/per-user rate limiting. User PII (emails, password hashes, session tokens, IP addresses) MUST NEVER leak into public API responses, static exports, logs, or Git history.

**Rationale**: Hosting public user accounts on a personal homelab requires defensive-by-default security and strict data minimization.

### V. Test-First & Verifiable Delivery
Every new API endpoint, authentication/authorization path, database migration, fault detector, and Lean kernel rule MUST have automated tests (`cargo test`, `./tools/run_lake.sh && ./tools/audit.sh`, `node --check`) passing before merge or deployment. Production rollouts to `homyak` MUST be verified live against `https://zurnalka.cz` (`/healthz` and core flows) before marking work done.

**Rationale**: Prevents silent regressions across the Rust CLI, Axum API, Lean proofs, and live Cloudflare-proxied site.

## Technical & Operational Constraints

- **Formal Layer**: Lean 4.35.0 (`leanprover/lean4:v4.35.0`), core library only (zero Mathlib or external Lean dependencies).
- **Native Tooling & API**: Rust (edition 2021/2024, stable toolchain), Axum 0.8, SQLite (`rusqlite` bundled or `sqlx` SQLite in WAL mode with foreign keys enabled and persistent Docker volume mount for user/review data).
- **Auth Providers**: Local email + Argon2id password authentication MUST work standalone with zero external dependencies; GitHub OAuth MAY be enabled optionally via environment variables (`GITHUB_CLIENT_ID`, `GITHUB_CLIENT_SECRET`).
- **Hosting & Ingress**: Single Docker container `zurnalka-czlaw` on `homyak`'s `web` Docker network, reverse-proxied by Caddy (`zurnalka.cz`, `www.zurnalka.cz`) behind Cloudflare Tunnel `78e3bfa6-9a39-4445-adb8-65972506ce0e`.
- **Secrets Hygiene**: Secrets (session signing keys, OAuth secrets, admin bootstrap credentials) MUST live exclusively in untracked environment files on `homyak`, never in Git.

## Development Workflow & Quality Gates

- **Specification-First Planning**: Non-trivial features MUST progress through Spec-Kit (`/speckit-constitution` -> `/speckit-specify` -> `/speckit-plan` -> `/speckit-tasks` -> `/speckit-implement`) before production rollout.
- **GitHub Tracking**: Work MUST be tracked in `thewulf7/lean-cz-law` via GitHub Issues linked to commits and PRs.
- **Mandatory Pre-Merge Gates**:
  1. `cd tools/czlaw && cargo test` (and `cargo test` for any new Rust crate such as `tools/zurnalka-api`) exits `0` with zero warnings.
  2. `./tools/run_lake.sh && ./tools/audit.sh` exits `0` when Lean files change.
  3. `node --check web/app.js && node --check web/render_site.mjs` exits `0` when web assets change.
- **Deployment Gate**: Homelab deployment updates `~/docker/zurnalka` on `homyak` via `git pull && docker compose up -d --build` while preserving the persistent SQLite volume, followed by live verification on `https://zurnalka.cz`.

## Governance

- This constitution supersedes ad-hoc conventions across all `lean-cz-law` and `zurnalka.cz` components.
- Amendments MUST update this file with a semantic version bump, a fresh `Last Amended` ISO date (`YYYY-MM-DD`), and an updated Sync Impact Report comment at the top:
  - **MAJOR**: Breaking principle removal or incompatible governance redefinition.
  - **MINOR**: New principle, new mandatory gate, or materially expanded scope.
  - **PATCH**: Clarifications, wording fixes, or non-semantic refinements.
- Every `/speckit-plan` MUST include a Constitution Check verifying compliance with Principles I through V; any intentional exception MUST be justified in the plan's Complexity Tracking table.

**Version**: 1.0.0 | **Ratified**: 2026-12-09 | **Last Amended**: 2026-12-09
