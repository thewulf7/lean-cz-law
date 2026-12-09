# Quickstart & Validation Guide: Interactive Finding Reviews (`001`)

## Prerequisites
- Rust stable (`rustc 1.96+`, `cargo`)
- Node.js 22+ (for `node --check` and `web/render_site.mjs`)
- Docker (for homelab container build & `homyak` rollout)

## 1. Automated Tests (Local)
```bash
cd /Users/I779886/Developer/lean-cz-law/tools/zurnalka-api
cargo test
```
Expected: all unit and HTTP integration tests pass (registration, login/logout, session revocation, PII exclusion, PR comments + threaded replies + verdicts + upvotes, suggestion submission & reviewer approval/rejection, RBAC denial for regular users, admin role change + suspension, CSRF & rate-limit enforcement).

## 2. Run Locally Against Real `results/`
```bash
cd /Users/I779886/Developer/lean-cz-law
node web/render_site.mjs --results-dir results
ZURNALKA_STATIC_DIR=./results \
ZURNALKA_DB_PATH=/Users/I779886/.hermes/cache/scratch/zurnalka-dev.db \
ZURNALKA_SECURE_COOKIES=false \
ZURNALKA_PUBLIC_ORIGIN=http://127.0.0.1:8088 \
ZURNALKA_ADMIN_EMAIL=admin@zurnalka.cz \
ZURNALKA_ADMIN_PASSWORD=ChangeMeStrongPass123! \
ZURNALKA_LISTEN_ADDR=127.0.0.1:8088 \
./tools/zurnalka-api/target/release/zurnalka-api
```
Validate end-to-end flows against `http://127.0.0.1:8088`:
1. `GET /healthz` returns `200 ok`.
2. `GET /` serves rendered `results/index.html` and `GET /api/v1/findings/summary` returns `200 {}`.
3. Register user A via `POST /api/v1/auth/register` -> `201`, verify `Set-Cookie: zurnalka_session=...; HttpOnly; SameSite=Lax`.
4. Post comment + `confirm` verdict on `f_aecd659e40ec` -> `201`; `GET /api/v1/findings/f_aecd659e40ec/thread` shows author `display_name` and zero email fields.
5. Submit a new finding via `POST /api/v1/suggestions` -> `201` (`status=pending`); verify regular user gets `403` on `/decision`, while seeded `admin` approves it -> `200` (`status=approved`).
6. Confirm `results/faults.sqlite` SHA-256 hash is completely unchanged after all interactive operations.

## 3. Homelab Rollout (`homyak` -> `https://zurnalka.cz`)
On `homyak`:
```bash
cd ~/docker/zurnalka
git pull --ff-only
docker compose up -d --build
```
Verify live:
- `curl -s https://zurnalka.cz/healthz` -> `ok`
- `curl -s https://zurnalka.cz/api/v1/auth/providers` -> `{"local":true,"github":...}`
- `curl -s https://zurnalka.cz/api/v1/findings/summary` -> `200` JSON
- Persistent volume `zurnalka_data` retains `/data/zurnalka.db` across `docker compose restart`.
