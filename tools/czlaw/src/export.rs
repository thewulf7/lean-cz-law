use crate::model::{Corpus, Family, FaultRecord, Manifest, Section, SCHEMA_COLUMNS};
use anyhow::{Context, Result};
use rusqlite::{params, Connection};
use serde::Serialize;
use std::collections::{BTreeMap, HashMap};
use std::fs;
use std::path::Path;

#[derive(Debug, Clone, Serialize)]
pub struct SummaryRow {
    pub family: String,
    pub kind: String,
    pub basis: String,
    pub faults: usize,
}

#[derive(Debug, Clone, Default, Serialize)]
pub struct CorpusKpi {
    pub acts_analyzed: usize,
    pub total_in_force_regulations: usize,
    pub total_in_force_laws: usize,
    pub treaties_in_force: usize,
    pub provisions_modeled: usize,
    pub refs_checked: usize,
    pub lean_proved_refs: usize,
}

#[derive(Debug, Clone, Default, Serialize)]
pub struct HierarchySummary {
    pub constitutional_court: usize,
    pub constitution: usize,
    pub eu_law: usize,
    pub international_treaty: usize,
    pub total: usize,
}

#[derive(Debug, Clone, Serialize)]
pub struct SummaryJson {
    pub corpus: CorpusKpi,
    pub hierarchy: HierarchySummary,
    pub rows: Vec<SummaryRow>,
}

pub fn run_export(root: &Path) -> Result<()> {
    let faults_path = root.join("data").join("faults.jsonl");
    let mut faults: Vec<FaultRecord> = Vec::new();
    if faults_path.exists() {
        for line in fs::read_to_string(&faults_path)
            .with_context(|| format!("reading {}", faults_path.display()))?
            .lines()
        {
            let trimmed = line.trim();
            if !trimmed.is_empty() {
                faults.push(serde_json::from_str(trimmed)?);
            }
        }
    }

    export_all(root, &faults)?;
    eprintln!(
        "[czlaw export] Exported {} faults to {}",
        faults.len(),
        root.join("results").display()
    );
    Ok(())
}

pub fn export_all(root: &Path, faults: &[FaultRecord]) -> Result<()> {
    let results_dir = root.join("results");
    let by_family_dir = results_dir.join("by-family");
    fs::create_dir_all(&by_family_dir)?;

    // 1. Master files: results/faults.{csv,jsonl,json,sqlite}
    write_csv(&results_dir.join("faults.csv"), faults)?;
    write_jsonl(&results_dir.join("faults.jsonl"), faults)?;
    write_json(&results_dir.join("faults.json"), faults)?;

    // 2. Per-family: results/by-family/<f>.{csv,jsonl,json}
    for fam in Family::all() {
        let fam_name = fam.as_str();
        let subset: Vec<&FaultRecord> = faults.iter().filter(|f| f.family == fam_name).collect();
        write_csv_refs(&by_family_dir.join(format!("{fam_name}.csv")), &subset)?;
        write_jsonl_refs(&by_family_dir.join(format!("{fam_name}.jsonl")), &subset)?;
        write_json_refs(&by_family_dir.join(format!("{fam_name}.json")), &subset)?;
    }

    // 3. Basis / logical slices: results/{proved,mechanical,logical}.{csv,jsonl}
    let proved: Vec<&FaultRecord> = faults.iter().filter(|f| f.basis == "proved").collect();
    write_csv_refs(&results_dir.join("proved.csv"), &proved)?;
    write_jsonl_refs(&results_dir.join("proved.jsonl"), &proved)?;

    let mechanical: Vec<&FaultRecord> = faults.iter().filter(|f| f.basis == "mechanical").collect();
    write_csv_refs(&results_dir.join("mechanical.csv"), &mechanical)?;
    write_jsonl_refs(&results_dir.join("mechanical.jsonl"), &mechanical)?;

    let logical: Vec<&FaultRecord> = faults.iter().filter(|f| f.family == "logic").collect();
    write_csv_refs(&results_dir.join("logical.csv"), &logical)?;
    write_jsonl_refs(&results_dir.join("logical.jsonl"), &logical)?;

    // 4. Summary: results/summary.{csv,json}
    let summary = build_summary(faults);
    write_summary_csv(&results_dir.join("summary.csv"), &summary)?;
    let summary_json = build_summary_json(root, faults, &summary);
    fs::write(
        results_dir.join("summary.json"),
        serde_json::to_string_pretty(&summary_json)?,
    )?;

    // 5. SQLite: results/faults.sqlite
    write_sqlite(&results_dir.join("faults.sqlite"), faults, &summary)?;

    // 6. Schema documentation: results/SCHEMA.md
    fs::write(results_dir.join("SCHEMA.md"), schema_markdown())?;

    Ok(())
}

