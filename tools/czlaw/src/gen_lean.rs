use crate::model::{
    ascii_ident_fragment, Act, Corpus, FaultKind, FaultRecord, LeanEvidence, Section,
};
use anyhow::{Context, Result};
use std::collections::{BTreeMap, BTreeSet, HashMap};
use std::fs;
use std::path::Path;

pub const SECTIONS_PER_FILE: usize = 300;
pub const REFS_PER_DEF: usize = 120;
pub const FAULTS_PER_FILE: usize = 100;
pub const FAULTS_PER_PROOF_BATCH: usize = 10;

#[derive(Debug, Clone)]
struct SectionLocation {
    act_mod: String, // e.g. "A2012_89"
    shard_idx: usize,
    decl_name: String, // e.g. "s1", "c1"
    sec_ref: Section,
}

pub fn run_gen_lean(root: &Path) -> Result<()> {
    let corpus_path = root.join("build").join("corpus.json");
    let faults_path = root.join("data").join("faults.jsonl");

    let corpus: Corpus = serde_json::from_str(
        &fs::read_to_string(&corpus_path)
            .with_context(|| format!("reading {}", corpus_path.display()))?,
    )?;

    let mut faults: Vec<FaultRecord> = Vec::new();
    if faults_path.exists() {
        for line in fs::read_to_string(&faults_path)?.lines() {
            let trimmed = line.trim();
            if !trimmed.is_empty() {
                faults.push(serde_json::from_str(trimmed)?);
            }
        }
    }

    let stats = generate_lean_files(root, &corpus, &mut faults)?;

    // Write back updated faults.jsonl with populated `lean_decl` and `lean_file`
    if faults_path.exists() || !faults.is_empty() {
        let mut lines = String::new();
        for f in &faults {
            lines.push_str(&serde_json::to_string(f)?);
            lines.push('\n');
        }
        fs::write(&faults_path, lines)?;
    }

    eprintln!(
        "[czlaw gen-lean] Generated {} act modules ({} S-shards, {} R-shards), {} fault shards ({} faults) under {}",
        stats.acts_emitted,
        stats.section_shards,
        stats.ref_shards,
        stats.fault_shards,
        faults.len(),
        root.join("CzLaw").display()
    );
    Ok(())
}

#[derive(Debug, Default)]
pub struct GenStats {
    pub acts_emitted: usize,
    pub section_shards: usize,
    pub ref_shards: usize,
    pub fault_shards: usize,
}

/// Escape a Rust string for a Lean 4 string literal (`"..."`), preserving valid UTF-8 Czech diacritics.
pub fn escape_lean_string(s: &str) -> String {
    let mut out = String::with_capacity(s.len() + 8);
    for ch in s.chars() {
        match ch {
            '\\' => out.push_str("\\\\"),
            '"' => out.push_str("\\\""),
            '\n' => out.push_str("\\n"),
            '\r' => out.push_str("\\r"),
            '\t' => out.push_str("\\t"),
            c if (c as u32) < 0x20 => {
                out.push_str(&format!("\\x{:02x}", c as u32));
            }
            c => out.push(c),
        }
    }
    out
}

/// Exact Rust mirror of `CzLaw.Kernel.Index.keyOf`:
/// leading non-digit prefix followed by leading digits (e.g. `"s123a"` -> `"s123"`, `"c1"` -> `"c1"`).
pub fn section_group_key(unit_key: &str) -> String {
    let pfx: String = unit_key
        .chars()
        .take_while(|c| !c.is_ascii_digit())
        .collect();
    let digits: String = unit_key
        .chars()
        .skip_while(|c| !c.is_ascii_digit())
        .take_while(|c| c.is_ascii_digit())
        .collect();
    format!("{pfx}{digits}")
}

