# lean-cz-law

Formal verification and statutory debugging of Czech laws in force (*Sbírka zákonů* / **e-Sbírka**), modeled after [`lexifina/lean-us-law`](https://github.com/lexifina/lean-us-law) and published for **[zurnalka.cz](https://zurnalka.cz)** (*Žurnálka — Ladění českých zákonů*).

Every Czech statute ingested from official Ministry of the Interior (**e-Sbírka** open-data & fragment cache) is compiled into sharded **Lean 4.35.0** modules (`CzLaw.Acts.*`, `CzLaw.Faults.*`) and mechanically checked directly inside Lean's kernel via `by decide +kernel` — with **zero `sorry`, zero `native_decide`, zero custom `axiom`s, and zero external Lean dependencies**.

---

## Verified Starter Corpus Results

- **Official e-Sbírka manifest:** `46,136` total acts, `8,954` in-force `PRAVPRED` regulations (`3,280` core laws), `16,376` repealed acts.
- **Starter corpus:** `18` core Czech statutes (`1/1993` Ústava ČR, `2/1993` Listina, `110/1998`, `89/2012` OZ, `90/2012` ZOK, `40/2009` TZ, `262/2006` ZP, `99/1963` OSŘ, `141/1961` TŘ, `500/2004` SŘ, `182/2006` InsZ, `280/2009` DŘ, `586/1992` ZDP, `106/1999`, `110/2019`, `128/2000`, `129/2000`, `283/2021` SZ).
- **Lean 4.35.0 verification:** `143/143` Lake build jobs passing across `140` Lean files (+ `CzLaw.lean`), `AUDIT PASS` (`#print axioms` confirms only standard Lean axioms `[propext, Classical.choice, Quot.sound]`, or none).
- **Detected faults:** **`1,980` total** across all 5 families (**`1,099` kernel-proved**, **`819` mechanical**, **`62` reading**):

| Family | Basis | Count |
| --- | --- | ---: |
| `reference` | `proved` | 258 |
| `reference` | `mechanical` | 461 |
| `numbering` | `proved` | 290 |
| `wording` | `proved` | 551 |
| `wording` | `mechanical` | 334 |
| `logic` | `reading` | 62 |
| `outdated` | `mechanical` | 24 |
| **Total** | | **1,980** |

### Sample Verified Czech Findings

| Family | Kind | Basis | Provision | Excerpt | Lean Declaration |
| --- | --- | --- | --- | --- | --- |
| `reference` | `danglingRef` | `proved` | [§ 23a odst. 5 písm. c) zákona č. 586/1992 Sb.](https://www.e-sbirka.cz/sb/1992/586#par_23a-odst_5-pism_c) | `5` | `CzLaw.Faults.DanglingRef.F0.f_aecd659e40ec` |
| `numbering` | `duplicateDesignation` | `proved` | [§ 102a odst. 1 zákona č. 141/1961 Sb.](https://www.e-sbirka.cz/sb/1961/141#par_102a-odst_1) | `1` | `CzLaw.Faults.DuplicateDesignation.F0.f_f3786efed5dd` |
| `wording` | `punctuation` | `proved` | [§ 109 odst. 3 písm. a) zákona č. 262/2006 Sb.](https://www.e-sbirka.cz/sb/2006/262#par_109-odst_3-pism_a) | `a) stát 6 ) ,` | `CzLaw.Faults.Punctuation.F6.f_aa5f347337d8` |
| `logic` | `conflictingDefinition` | `reading` | [§ 12 odst. 2 písm. c) zákona č. 129/2000 Sb.](https://www.e-sbirka.cz/sb/2000/129#par_12-odst_2-pism_c) | `(dále jen „komise“)` | `CzLaw.Faults.ConflictingDefinition.F0.f_ab47830e7cbf` |
| `outdated` | `staleName` | `mechanical` | [§ 41 bod 20 zákona č. 586/1992 Sb.](https://www.e-sbirka.cz/sb/1992/586#par_41-bod_20) | `Kčs` | `CzLaw.Faults.StaleName.F0.f_3c2206101cfc` |

---

## Architecture

- **`CzLaw/Kernel/`** — Core Lean 4.35.0 kernel (`Basic`, `Index`, `Words`, `Chars`, `Fault`, `Norm`, `SelfTest`) with O(1) indexed subdivision lookups (`Loc.valid_has`, `Loc.inForce_live`), chained per-act section indices (`Index.lacks`), and Czech quotation-aware parenthesis balance checks (`unbalancedParens`).
- **`tools/czlaw/`** — Native Rust CLI (`fetch`, `check`, `gen-lean`, `export`) ingesting e-Sbírka open-data (`002PravniAkt.json.gz`, `006PravniAktMetadata.json.gz`) and `AKTUALNI` fragment trees, running 5-family Czech fault detectors, emitting sharded Lean 4 modules, and exporting 21-column datasets (`results/faults.{csv,jsonl,json,sqlite}`, `results/by-family/*`, `results/summary.{csv,json}`, `results/SCHEMA.md`).
- **`web/`** — Zero-dependency static editorial site generator (`web/render_site.mjs`, `web/app.js`, `web/styles.css`) rendering `results/index.html` and `results/html/{reference,numbering,wording,logic,outdated}.html`, with progressive-enhancement PR-review comments, verdicts, community finding submissions, and moderation UI (graceful read-only fallback on static hosts).
- **`tools/zurnalka-api/`** — Native Rust/Axum 0.8 + bundled SQLite WAL web server serving both `results/` and `/api/v1/*` in a single container (Argon2id + `HttpOnly` revocable cookie sessions, optional GitHub OAuth, RBAC `user`/`reviewer`/`admin`, CSRF & rate limiting, strict PII separation, separate `/data/zurnalka.db` preserving immutable automated proofs).

---

## Reproduction

Prerequisites: **Rust** (stable), **Lean 4.35.0** via `elan` (`~/.elan/bin`), **Node.js 22+**, and `sqlite3`.

```bash
# 1. Build the native Rust CLI
cd tools/czlaw && cargo test && cargo build --release && cd ../..

# 2. Fetch real Czech statutes from e-Sbírka (starter = 18 core statutes)
./tools/czlaw/target/release/czlaw fetch --corpus starter

# 3. Detect faults across all 5 families -> data/faults.jsonl
./tools/czlaw/target/release/czlaw check

# 4. Generate sharded Lean 4.35.0 modules under CzLaw/{Acts,Faults,Structure.lean,Faults.lean}
./tools/czlaw/target/release/czlaw gen-lean

# 5. Build and kernel-verify every Lean proof, then run the strict axiom audit
export PATH="$HOME/.elan/bin:$PATH"
./tools/run_lake.sh && ./tools/audit.sh

# 6. Export CSV / JSONL / JSON / SQLite datasets and render the static site
./tools/czlaw/target/release/czlaw export
node web/render_site.mjs --results-dir results
```

To scale beyond the starter corpus, pass `--corpus laws` (3,280 core laws) or `--corpus full` (8,954 in-force regulations) to `czlaw fetch`.

---

## Deploying `zurnalka.cz` (Homelab & GitHub Pages)

The rendered `results/` directory is 100% self-contained (`index.html`, `html/*.html`, `assets/`, and all downloadable datasets).

### Homelab (Single-Container Rust/Axum + SQLite + Cloudflare Tunnel)

```bash
docker compose up -d --build
```

- Serves both `results/` and `/api/v1/*` on `http://localhost:8088` (container `:8080`, `zstd`/`gzip`, `/healthz` healthcheck) with a persistent Docker volume `zurnalka_data:/data` for `/data/zurnalka.db`.
- Optional untracked `.env` on the host configures operator admin bootstrap (`ZURNALKA_ADMIN_EMAIL`, `ZURNALKA_ADMIN_PASSWORD`, `ZURNALKA_ADMIN_NAME`) and optional GitHub OAuth (`GITHUB_CLIENT_ID`, `GITHUB_CLIENT_SECRET`).
- Point Cloudflare Tunnel ingress for `zurnalka.cz` to `https://caddy:443` (with Caddy proxying to `zurnalka-czlaw:8080`).

### GitHub Pages

`.github/workflows/pages.yml` automatically renders and publishes `results/` to GitHub Pages on pushes to `main`.
