# `lean-cz-law` Results Schema

This directory contains formally verified and mechanically detected faults in Czech laws in force (e-Sbírka), exported in CSV, JSONL, JSON, and SQLite formats.

## Files

- `faults.csv`, `faults.jsonl`, `faults.json`, `faults.sqlite` — complete fault table (and `summary` table in SQLite)
- `by-family/<family>.{csv,jsonl,json}` — split by family (`reference`, `numbering`, `wording`, `logic`, `outdated`)
- `proved.{csv,jsonl}` — faults with Lean 4 kernel-checked proof (`basis = "proved"`)
- `mechanical.{csv,jsonl}` — faults detected deterministically by pattern/catalog checks (`basis = "mechanical"`)
- `logical.{csv,jsonl}` — faults in the `logic` family
- `summary.{csv,json}` — counts grouped by `(family, kind, basis)`

## Columns (21)

| # | Column | Type | Description |
|---:|---|---|---|
| 1 | `id` | string | Deterministic hash identifier (`f_<12hex>`) |
| 2 | `family` | string | One of `reference`, `numbering`, `wording`, `logic`, `outdated` |
| 3 | `kind` | string | Specific `FaultKind` constructor name (e.g. `danglingRef`, `refToInactive`, `staleName`) |
| 4 | `basis` | string | Verification basis: `proved` (Lean 4 kernel), `mechanical`, or `reading` |
| 5 | `citation` | string | Official Czech legal citation of the source provision |
| 6 | `provision_id` | string | Canonical provision path `/cz/sb/<year>/<num>/<unit>[/<subpath>]` |
| 7 | `official_url` | string | Direct `https://www.e-sbirka.cz/sb/<year>/<num>#<anchor>` link |
| 8 | `words` | string | Exact Czech statutory wording triggering the fault |
| 9 | `target_citation` | string | Target provision/act citation (if applicable) |
| 10 | `target_id` | string | Canonical target provision/act ID (if applicable) |
| 11 | `explanation` | string | Plain-language explanation of the defect |
| 12 | `severity` | string | `high`, `medium`, or `low` |
| 13 | `source` | string | Source act citation (e.g. `89/2012 Sb.`) |
| 14 | `where` | string | Local unit/subdivision path within the source act |
| 15 | `cause` | string | Short defect cause tag |
| 16 | `shape` | string | Structural shape (`internal`, `cross-act`, `section`, `punctuation`, `definition`, etc.) |
| 17 | `in_force` | bool | Whether the source provision is currently in force (`true`/`false`) |
| 18 | `lean_decl` | string | Fully qualified Lean 4 declaration name (`CzLaw.Faults.<Kind>.F<k>.f_...`) |
| 19 | `lean_file` | string | Relative path to the Lean 4 file containing the declaration |
| 20 | `screen_note` | string | Optional screening/audit note |
| 21 | `featured` | bool | Highlight flag for notable/logic faults (`true`/`false`) |