pub fn generate_lean_files(
    root: &Path,
    corpus: &Corpus,
    faults: &mut [FaultRecord],
) -> Result<GenStats> {
    let czlaw_dir = root.join("CzLaw");
    let acts_dir = czlaw_dir.join("Acts");
    let faults_dir = czlaw_dir.join("Faults");
    // Clean stale generated dirs before regenerating
    if acts_dir.exists() {
        fs::remove_dir_all(&acts_dir)?;
    }
    if faults_dir.exists() {
        fs::remove_dir_all(&faults_dir)?;
    }
    fs::create_dir_all(&acts_dir)?;
    fs::create_dir_all(&faults_dir)?;

    let mut stats = GenStats::default();
    let mut structure_imports: Vec<String> = Vec::new();
    // Map (act_key, unit_key) -> SectionLocation
    let mut sec_loc_map: HashMap<(String, String), SectionLocation> = HashMap::new();
    // Map act_key -> (act_mod, act_citation, Vec<(first_key, last_key)> per shard)
    let mut act_index_info: HashMap<String, (String, String, Vec<(String, String)>)> =
        HashMap::new();

    // Pass 1: Emit `CzLaw/Acts/A<year>_<num>/S<k>.lean` and `Index.lean`
    for act in &corpus.acts {
        let act_mod = act.lean_module_name();
        let act_dir = acts_dir.join(&act_mod);
        fs::create_dir_all(&act_dir)?;

        // Sort sections by (keyOf unit_key, unit_key) so Group.indexes & Index.chained hold!
        let mut sorted_secs: Vec<Section> = act.sections.clone();
        sorted_secs.sort_by(|a, b| {
            let ka = section_group_key(&a.unit_key);
            let kb = section_group_key(&b.unit_key);
            (ka, &a.unit_key).cmp(&(kb, &b.unit_key))
        });

        let mut shard_names: Vec<String> = Vec::new();
        let chunks: Vec<&[Section]> = if sorted_secs.is_empty() {
            vec![&[]]
        } else {
            sorted_secs.chunks(SECTIONS_PER_FILE).collect()
        };

        // Precompute boundary Sec.id and (first_key, last_key) per shard
        let chunk_ids: Vec<(String, String)> = chunks
            .iter()
            .map(|c| {
                let first = c.first().map(|s| s.canonical_id(act)).unwrap_or_default();
                let last = c.last().map(|s| s.canonical_id(act)).unwrap_or_default();
                (first, last)
            })
            .collect();

        let shard_keys: Vec<(String, String)> = chunks
            .iter()
            .map(|c| {
                let first = c
                    .first()
                    .map(|s| section_group_key(&s.unit_key))
                    .unwrap_or_default();
                let last = c
                    .last()
                    .map(|s| section_group_key(&s.unit_key))
                    .unwrap_or_default();
                (first, last)
            })
            .collect();

        act_index_info.insert(
            act.key(),
            (act_mod.clone(), act.citation.clone(), shard_keys),
        );

        for (shard_idx, chunk) in chunks.iter().enumerate() {
            let shard_mod = format!("S{shard_idx}");
            shard_names.push(shard_mod.clone());

            let prev_id = if shard_idx == 0 {
                String::new()
            } else {
                chunk_ids[shard_idx - 1].1.clone()
            };
            let next_id = if shard_idx + 1 < chunks.len() {
                chunk_ids[shard_idx + 1].0.clone()
            } else {
                String::new()
            };

            let mut buf = String::new();
            buf.push_str("import CzLaw.Kernel.Basic\n");
            buf.push_str("import CzLaw.Kernel.Index\n\n");
            buf.push_str(&format!("namespace CzLaw.Acts.{act_mod}.{shard_mod}\n"));
            buf.push_str("open CzLaw\n\n");

            let mut used_names: HashMap<String, usize> = HashMap::new();
            let mut decl_names: Vec<String> = Vec::new();
            let mut groups: BTreeMap<String, Vec<String>> = BTreeMap::new();

            for sec in *chunk {
                let base = ascii_ident_fragment(&sec.unit_key);
                let cnt = used_names.entry(base.clone()).or_insert(0);
                *cnt += 1;
                let decl = if *cnt == 1 {
                    base
                } else {
                    format!("{base}_dup{cnt}")
                };

                let subs_str: Vec<String> = sec
                    .subdivisions
                    .iter()
                    .map(|sub| {
                        format!(
                            "(\"{}\", {})",
                            escape_lean_string(&sub.path),
                            sub.status.lean_ctor()
                        )
                    })
                    .collect();

                let sec_id = sec.canonical_id(act);
                buf.push_str(&format!(
                    "noncomputable def {decl} : Sec :=\n  ⟨\"{}\", {}, [{}]⟩\n\n",
                    escape_lean_string(&sec_id),
                    sec.status.lean_ctor(),
                    subs_str.join(", ")
                ));

                decl_names.push(decl.clone());
                groups
                    .entry(section_group_key(&sec.unit_key))
                    .or_default()
                    .push(sec.unit_key.clone());

                sec_loc_map
                    .entry((act.key(), sec.unit_key.clone()))
                    .or_insert_with(|| SectionLocation {
                        act_mod: act_mod.clone(),
                        shard_idx,
                        decl_name: decl,
                        sec_ref: sec.clone(),
                    });
            }

            let groups_lean: Vec<String> = groups
                .iter()
                .map(|(k, nums)| {
                    let ns: Vec<String> = nums
                        .iter()
                        .map(|n| format!("\"{}\"", escape_lean_string(n)))
                        .collect();
                    format!("⟨\"{}\", [{}]⟩", escape_lean_string(k), ns.join(", "))
                })
                .collect();

            buf.push_str(&format!(
                "noncomputable def index : IndexPart :=\n  ⟨\"{}\", \"{}\", \"{}\", [{}], [{}], by decide +kernel⟩\n\n",
                escape_lean_string(&act.prefix()),
                escape_lean_string(&prev_id),
                escape_lean_string(&next_id),
                decl_names.join(", "),
                groups_lean.join(", ")
            ));
            buf.push_str(&format!("end CzLaw.Acts.{act_mod}.{shard_mod}\n"));

            fs::write(act_dir.join(format!("{shard_mod}.lean")), buf)?;
            stats.section_shards += 1;
        }

        // Emit `Index.lean`
        let mut idx_buf = String::new();
        idx_buf.push_str("import CzLaw.Kernel.Index\n");
        for s in &shard_names {
            idx_buf.push_str(&format!("import CzLaw.Acts.{act_mod}.{s}\n"));
        }
        idx_buf.push_str(&format!("\nnamespace CzLaw.Acts.{act_mod}\n"));
        idx_buf.push_str("open CzLaw\n\n");
        let part_refs: Vec<String> = shard_names.iter().map(|s| format!("{s}.index")).collect();
        idx_buf.push_str(&format!(
            "noncomputable def index : Index :=\n  ⟨\"{}\", [{}], by decide +kernel⟩\n\n",
            escape_lean_string(&act.prefix()),
            part_refs.join(", ")
        ));
        idx_buf.push_str(&format!("end CzLaw.Acts.{act_mod}\n"));
        fs::write(act_dir.join("Index.lean"), idx_buf)?;

        structure_imports.push(format!("CzLaw.Acts.{act_mod}.Index"));
        stats.acts_emitted += 1;
    }

    // Pass 2: Emit `CzLaw/Acts/A<year>_<num>/R<k>.lean` for valid verified references
    for act in &corpus.acts {
        let act_mod = act.lean_module_name();
        let act_dir = acts_dir.join(&act_mod);

        // Collect all valid in-corpus references (src live/valid, dst live)
        let mut valid_refs: Vec<(
            String,
            String,
            Option<usize>,
            String,
            String,
            Option<usize>,
            BTreeSet<String>,
        )> = Vec::new();

        for sec in &act.sections {
            let Some(src_loc) = sec_loc_map.get(&(act.key(), sec.unit_key.clone())) else {
                continue;
            };
            collect_valid_refs(act, src_loc, "", &sec.refs, &sec_loc_map, &mut valid_refs);
            for sub in &sec.subdivisions {
                collect_valid_refs(
                    act,
                    src_loc,
                    &sub.path,
                    &sub.refs,
                    &sec_loc_map,
                    &mut valid_refs,
                );
            }
        }

        if valid_refs.is_empty() {
            continue;
        }

        for (r_idx, chunk) in valid_refs.chunks(REFS_PER_DEF * 4).enumerate() {
            let r_mod = format!("R{r_idx}");
            let mut imports: BTreeSet<String> = BTreeSet::new();
            for item in chunk {
                for imp in &item.6 {
                    imports.insert(imp.clone());
                }
            }

            let mut buf = String::new();
            buf.push_str("import CzLaw.Kernel.Basic\n");
            for imp in &imports {
                buf.push_str(&format!("import {imp}\n"));
            }
            buf.push_str(&format!("\nnamespace CzLaw.Acts.{act_mod}.{r_mod}\n"));
            buf.push_str("open CzLaw\n\n");

            for (def_i, sub_chunk) in chunk.chunks(REFS_PER_DEF).enumerate() {
                buf.push_str(&format!("noncomputable def r{def_i} : List Ref := [\n"));
                for (src_q, src_p, src_i, dst_q, dst_p, dst_i, _) in sub_chunk {
                    buf.push_str(&format!(
                        "  ⟨⟨{src_q}, \"{}\", {}⟩, ⟨{dst_q}, \"{}\", {}⟩⟩,\n",
                        escape_lean_string(src_p),
                        fmt_opt_nat(*src_i),
                        escape_lean_string(dst_p),
                        fmt_opt_nat(*dst_i),
                    ));
                }
                buf.push_str("]\n\n");
                buf.push_str(&format!(
                    "theorem ok{def_i} : r{def_i}.all Ref.ok = true := by decide +kernel\n\n"
                ));
            }

            buf.push_str(&format!("end CzLaw.Acts.{act_mod}.{r_mod}\n"));
            fs::write(act_dir.join(format!("{r_mod}.lean")), buf)?;
            structure_imports.push(format!("CzLaw.Acts.{act_mod}.{r_mod}"));
            stats.ref_shards += 1;
        }
    }

    // Emit `CzLaw/Structure.lean`
    let mut struct_buf = String::new();
    for imp in &structure_imports {
        struct_buf.push_str(&format!("import {imp}\n"));
    }
    fs::write(czlaw_dir.join("Structure.lean"), struct_buf)?;

    // Pass 3: Emit `CzLaw/Faults/<Kind>/F<k>.lean` and `CzLaw/Faults.lean`
    let mut by_kind: BTreeMap<String, Vec<usize>> = BTreeMap::new();
    for (idx, f) in faults.iter().enumerate() {
        by_kind.entry(f.kind.clone()).or_default().push(idx);
    }

    let mut fault_imports: Vec<String> = Vec::new();
    for (kind_str, indices) in by_kind {
        let kind_pascal = kind_pascal_from_str(&kind_str);
        let kind_dir = faults_dir.join(&kind_pascal);
        fs::create_dir_all(&kind_dir)?;

        for (shard_i, chunk) in indices.chunks(FAULTS_PER_FILE).enumerate() {
            let shard_mod = format!("F{shard_i}");
            let rel_lean_file = format!("CzLaw/Faults/{kind_pascal}/{shard_mod}.lean");
            let mod_path = format!("CzLaw.Faults.{kind_pascal}.{shard_mod}");

            let mut imports: BTreeSet<String> = BTreeSet::new();
            let mut decl_blocks: Vec<String> = Vec::new();
            let mut decl_names: Vec<String> = Vec::new();

            for &fi in chunk {
                let f = &mut faults[fi];
                let decl_name = ascii_ident_fragment(&f.id);
                f.lean_decl = format!("{mod_path}.{decl_name}");
                f.lean_file = rel_lean_file.clone();

                let (site_expr, site_imp) = resolve_site_expr(f, &sec_loc_map);
                if let Some(imp) = site_imp {
                    imports.insert(imp);
                }

                let (ev_expr, ev_imps) = resolve_evidence_expr(f, &sec_loc_map, &act_index_info);
                for imp in ev_imps {
                    imports.insert(imp);
                }

                let block = format!(
                    "noncomputable def {decl_name} : Fault :=\n  {{ id := \"{}\"\n    kind := .{}\n    site := {site_expr}\n    words := \"{}\"\n    evidence := {ev_expr}\n    note := \"{}\" }}\n\n",
                    escape_lean_string(&f.id),
                    f.kind,
                    escape_lean_string(&f.words),
                    escape_lean_string(&f.explanation),
                );
                decl_blocks.push(block);
                decl_names.push(decl_name);
            }

            let mut buf = String::new();
            buf.push_str("import CzLaw.Kernel.Basic\n");
            buf.push_str("import CzLaw.Kernel.Index\n");
            buf.push_str("import CzLaw.Kernel.Fault\n");
            buf.push_str("import CzLaw.Kernel.Chars\n");
            for imp in &imports {
                buf.push_str(&format!("import {imp}\n"));
            }
            buf.push_str(&format!("\nnamespace {mod_path}\n"));
            buf.push_str("open CzLaw\n\n");

            for block in &decl_blocks {
                buf.push_str(block);
            }

            for (bi, batch) in decl_names.chunks(FAULTS_PER_PROOF_BATCH).enumerate() {
                buf.push_str(&format!(
                    "theorem ok{bi} : [{}].all Fault.ok = true := by decide +kernel\n",
                    batch.join(", ")
                ));
            }
            buf.push_str(&format!(
                "\nnoncomputable def all : List Fault := [{}]\n\n",
                decl_names.join(", ")
            ));
            buf.push_str(&format!("end {mod_path}\n"));

            fs::write(kind_dir.join(format!("{shard_mod}.lean")), buf)?;
            fault_imports.push(mod_path);
            stats.fault_shards += 1;
        }
    }

    let mut faults_root = String::new();
    for imp in &fault_imports {
        faults_root.push_str(&format!("import {imp}\n"));
    }
    fs::write(czlaw_dir.join("Faults.lean"), faults_root)?;

    Ok(stats)
}