pub fn build_summary(faults: &[FaultRecord]) -> Vec<SummaryRow> {
    let mut counts: BTreeMap<(String, String, String), usize> = BTreeMap::new();
    for f in faults {
        *counts
            .entry((f.family.clone(), f.kind.clone(), f.basis.clone()))
            .or_insert(0) += 1;
    }
    counts
        .into_iter()
        .map(|((family, kind, basis), faults)| SummaryRow {
            family,
            kind,
            basis,
            faults,
        })
        .collect()
}

pub fn build_summary_json(root: &Path, faults: &[FaultRecord], rows: &[SummaryRow]) -> SummaryJson {
    let manifest_path = root.join("build").join("manifest.json");
    let manifest: Option<Manifest> = fs::read_to_string(&manifest_path)
        .ok()
        .and_then(|s| serde_json::from_str(&s).ok());

    let corpus_path = root.join("build").join("corpus.json");
    let corpus: Option<Corpus> = fs::read_to_string(&corpus_path)
        .ok()
        .and_then(|s| serde_json::from_str(&s).ok());

    let mut kpi = CorpusKpi::default();
    if let Some(m) = &manifest {
        kpi.total_in_force_regulations = m.in_force_pravpred_count;
        kpi.total_in_force_laws = m.in_force_laws_count;
        kpi.treaties_in_force = m.treaties_in_force;
    }
    if let Some(c) = &corpus {
        kpi.acts_analyzed = c.acts.len();
        let mut sec_map: HashMap<(String, String), &Section> = HashMap::new();
        for act in &c.acts {
            let act_key = act.key();
            for sec in &act.sections {
                sec_map
                    .entry((act_key.clone(), sec.unit_key.clone()))
                    .or_insert(sec);
            }
        }
        for act in &c.acts {
            for sec in &act.sections {
                kpi.provisions_modeled += 1 + sec.subdivisions.len();
                kpi.refs_checked += sec.refs.len();
                kpi.lean_proved_refs += count_lean_valid_refs(sec, "", &sec.refs, &sec_map);
                for sub in &sec.subdivisions {
                    kpi.refs_checked += sub.refs.len();
                    kpi.lean_proved_refs +=
                        count_lean_valid_refs(sec, &sub.path, &sub.refs, &sec_map);
                }
            }
        }
    }

    let constitutional_court = faults
        .iter()
        .filter(|f| f.where_field == "constitutional_court")
        .count();
    let constitution = faults
        .iter()
        .filter(|f| f.where_field == "constitution")
        .count();
    let eu_law = faults.iter().filter(|f| f.where_field == "eu_law").count();
    let international_treaty = faults
        .iter()
        .filter(|f| f.where_field == "international_treaty")
        .count();
    let hierarchy = HierarchySummary {
        constitutional_court,
        constitution,
        eu_law,
        international_treaty,
        total: constitutional_court + constitution + eu_law + international_treaty,
    };

    SummaryJson {
        corpus: kpi,
        hierarchy,
        rows: rows.to_vec(),
    }
}

fn count_lean_valid_refs(
    src_sec: &Section,
    src_subpath: &str,
    refs: &[crate::model::RawRef],
    sec_map: &HashMap<(String, String), &Section>,
) -> usize {
    if !src_subpath.is_empty() && src_sec.sub_index(src_subpath).is_none() {
        return 0;
    }
    let mut valid = 0usize;
    for r in refs {
        if r.target_unit.is_empty() {
            continue;
        }
        let Some(dst_sec) = sec_map.get(&(r.target_act_key(), r.target_unit.clone())) else {
            continue;
        };
        if !dst_sec.status.is_live() {
            continue;
        }
        if !r.target_subpath.is_empty() {
            match dst_sec.sub_index(&r.target_subpath) {
                Some(i) if dst_sec.subdivisions[i].status.is_live() => {}
                _ => continue,
            }
        }
        valid += 1;
    }
    valid
}

fn write_csv(path: &Path, faults: &[FaultRecord]) -> Result<()> {
    let refs: Vec<&FaultRecord> = faults.iter().collect();
    write_csv_refs(path, &refs)
}

fn write_csv_refs(path: &Path, faults: &[&FaultRecord]) -> Result<()> {
    let mut wtr = csv::Writer::from_path(path)?;
    wtr.write_record(SCHEMA_COLUMNS)?;
    for f in faults {
        wtr.write_record(f.csv_row())?;
    }
    wtr.flush()?;
    Ok(())
}

fn write_jsonl(path: &Path, faults: &[FaultRecord]) -> Result<()> {
    let refs: Vec<&FaultRecord> = faults.iter().collect();
    write_jsonl_refs(path, &refs)
}

