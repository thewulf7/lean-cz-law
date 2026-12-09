# Implementation Plan: Constitutional, EU Law & International Treaty Conflict Analysis

**Branch**: `002-hierarchy-conflict-analysis` | **Date**: 2026-12-09 | **Spec**: [spec.md](spec.md)

## Summary

Extend `tools/czlaw` (native Rust), `CzLaw/Kernel` (Lean 4.35.0), and `web/` (`zurnalka.cz`) to detect and present norm-hierarchy conflicts across three superior legal layers: **Czech Constitutional Order** (`1/1993 Sb.` Ústava, `2/1993 Sb.` Listina, and e-Sbírka `maNalezyUS`/`maDerogace` Constitutional Court rulings), **EU Law** (`PREDPEU` links + repealed/superseded EU directive/regulation catalog + GDPR/Charter/TFEU tension checks), and **International Treaties** (`MEZINAKT` / `Sb. m. s.` catalog + Art. 10 ECHR/ICCPR/CRC tension checks). Also fix `results/summary.json` -> `render_site.mjs` KPI field alignment so `Modelovaná ustanovení` and `Lean-ověřené odkazy` render their true corpus counts.

## Constitution Check

- **I. Kernel-Verified Provenance**: PASS — all generated Lean modules compile under `by decide +kernel` with zero `sorry`/`native_decide`/`axiom`; `heldUnconstitutional` uses `Evidence.held` (recorded, never falsely marked `proved`); normative readings use `Evidence.reading` with `basis = "reading"`.
- **II. Native-First, Single-Container Simplicity**: PASS — all new detectors live in native Rust (`tools/czlaw/src/hierarchy.rs`); zero extra containers or JS frameworks.
- **III. Evidence-Separated Review Semantics**: PASS — automated/reading findings stay in `results/` while PR-review comments/verdicts stay in `/data/zurnalka.db`.
- **IV. Privacy & Security**: PASS — no user PII touched.
- **V. Test-First & Verifiable Delivery**: PASS — unit tests in `tools/czlaw/tests/unit_tests.rs`, `lake build && audit.sh`, `node --check`, and live `https://zurnalka.cz` verification.

## Architecture & Changes

1. **`tools/czlaw/src/parse.rs` & `model.rs` & `fetch.rs`**:
   - Capture `maNalezyUS`, `maDerogace`, `maKonsolidacniKonflikty` booleans on every `Section` / `Subdivision` from cached e-Sbírka JSON (`build/raw/acts/*.json`, zero re-download needed if cached!).
   - Capture `PREDPEU` links (EU law references) and `MEZINAKT` / `sm` treaty metadata (`treaties_in_force`, `repealed_treaties`) from `002PravniAkt.json.gz` + `006PravniAktMetadata.json.gz`.
   - Record `corpus_stats` (`acts_analyzed`, `total_in_force_regulations`, `provisions_modeled`, `refs_checked`, `lean_proved_refs`, `treaties_in_force`) in `results/summary.json`.
2. **`tools/czlaw/src/hierarchy.rs`** (new focused module wired into `check.rs`):
   - **Constitutional Court (`heldUnconstitutional`, `basis = mechanical`, `where = "constitutional_court"`)**: Flags live provisions with `maNalezyUS == true` and `maDerogace == true` (or explicit `nálezem Ústavního soudu` / `zrušeno nálezem ÚS` in live text) with exact Czech quote and `e-sbirka.cz` link.
   - **Superseded EU Law (`staleName` / `refToInactive`, `basis = mechanical`, `where = "eu_law"`)**: Checks Czech statutory text & `PREDPEU` links against a curated table of major repealed/superseded EU directives & regulations (e.g. `95/46/ES` -> GDPR `2016/679`, `2004/18/ES` -> `2014/24/EU`, `2004/17/ES` -> `2014/25/EU`, `2002/21/ES` / `2002/22/ES` -> `2018/1972` EECC, `77/388/EHS` -> `2006/112/ES`, `2006/48/ES` / `2006/49/ES` -> CRR `575/2013` / CRD IV `2013/36/EU`, `98/34/ES` -> `2015/1535`, `1999/93/ES` -> eIDAS `910/2014`, `2000/35/ES` -> `2011/7/EU`, `93/13/EHS` / `1999/44/ES` -> `2019/771`, `95/46/EC`), citing the exact superseding EU instrument and EUR-Lex CELEX URL!
   - **Repealed International Treaties (`refToInactive`, `basis = mechanical`, `where = "international_treaty"`)**: Flags citations to repealed `Sb. m. s.` / `MEZINAKT` treaties in `manifest.json`.
   - **Normative Hierarchy Tension Analyzer (`contradiction` / `gap` / `impossibleRule`, `basis = reading`, `where = "constitution" | "eu_law" | "international_treaty"`)**: Structured high-precision rule checks for genuine constitutional, EU-law, and Art. 10 treaty tensions across the Czech corpus (e.g., blanket restrictions without proportionality / judicial review against Listina Art. 4(4) & Art. 36 / ECHR Art. 6 & Art. 8; retrospective criminal/sanction wording against Listina Art. 40(6) & ECHR Art. 7; blanket data retention / automated processing clauses without GDPR Art. 22 / Charter Art. 8 safeguards; discrimination/citizenship restrictions against Listina Art. 3(1) & TFEU Art. 18), each quoting the exact Czech statutory text AND the exact superior Constitutional/EU/Treaty article in `target_citation`, `target_id`, and `explanation`, with a transparent `screen_note` noting it requires legal-doctrinal review.
3. **`tools/czlaw/src/export.rs` & `web/render_site.mjs` & `web/app.js` & `web/styles.css`**:
   - Export `corpus` stats in `results/summary.json` matching what `render_site.mjs` reads (`provisions_modeled`, `refs_proved`, `acts_analyzed`, `treaties_in_force`, plus `hierarchy` counts by layer: `constitution`, `constitutional_court`, `eu_law`, `international_treaty`).
   - Add a dedicated **Kolize s Ústavou, právem EU a mezinárodními smlouvami** editorial highlight band and a `Vrstva práva` (Norm Layer) filter dropdown in `web/app.js` + `web/render_site.mjs` + `web/styles.css` so users can filter specifically for Constitutional, Constitutional Court, EU Law, and International Treaty conflicts and discuss/vote on each one via PR reviews!