#[allow(clippy::type_complexity)]
fn collect_valid_refs(
    act: &Act,
    src_loc: &SectionLocation,
    src_subpath: &str,
    refs: &[crate::model::RawRef],
    sec_loc_map: &HashMap<(String, String), SectionLocation>,
    out: &mut Vec<(
        String,
        String,
        Option<usize>,
        String,
        String,
        Option<usize>,
        BTreeSet<String>,
    )>,
) {
    let src_idx = if src_subpath.is_empty() {
        None
    } else {
        match src_loc.sec_ref.sub_index(src_subpath) {
            Some(i) => Some(i),
            None => return,
        }
    };
    let src_mod = format!("CzLaw.Acts.{}.S{}", src_loc.act_mod, src_loc.shard_idx);
    let src_q = format!("{src_mod}.{}", src_loc.decl_name);

    for r in refs {
        if r.target_unit.is_empty() {
            continue;
        }
        let tgt_key = r.target_act_key();
        let Some(dst_loc) = sec_loc_map.get(&(tgt_key, r.target_unit.clone())) else {
            continue;
        };
        if !dst_loc.sec_ref.status.is_live() {
            continue;
        }
        let dst_idx = if r.target_subpath.is_empty() {
            None
        } else {
            match dst_loc.sec_ref.sub_index(&r.target_subpath) {
                Some(i) if dst_loc.sec_ref.subdivisions[i].status.is_live() => Some(i),
                _ => continue,
            }
        };
        let dst_mod = format!("CzLaw.Acts.{}.S{}", dst_loc.act_mod, dst_loc.shard_idx);
        let dst_q = format!("{dst_mod}.{}", dst_loc.decl_name);

        let mut imps = BTreeSet::new();
        imps.insert(src_mod.clone());
        imps.insert(dst_mod);
        let _ = act;
        out.push((
            src_q.clone(),
            src_subpath.to_string(),
            src_idx,
            dst_q,
            r.target_subpath.clone(),
            dst_idx,
            imps,
        ));
    }
}