fn write_jsonl_refs(path: &Path, faults: &[&FaultRecord]) -> Result<()> {
    let mut out = String::new();
    for f in faults {
        out.push_str(&serde_json::to_string(&schema_only_record(f))?);
        out.push('\n');
    }
    fs::write(path, out)?;
    Ok(())
}

fn write_json(path: &Path, faults: &[FaultRecord]) -> Result<()> {
    let refs: Vec<&FaultRecord> = faults.iter().collect();
    write_json_refs(path, &refs)
}

fn write_json_refs(path: &Path, faults: &[&FaultRecord]) -> Result<()> {
    let clean: Vec<FaultRecord> = faults.iter().map(|f| schema_only_record(f)).collect();
    fs::write(path, serde_json::to_string_pretty(&clean)?)?;
    Ok(())
}

fn schema_only_record(f: &FaultRecord) -> FaultRecord {
    let mut c = f.clone();
    c.lean_evidence = None;
    c
}

fn write_summary_csv(path: &Path, rows: &[SummaryRow]) -> Result<()> {
    let mut wtr = csv::Writer::from_path(path)?;
    wtr.write_record(["family", "kind", "basis", "faults"])?;
    for r in rows {
        wtr.write_record([&r.family, &r.kind, &r.basis, &r.faults.to_string()])?;
    }
    wtr.flush()?;
    Ok(())
}

fn write_sqlite(path: &Path, faults: &[FaultRecord], summary: &[SummaryRow]) -> Result<()> {
    if path.exists() {
        fs::remove_file(path)?;
    }
    let mut conn = Connection::open(path)?;
    conn.execute_batch(
        r#"
        CREATE TABLE faults (
            id TEXT PRIMARY KEY,
            family TEXT NOT NULL,
            kind TEXT NOT NULL,
            basis TEXT NOT NULL,
            citation TEXT NOT NULL,
            provision_id TEXT NOT NULL,
            official_url TEXT NOT NULL,
            words TEXT NOT NULL,
            target_citation TEXT NOT NULL,
            target_id TEXT NOT NULL,
            explanation TEXT NOT NULL,
            severity TEXT NOT NULL,
            source TEXT NOT NULL,
            "where" TEXT NOT NULL,
            cause TEXT NOT NULL,
            shape TEXT NOT NULL,
            in_force INTEGER NOT NULL,
            lean_decl TEXT NOT NULL,
            lean_file TEXT NOT NULL,
            screen_note TEXT NOT NULL,
            featured INTEGER NOT NULL
        );
        CREATE INDEX idx_faults_family ON faults(family);
        CREATE INDEX idx_faults_kind ON faults(kind);
        CREATE INDEX idx_faults_basis ON faults(basis);
        CREATE INDEX idx_faults_provision_id ON faults(provision_id);

        CREATE TABLE summary (
            family TEXT NOT NULL,
            kind TEXT NOT NULL,
            basis TEXT NOT NULL,
            faults INTEGER NOT NULL
        );
        "#,
    )?;

    let tx = conn.transaction()?;
    {
        let mut stmt = tx.prepare(
            r#"
            INSERT INTO faults (
                id, family, kind, basis, citation, provision_id, official_url, words,
                target_citation, target_id, explanation, severity, source, "where",
                cause, shape, in_force, lean_decl, lean_file, screen_note, featured
            ) VALUES (
                ?1, ?2, ?3, ?4, ?5, ?6, ?7, ?8,
                ?9, ?10, ?11, ?12, ?13, ?14,
                ?15, ?16, ?17, ?18, ?19, ?20, ?21
            )
            "#,
        )?;
        for f in faults {
            stmt.execute(params![
                f.id,
                f.family,
                f.kind,
                f.basis,
                f.citation,
                f.provision_id,
                f.official_url,
                f.words,
                f.target_citation,
                f.target_id,
                f.explanation,
                f.severity,
                f.source,
                f.where_field,
                f.cause,
                f.shape,
                if f.in_force { 1 } else { 0 },
                f.lean_decl,
                f.lean_file,
                f.screen_note,
                if f.featured { 1 } else { 0 },
            ])?;
        }
    }
    {
        let mut s_stmt = tx
            .prepare("INSERT INTO summary (family, kind, basis, faults) VALUES (?1, ?2, ?3, ?4)")?;
        for r in summary {
            s_stmt.execute(params![r.family, r.kind, r.basis, r.faults as i64])?;
        }
    }
    tx.commit()?;
    Ok(())
}

pub fn schema_markdown() -> &'static str {
    r#"# `lean-cz-law` Results Schema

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
"#
}