fn resolve_site_expr(
    f: &FaultRecord,
    sec_loc_map: &HashMap<(String, String), SectionLocation>,
) -> (String, Option<String>) {
    // provision_id format: /cz/sb/<year>/<num>/<unit_key>[/<subpath>]
    let parts: Vec<&str> = f.provision_id.trim_start_matches('/').split('/').collect();
    if parts.len() >= 5 {
        let act_key = format!("{}/{}/{}", parts[1], parts[2], parts[3]);
        let unit_key = parts[4].to_string();
        let subpath = if parts.len() > 5 {
            parts[5..].join("/")
        } else {
            String::new()
        };
        if let Some(loc) = sec_loc_map.get(&(act_key, unit_key)) {
            let imp = format!("CzLaw.Acts.{}.S{}", loc.act_mod, loc.shard_idx);
            let (final_subpath, idx) = if subpath.is_empty() {
                (String::new(), None)
            } else if let Some(i) = loc.sec_ref.sub_index(&subpath) {
                (subpath, Some(i))
            } else {
                // Keep Loc.valid = true if subdivision was not indexed
                (String::new(), None)
            };
            let expr = format!(
                "⟨{imp}.{}, \"{}\", {}⟩",
                loc.decl_name,
                escape_lean_string(&final_subpath),
                fmt_opt_nat(idx)
            );
            return (expr, Some(imp));
        }
    }
    (
        format!(
            "⟨⟨\"{}\", .inForce, []⟩, \"\", none⟩",
            escape_lean_string(&f.provision_id)
        ),
        None,
    )
}

fn non_empty_note(s: &str, fallback: &str) -> String {
    if !s.trim().is_empty() {
        s.to_string()
    } else if !fallback.trim().is_empty() {
        fallback.to_string()
    } else {
        "fault".to_string()
    }
}

fn compute_lacks_slice(shard_keys: &[(String, String)], target_unit: &str) -> (usize, usize) {
    let k = section_group_key(target_unit);
    let mut i = 0;
    while i < shard_keys.len() && shard_keys[i].1 < k {
        i += 1;
    }
    let mut end = i;
    while end < shard_keys.len() && !(k < shard_keys[end].0) {
        end += 1;
    }
    (i, end - i)
}

fn resolve_evidence_expr(
    f: &FaultRecord,
    sec_loc_map: &HashMap<(String, String), SectionLocation>,
    act_index_info: &HashMap<String, (String, String, Vec<(String, String)>)>,
) -> (String, Vec<String>) {
    let mut imps = Vec::new();
    let fallback_note = non_empty_note(&f.explanation, &f.id);
    match &f.lean_evidence {
        Some(LeanEvidence::Missing {
            target_act,
            target_unit,
            target_subpath,
        }) => {
            if !target_subpath.is_empty() {
                if let Some(loc) = sec_loc_map.get(&(target_act.clone(), target_unit.clone())) {
                    if loc.sec_ref.sub_index(target_subpath).is_none() {
                        let imp = format!("CzLaw.Acts.{}.S{}", loc.act_mod, loc.shard_idx);
                        imps.push(imp.clone());
                        return (
                            format!(
                                ".missing {imp}.{} \"{}\"",
                                loc.decl_name,
                                escape_lean_string(target_subpath)
                            ),
                            imps,
                        );
                    }
                }
            }
            (
                format!(".compilerNote \"{}\"", escape_lean_string(&fallback_note)),
                imps,
            )
        }
        Some(LeanEvidence::NotAmong {
            target_act,
            target_unit,
        }) => {
            if !sec_loc_map.contains_key(&(target_act.clone(), target_unit.clone())) {
                if let Some((act_mod, act_cit, shard_keys)) = act_index_info.get(target_act) {
                    let (i, n) = compute_lacks_slice(shard_keys, target_unit);
                    let imp = format!("CzLaw.Acts.{act_mod}.Index");
                    imps.push(imp.clone());
                    return (
                        format!(
                            ".notAmong \"{}\" \"{}\" CzLaw.Acts.{act_mod}.index {i} {n}",
                            escape_lean_string(target_unit),
                            escape_lean_string(act_cit),
                        ),
                        imps,
                    );
                }
            }
            (
                format!(".compilerNote \"{}\"", escape_lean_string(&fallback_note)),
                imps,
            )
        }
        Some(LeanEvidence::Inactive {
            target_act,
            target_unit,
            target_subpath,
        }) => {
            if let Some(loc) = sec_loc_map.get(&(target_act.clone(), target_unit.clone())) {
                let sec_has = target_subpath.is_empty()
                    || loc
                        .sec_ref
                        .subdivisions
                        .iter()
                        .any(|s| s.path == *target_subpath);
                let sec_live = loc.sec_ref.status.is_live()
                    && (target_subpath.is_empty()
                        || loc
                            .sec_ref
                            .subdivisions
                            .iter()
                            .any(|s| s.path == *target_subpath && s.status.is_live()));
                if sec_has && !sec_live {
                    let imp = format!("CzLaw.Acts.{}.S{}", loc.act_mod, loc.shard_idx);
                    imps.push(imp.clone());
                    return (
                        format!(
                            ".inactive {imp}.{} \"{}\"",
                            loc.decl_name,
                            escape_lean_string(target_subpath),
                        ),
                        imps,
                    );
                }
            }
            (
                format!(".compilerNote \"{}\"", escape_lean_string(&fallback_note)),
                imps,
            )
        }
        Some(LeanEvidence::Duplicate { subpath }) => {
            let parts: Vec<&str> = f.provision_id.trim_start_matches('/').split('/').collect();
            if !subpath.is_empty() && parts.len() >= 5 {
                let act_key = format!("{}/{}/{}", parts[1], parts[2], parts[3]);
                let unit_key = parts[4].to_string();
                if let Some(loc) = sec_loc_map.get(&(act_key, unit_key)) {
                    let count = loc
                        .sec_ref
                        .subdivisions
                        .iter()
                        .filter(|s| s.path == *subpath)
                        .count();
                    if count >= 2 {
                        let imp = format!("CzLaw.Acts.{}.S{}", loc.act_mod, loc.shard_idx);
                        imps.push(imp.clone());
                        return (
                            format!(
                                ".duplicate {imp}.{} \"{}\"",
                                loc.decl_name,
                                escape_lean_string(subpath)
                            ),
                            imps,
                        );
                    }
                }
            }
            (
                format!(".compilerNote \"{}\"", escape_lean_string(&fallback_note)),
                imps,
            )
        }
        Some(LeanEvidence::LevelSlip { target_desc }) => (
            format!(
                ".compilerNote \"{}\"",
                escape_lean_string(&non_empty_note(target_desc, &fallback_note))
            ),
            imps,
        ),
        Some(LeanEvidence::Gap {
            prev,
            skipped,
            next,
        }) => {
            let parts: Vec<&str> = f.provision_id.trim_start_matches('/').split('/').collect();
            if parts.len() >= 5 {
                let act_key = format!("{}/{}/{}", parts[1], parts[2], parts[3]);
                let unit_key = parts[4].to_string();
                if let Some(loc) = sec_loc_map.get(&(act_key, unit_key)) {
                    let has_prev = prev.is_empty() || loc.sec_ref.sub_index(prev).is_some();
                    let has_skip = skipped.is_empty() || loc.sec_ref.sub_index(skipped).is_some();
                    let has_next = next.is_empty() || loc.sec_ref.sub_index(next).is_some();
                    if has_prev && !has_skip && has_next {
                        let imp = format!("CzLaw.Acts.{}.S{}", loc.act_mod, loc.shard_idx);
                        imps.push(imp.clone());
                        return (
                            format!(
                                ".gap {imp}.{} \"{}\" \"{}\" \"{}\"",
                                loc.decl_name,
                                escape_lean_string(prev),
                                escape_lean_string(skipped),
                                escape_lean_string(next)
                            ),
                            imps,
                        );
                    }
                }
            }
            (
                format!(".compilerNote \"{}\"", escape_lean_string(&fallback_note)),
                imps,
            )
        }
        Some(LeanEvidence::Parens) => {
            if crate::check::lean_unbalanced_parens(&f.words) {
                (
                    format!(".parens (chars! \"{}\")", escape_lean_string(&f.words)),
                    imps,
                )
            } else {
                (
                    format!(".compilerNote \"{}\"", escape_lean_string(&fallback_note)),
                    imps,
                )
            }
        }
        Some(LeanEvidence::CompilerNote { msg }) => (
            format!(
                ".compilerNote \"{}\"",
                escape_lean_string(&non_empty_note(msg, &fallback_note))
            ),
            imps,
        ),
        Some(LeanEvidence::Reading { msg }) => {
            let quote = non_empty_note(&f.words, msg);
            let why = non_empty_note(msg, &fallback_note);
            (
                format!(
                    ".reading \"{}\" \"{}\"",
                    escape_lean_string(&quote),
                    escape_lean_string(&why)
                ),
                imps,
            )
        }
        Some(LeanEvidence::Overlap {
            other_act,
            other_unit,
            other_subpath,
            msg,
        }) => {
            let term = non_empty_note(&f.words, msg);
            let why = non_empty_note(msg, &fallback_note);
            if let Some(loc) = sec_loc_map.get(&(other_act.clone(), other_unit.clone())) {
                let imp = format!("CzLaw.Acts.{}.S{}", loc.act_mod, loc.shard_idx);
                imps.push(imp.clone());
                let (final_sub, idx) = if other_subpath.is_empty() {
                    (String::new(), None)
                } else if let Some(i) = loc.sec_ref.sub_index(other_subpath) {
                    (other_subpath.clone(), Some(i))
                } else {
                    (String::new(), None)
                };
                return (
                    format!(
                        ".overlap ⟨{imp}.{}, \"{}\", {}⟩ \"{}\" \"{}\"",
                        loc.decl_name,
                        escape_lean_string(&final_sub),
                        fmt_opt_nat(idx),
                        escape_lean_string(&term),
                        escape_lean_string(&why)
                    ),
                    imps,
                );
            }
            (
                format!(
                    ".reading \"{}\" \"{}\"",
                    escape_lean_string(&term),
                    escape_lean_string(&why)
                ),
                imps,
            )
        }
        Some(LeanEvidence::Held { case, holding }) => {
            let parts: Vec<&str> = f.provision_id.trim_start_matches('/').split('/').collect();
            if parts.len() >= 5 {
                let act_key = format!("{}/{}/{}", parts[1], parts[2], parts[3]);
                let unit_key = parts[4].to_string();
                let subpath = if parts.len() > 5 {
                    parts[5..].join("/")
                } else {
                    String::new()
                };
                if let Some(loc) = sec_loc_map.get(&(act_key, unit_key)) {
                    let sec_live = loc.sec_ref.status.is_live();
                    let (final_sub, idx, sub_live) = if subpath.is_empty() {
                        (String::new(), None, true)
                    } else if let Some(i) = loc.sec_ref.sub_index(&subpath) {
                        (
                            subpath,
                            Some(i),
                            loc.sec_ref.subdivisions[i].status.is_live(),
                        )
                    } else {
                        (String::new(), None, false)
                    };
                    if sec_live && sub_live {
                        let imp = format!("CzLaw.Acts.{}.S{}", loc.act_mod, loc.shard_idx);
                        imps.push(imp.clone());
                        let c = non_empty_note(case, "Ústavní soud ČR");
                        let h = non_empty_note(holding, &fallback_note);
                        return (
                            format!(
                                ".held ⟨{imp}.{}, \"{}\", {}⟩ \"{}\" \"{}\"",
                                loc.decl_name,
                                escape_lean_string(&final_sub),
                                fmt_opt_nat(idx),
                                escape_lean_string(&c),
                                escape_lean_string(&h)
                            ),
                            imps,
                        );
                    }
                }
            }
            (
                format!(".compilerNote \"{}\"", escape_lean_string(&fallback_note)),
                imps,
            )
        }
        None => (
            format!(".compilerNote \"{}\"", escape_lean_string(&fallback_note)),
            imps,
        ),
    }
}

fn fmt_opt_nat(opt: Option<usize>) -> String {
    match opt {
        Some(i) => format!("some {i}"),
        None => "none".to_string(),
    }
}

fn kind_pascal_from_str(s: &str) -> String {
    match s {
        "danglingRef" => FaultKind::DanglingRef.pascal_case().to_string(),
        "refToInactive" => FaultKind::RefToInactive.pascal_case().to_string(),
        "wrongReference" => FaultKind::WrongReference.pascal_case().to_string(),
        "duplicateDesignation" => FaultKind::DuplicateDesignation.pascal_case().to_string(),
        "designationGap" => FaultKind::DesignationGap.pascal_case().to_string(),
        "wrongWord" => FaultKind::WrongWord.pascal_case().to_string(),
        "missingWord" => FaultKind::MissingWord.pascal_case().to_string(),
        "extraWord" => FaultKind::ExtraWord.pascal_case().to_string(),
        "punctuation" => FaultKind::Punctuation.pascal_case().to_string(),
        "figureSlip" => FaultKind::FigureSlip.pascal_case().to_string(),
        "contradiction" => FaultKind::Contradiction.pascal_case().to_string(),
        "gap" => FaultKind::Gap.pascal_case().to_string(),
        "impossibleRule" => FaultKind::ImpossibleRule.pascal_case().to_string(),
        "circular" => FaultKind::Circular.pascal_case().to_string(),
        "conflictingDefinition" => FaultKind::ConflictingDefinition.pascal_case().to_string(),
        "invertedRule" => FaultKind::InvertedRule.pascal_case().to_string(),
        "expired" => FaultKind::Expired.pascal_case().to_string(),
        "staleName" => FaultKind::StaleName.pascal_case().to_string(),
        "heldUnconstitutional" => FaultKind::HeldUnconstitutional.pascal_case().to_string(),
        other => {
            let mut chars = other.chars();
            match chars.next() {
                None => "Unknown".to_string(),
                Some(c) => c.to_uppercase().collect::<String>() + chars.as_str(),
            }
        }
    }
}
