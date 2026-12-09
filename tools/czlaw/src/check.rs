use crate::model::{
    canonical_provision_id, e_sbirka_url, fault_id_hash, Act, Basis, Corpus, FaultKind,
    FaultRecord, LeanEvidence, Manifest, RawRef, Section,
};
use anyhow::{Context, Result};
use regex::Regex;
use std::collections::{BTreeMap, HashMap, HashSet};
use std::fs;
use std::path::Path;
use std::sync::OnceLock;

pub fn run_check(root: &Path) -> Result<Vec<FaultRecord>> {
    let corpus_path = root.join("build").join("corpus.json");
    let manifest_path = root.join("build").join("manifest.json");

    let corpus: Corpus = serde_json::from_str(
        &fs::read_to_string(&corpus_path)
            .with_context(|| format!("reading {}", corpus_path.display()))?,
    )?;
    let manifest: Manifest = serde_json::from_str(
        &fs::read_to_string(&manifest_path)
            .with_context(|| format!("reading {}", manifest_path.display()))?,
    )?;

    let faults = check_corpus(&corpus, &manifest);

    let data_dir = root.join("data");
    fs::create_dir_all(&data_dir)?;
    let out_path = data_dir.join("faults.jsonl");
    let mut lines = String::new();
    for f in &faults {
        lines.push_str(&serde_json::to_string(f)?);
        lines.push('\n');
    }
    fs::write(&out_path, lines)?;
    eprintln!(
        "[czlaw check] Detected {} faults across {} acts -> {}",
        faults.len(),
        corpus.acts.len(),
        out_path.display()
    );
    Ok(faults)
}

struct ActLookup<'a> {
    act: &'a Act,
    /// unit_key -> list of section indices (usually 1; >1 means duplicate)
    sections_by_unit: HashMap<&'a str, Vec<usize>>,
}

impl<'a> ActLookup<'a> {
    fn new(act: &'a Act) -> Self {
        let mut sections_by_unit: HashMap<&'a str, Vec<usize>> = HashMap::new();
        for (i, sec) in act.sections.iter().enumerate() {
            sections_by_unit
                .entry(sec.unit_key.as_str())
                .or_default()
                .push(i);
        }
        Self {
            act,
            sections_by_unit,
        }
    }

    fn find_section(&self, unit_key: &str) -> Option<&'a Section> {
        self.sections_by_unit
            .get(unit_key)
            .and_then(|v| v.first())
            .map(|&idx| &self.act.sections[idx])
    }
}

/// Pure, deterministic 5-family Czech fault detector over a loaded `Corpus` + `Manifest`.
pub fn check_corpus(corpus: &Corpus, manifest: &Manifest) -> Vec<FaultRecord> {
    let mut lookups: HashMap<String, ActLookup<'_>> = HashMap::new();
    for act in &corpus.acts {
        lookups.insert(act.key(), ActLookup::new(act));
    }

    let mut faults: Vec<FaultRecord> = Vec::new();
    let mut seen_ids: HashSet<String> = HashSet::new();

    for act in &corpus.acts {
        let mut act_faults = Vec::new();
        check_reference_family(act, &lookups, manifest, &mut act_faults);
        check_numbering_family(act, &mut act_faults);
        check_wording_family(act, &mut act_faults);
        check_logic_family(act, &mut act_faults);
        check_outdated_family(act, &mut act_faults);
        crate::hierarchy::check_hierarchy(act, manifest, &mut act_faults);

        for f in act_faults {
            if seen_ids.insert(f.id.clone()) {
                faults.push(f);
            }
        }
    }

    faults.sort_by(|a, b| {
        (&a.family, &a.kind, &a.provision_id, &a.id).cmp(&(
            &b.family,
            &b.kind,
            &b.provision_id,
            &b.id,
        ))
    });
    faults
}

#[allow(clippy::too_many_arguments)]
fn make_fault(
    kind: FaultKind,
    basis: Basis,
    act: &Act,
    unit_key: &str,
    subpath: &str,
    anchor: &str,
    citation: &str,
    words: &str,
    target_citation: &str,
    target_id: &str,
    explanation: String,
    severity: &str,
    cause: &str,
    shape: &str,
    in_force: bool,
    lean_evidence: Option<LeanEvidence>,
) -> FaultRecord {
    let provision_id =
        canonical_provision_id(&act.collection, act.year, &act.number, unit_key, subpath);
    let official_url = e_sbirka_url(&act.collection, act.year, &act.number, anchor);
    let id = fault_id_hash(kind.as_str(), &provision_id, target_id, words);
    let featured = matches!(
        kind,
        FaultKind::Circular
            | FaultKind::ConflictingDefinition
            | FaultKind::ImpossibleRule
            | FaultKind::Contradiction
            | FaultKind::InvertedRule
    );
    FaultRecord {
        id,
        family: kind.family().as_str().to_string(),
        kind: kind.as_str().to_string(),
        basis: basis.as_str().to_string(),
        citation: citation.to_string(),
        provision_id,
        official_url,
        words: words.to_string(),
        target_citation: target_citation.to_string(),
        target_id: target_id.to_string(),
        explanation,
        severity: severity.to_string(),
        source: act.citation.clone(),
        where_field: if subpath.is_empty() {
            unit_key.to_string()
        } else {
            format!("{unit_key}/{subpath}")
        },
        cause: cause.to_string(),
        shape: shape.to_string(),
        in_force,
        lean_decl: String::new(),
        lean_file: String::new(),
        screen_note: String::new(),
        featured,
        lean_evidence,
    }
}

// ============================================================================
// Family 1: reference (danglingRef, refToInactive, wrongReference)
// ============================================================================

fn check_reference_family(
    act: &Act,
    lookups: &HashMap<String, ActLookup<'_>>,
    manifest: &Manifest,
    out: &mut Vec<FaultRecord>,
) {
    for sec in &act.sections {
        if !sec.status.is_live() {
            continue;
        }
        check_refs_in_provision(
            act,
            &sec.unit_key,
            "",
            &sec.anchor,
            &sec.citation,
            &sec.text,
            &sec.refs,
            lookups,
            manifest,
            out,
        );
        for sub in &sec.subdivisions {
            if !sub.status.is_live() {
                continue;
            }
            check_refs_in_provision(
                act,
                &sec.unit_key,
                &sub.path,
                &sub.anchor,
                &sub.citation,
                &sub.text,
                &sub.refs,
                lookups,
                manifest,
                out,
            );
        }
    }
}

#[allow(clippy::too_many_arguments)]
fn check_refs_in_provision(
    act: &Act,
    src_unit: &str,
    src_subpath: &str,
    src_anchor: &str,
    src_citation: &str,
    src_text: &str,
    refs: &[RawRef],
    lookups: &HashMap<String, ActLookup<'_>>,
    manifest: &Manifest,
    out: &mut Vec<FaultRecord>,
) {
    // 1a. Check level slips in raw Czech citation wording (e.g. "písm. 1" or "odst. a)")
    check_level_slips(
        act,
        src_unit,
        src_subpath,
        src_anchor,
        src_citation,
        src_text,
        out,
    );

    let lower_text = src_text.to_lowercase();
    let is_historical_context = lower_text.contains("zrušuje se")
        || lower_text.contains("zrušují se")
        || lower_text.contains("ve znění zákona")
        || lower_text.contains("nabyl účinnosti")
        || lower_text.contains("podle dosavadních")
        || lower_text.contains("dřívějších předpisů")
        || lower_text.contains("před účinností tohoto zákona");

    for r in refs {
        let tgt_act_key = r.target_act_key();
        let is_same_act = tgt_act_key == act.key();

        // 1b. Self-reference check (wrongReference): provision cites itself by exact section+subpath
        if is_same_act
            && !r.target_unit.is_empty()
            && r.target_unit == src_unit
            && r.target_subpath == src_subpath
        {
            let w_low = r.words.to_lowercase();
            let is_heading_match = r.origin == crate::model::RefOrigin::Regex
                && src_subpath.is_empty()
                && src_text.trim_start().starts_with(r.words.trim());
            // Exclude legitimate reflexive pronouns ("tohoto odstavce", "tohoto paragrafu")
            // and regex matches on the section's own leading heading ("§ 1 ...").
            if !is_heading_match && !w_low.contains("tohoto") && !w_low.contains("této") {
                out.push(make_fault(
                    FaultKind::WrongReference,
                    Basis::Mechanical,
                    act,
                    src_unit,
                    src_subpath,
                    src_anchor,
                    src_citation,
                    &r.words,
                    src_citation,
                    &r.target_provision_id(),
                    format!(
                        "Provision {} cites itself explicitly via '{}'",
                        src_citation, r.words
                    ),
                    "medium",
                    "self-reference",
                    "self-ref",
                    true,
                    Some(LeanEvidence::CompilerNote {
                        msg: format!("self-reference '{}'", r.words),
                    }),
                ));
                continue;
            }
        }

        // 1c. Repealed external act in 006PravniAktMetadata.json.gz (refToInactive)
        // Skip repealed international treaties here; `hierarchy::check_hierarchy` reports them under `where = "international_treaty"`.
        if !is_same_act && !manifest.repealed_treaties.contains_key(&tgt_act_key) {
            if let Some(rep) = manifest.repealed_map.get(&tgt_act_key) {
                if !is_historical_context {
                    let when = rep
                        .repealed_on
                        .as_deref()
                        .or(rep.effective_to.as_deref())
                        .unwrap_or("unknown date");
                    out.push(make_fault(
                        FaultKind::RefToInactive,
                        Basis::Mechanical,
                        act,
                        src_unit,
                        src_subpath,
                        src_anchor,
                        src_citation,
                        &r.words,
                        &rep.citation,
                        &r.target_provision_id(),
                        format!(
                            "Active provision {} references repealed act {} (repealed/ended {})",
                            src_citation, rep.citation, when
                        ),
                        "high",
                        "repealed-target-act",
                        "cross-act",
                        true,
                        Some(LeanEvidence::CompilerNote {
                            msg: format!("target act {} repealed on {}", rep.citation, when),
                        }),
                    ));
                }
                continue;
            }
        }

        // 1d. Target act is in the loaded corpus -> verify section & subdivision existence & liveness!
        if let Some(tgt_lookup) = lookups.get(&tgt_act_key) {
            if r.target_unit.is_empty() {
                continue;
            }
            match tgt_lookup.find_section(&r.target_unit) {
                None => {
                    out.push(make_fault(
                        FaultKind::DanglingRef,
                        Basis::Proved,
                        act,
                        src_unit,
                        src_subpath,
                        src_anchor,
                        src_citation,
                        &r.words,
                        &format!("{} {}", r.target_unit, tgt_lookup.act.citation),
                        &r.target_provision_id(),
                        format!(
                            "Reference '{}' points to non-existent section {} in {}",
                            r.words, r.target_unit, tgt_lookup.act.citation
                        ),
                        "high",
                        "missing-section",
                        if is_same_act { "internal" } else { "cross-act" },
                        true,
                        Some(LeanEvidence::NotAmong {
                            target_act: tgt_act_key.clone(),
                            target_unit: r.target_unit.clone(),
                        }),
                    ));
                }
                Some(tgt_sec) => {
                    if !tgt_sec.status.is_live() {
                        out.push(make_fault(
                            FaultKind::RefToInactive,
                            Basis::Proved,
                            act,
                            src_unit,
                            src_subpath,
                            src_anchor,
                            src_citation,
                            &r.words,
                            &tgt_sec.citation,
                            &r.target_provision_id(),
                            format!(
                                "Reference '{}' points to inactive/repealed section {}",
                                r.words, tgt_sec.citation
                            ),
                            "high",
                            "inactive-section",
                            if is_same_act { "internal" } else { "cross-act" },
                            true,
                            Some(LeanEvidence::Inactive {
                                target_act: tgt_act_key.clone(),
                                target_unit: tgt_sec.unit_key.clone(),
                                target_subpath: String::new(),
                            }),
                        ));
                    } else if !r.target_subpath.is_empty() {
                        match tgt_sec
                            .subdivisions
                            .iter()
                            .find(|s| s.path == r.target_subpath)
                        {
                            None => {
                                // Check if it's a level slip (same leaf token exists at another depth)
                                let leaf = r.target_subpath.rsplit('/').next().unwrap_or("");
                                let alt = tgt_sec
                                    .subdivisions
                                    .iter()
                                    .find(|s| s.path.rsplit('/').next() == Some(leaf));
                                if let Some(alt_sub) = alt {
                                    out.push(make_fault(
                                        FaultKind::WrongReference,
                                        Basis::Proved,
                                        act,
                                        src_unit,
                                        src_subpath,
                                        src_anchor,
                                        src_citation,
                                        &r.words,
                                        &format!("{} ({})", tgt_sec.citation, r.target_subpath),
                                        &r.target_provision_id(),
                                        format!(
                                            "Reference '{}' cites subdivision '{}' which does not exist in {} (closest existing path: '{}')",
                                            r.words, r.target_subpath, tgt_sec.citation, alt_sub.path
                                        ),
                                        "medium",
                                        "level-slip",
                                        "subdivision",
                                        true,
                                        Some(LeanEvidence::Missing {
                                            target_act: tgt_act_key.clone(),
                                            target_unit: tgt_sec.unit_key.clone(),
                                            target_subpath: r.target_subpath.clone(),
                                        }),
                                    ));
                                } else {
                                    out.push(make_fault(
                                        FaultKind::DanglingRef,
                                        Basis::Proved,
                                        act,
                                        src_unit,
                                        src_subpath,
                                        src_anchor,
                                        src_citation,
                                        &r.words,
                                        &format!("{} ({})", tgt_sec.citation, r.target_subpath),
                                        &r.target_provision_id(),
                                        format!(
                                            "Reference '{}' points to non-existent subdivision '{}' of {}",
                                            r.words, r.target_subpath, tgt_sec.citation
                                        ),
                                        "high",
                                        "missing-subdivision",
                                        if is_same_act { "internal" } else { "cross-act" },
                                        true,
                                        Some(LeanEvidence::Missing {
                                            target_act: tgt_act_key.clone(),
                                            target_unit: tgt_sec.unit_key.clone(),
                                            target_subpath: r.target_subpath.clone(),
                                        }),
                                    ));
                                }
                            }
                            Some(tgt_sub) if !tgt_sub.status.is_live() => {
                                out.push(make_fault(
                                    FaultKind::RefToInactive,
                                    Basis::Proved,
                                    act,
                                    src_unit,
                                    src_subpath,
                                    src_anchor,
                                    src_citation,
                                    &r.words,
                                    &tgt_sub.citation,
                                    &r.target_provision_id(),
                                    format!(
                                        "Reference '{}' points to inactive subdivision {}",
                                        r.words, tgt_sub.citation
                                    ),
                                    "high",
                                    "inactive-subdivision",
                                    if is_same_act { "internal" } else { "cross-act" },
                                    true,
                                    Some(LeanEvidence::Inactive {
                                        target_act: tgt_act_key.clone(),
                                        target_unit: tgt_sec.unit_key.clone(),
                                        target_subpath: tgt_sub.path.clone(),
                                    }),
                                ));
                            }
                            Some(_) => {}
                        }
                    }
                }
            }
        }
    }
}

fn check_level_slips(
    act: &Act,
    unit_key: &str,
    subpath: &str,
    anchor: &str,
    citation: &str,
    text: &str,
    out: &mut Vec<FaultRecord>,
) {
    static SLIP_RE: OnceLock<Regex> = OnceLock::new();
    // "písm. 1" (digit where letter expected) or "odst. a)" (letter where digit expected)
    let re =
        SLIP_RE.get_or_init(|| Regex::new(r"(?i)\b(písm\.\s*\d+\b|odst\.\s*[a-z]\))").unwrap());
    for cap in re.captures_iter(text) {
        let words = cap[1].trim();
        out.push(make_fault(
            FaultKind::WrongReference,
            Basis::Mechanical,
            act,
            unit_key,
            subpath,
            anchor,
            citation,
            words,
            "",
            "",
            format!("Likely subdivision level slip in {}: '{}'", citation, words),
            "medium",
            "level-slip",
            "citation-level",
            true,
            Some(LeanEvidence::CompilerNote {
                msg: format!("level slip '{}'", words),
            }),
        ));
    }
}

// ============================================================================
// Family 2: numbering (duplicateDesignation, designationGap)
// ============================================================================

fn check_numbering_family(act: &Act, out: &mut Vec<FaultRecord>) {
    // 2a. Duplicate section designations within the same scope (norma vs prilohy)
    let mut seen_sec: HashMap<(&str, bool), usize> = HashMap::new();
    for sec in &act.sections {
        let entry = seen_sec
            .entry((sec.unit_key.as_str(), sec.in_annex))
            .or_insert(0);
        *entry += 1;
        if *entry == 2 {
            out.push(make_fault(
                FaultKind::DuplicateDesignation,
                Basis::Mechanical,
                act,
                &sec.unit_key,
                "",
                &sec.anchor,
                &sec.citation,
                &sec.designation,
                "",
                "",
                format!(
                    "Duplicate section designation {} in {}",
                    sec.designation, act.citation
                ),
                "high",
                "duplicate-section",
                "section",
                sec.status.is_live(),
                Some(LeanEvidence::CompilerNote {
                    msg: format!("duplicate section {} in {}", sec.designation, act.citation),
                }),
            ));
        }

        // 2b. Duplicate subdivision paths inside a section
        let mut seen_sub: HashMap<&str, usize> = HashMap::new();
        for sub in &sec.subdivisions {
            let cnt = seen_sub.entry(sub.path.as_str()).or_insert(0);
            *cnt += 1;
            if *cnt == 2 {
                out.push(make_fault(
                    FaultKind::DuplicateDesignation,
                    Basis::Proved,
                    act,
                    &sec.unit_key,
                    &sub.path,
                    &sub.anchor,
                    &sub.citation,
                    &sub.designation,
                    "",
                    "",
                    format!("Duplicate subdivision '{}' in {}", sub.path, sec.citation),
                    "high",
                    "duplicate-subdivision",
                    "subdivision",
                    sub.status.is_live(),
                    Some(LeanEvidence::Duplicate {
                        subpath: sub.path.clone(),
                    }),
                ));
            }
        }

        // 2c. Numbering gaps in direct numbered paragraphs `(1), (2), (4)` inside a section
        let mut top_nums: Vec<(u32, &str, &str)> = Vec::new();
        for sub in &sec.subdivisions {
            if !sub.path.contains('/') {
                if let Ok(n) = sub.path.parse::<u32>() {
                    top_nums.push((n, sub.anchor.as_str(), sub.citation.as_str()));
                }
            }
        }
        top_nums.sort_by_key(|(n, _, _)| *n);
        top_nums.dedup_by_key(|(n, _, _)| *n);
        for win in top_nums.windows(2) {
            let (prev, _, _) = win[0];
            let (next, anchor, cite) = win[1];
            if next > prev + 1 && next - prev <= 5 {
                let missing = prev + 1;
                out.push(make_fault(
                    FaultKind::DesignationGap,
                    Basis::Proved,
                    act,
                    &sec.unit_key,
                    &next.to_string(),
                    anchor,
                    cite,
                    &format!("({prev}) .. ({next})"),
                    "",
                    "",
                    format!(
                        "Missing paragraph ({missing}) between ({prev}) and ({next}) in {}",
                        sec.citation
                    ),
                    "low",
                    "numbering-gap",
                    "paragraph",
                    sec.status.is_live(),
                    Some(LeanEvidence::Gap {
                        prev: prev.to_string(),
                        skipped: missing.to_string(),
                        next: next.to_string(),
                    }),
                ));
            }
        }
    }

    // 2d. Section numbering gaps (`§ 1, § 2, § 4`) among pure numeric sections in norma
    let mut norma_nums: Vec<(u32, &Section)> = act
        .sections
        .iter()
        .filter(|s| !s.in_annex && !s.is_article)
        .filter_map(|s| s.num.parse::<u32>().ok().map(|n| (n, s)))
        .collect();
    norma_nums.sort_by_key(|(n, _)| *n);
    norma_nums.dedup_by_key(|(n, _)| *n);
    for win in norma_nums.windows(2) {
        let (prev, _) = win[0];
        let (next, sec_next) = win[1];
        if next > prev + 1 && next - prev <= 3 {
            let missing = prev + 1;
            out.push(make_fault(
                FaultKind::DesignationGap,
                Basis::Proved,
                act,
                &sec_next.unit_key,
                "",
                &sec_next.anchor,
                &sec_next.citation,
                &format!("§ {prev} .. § {next}"),
                "",
                "",
                format!(
                    "Missing section § {missing} between § {prev} and § {next} in {}",
                    act.citation
                ),
                "low",
                "numbering-gap",
                "section",
                sec_next.status.is_live(),
                Some(LeanEvidence::NotAmong {
                    target_act: act.key(),
                    target_unit: format!("s{missing}"),
                }),
            ));
        }
    }
}

// ============================================================================
// Family 3: wording (punctuation, extraWord, figureSlip)
// ============================================================================

fn check_wording_family(act: &Act, out: &mut Vec<FaultRecord>) {
    for sec in &act.sections {
        if !sec.status.is_live() {
            continue;
        }
        check_wording_text(
            act,
            &sec.unit_key,
            "",
            &sec.anchor,
            &sec.citation,
            &sec.text,
            out,
        );
        for sub in &sec.subdivisions {
            if !sub.status.is_live() {
                continue;
            }
            check_wording_text(
                act,
                &sec.unit_key,
                &sub.path,
                &sub.anchor,
                &sub.citation,
                &sub.text,
                out,
            );
        }
    }
}

/// Exact Rust mirror of `CzLaw.Kernel.Words.unbalancedParens`.
pub fn lean_unbalanced_parens(s: &str) -> bool {
    let mut quote: Option<char> = None;
    let mut depth: usize = 0;
    for c in s.chars() {
        if let Some(end_q) = quote {
            if c == end_q {
                quote = None;
            }
        } else if c == '„' {
            quote = Some('“');
        } else if c == '“' {
            quote = Some('”');
        } else if c == '"' {
            quote = Some('"');
        } else if c == '(' {
            depth += 1;
        } else if c == ')' {
            if depth == 0 {
                return true;
            }
            depth -= 1;
        }
    }
    depth != 0
}

fn check_wording_text(
    act: &Act,
    unit_key: &str,
    subpath: &str,
    anchor: &str,
    citation: &str,
    text: &str,
    out: &mut Vec<FaultRecord>,
) {
    if text.trim().is_empty() {
        return;
    }

    // Strip leading list designation such as `a) `, `b) `, `1) `, `aa) ` so it doesn't trigger false unbalanced `)`
    static LEAD_DESIG_RE: OnceLock<Regex> = OnceLock::new();
    let lead_re =
        LEAD_DESIG_RE.get_or_init(|| Regex::new(r"^\s*(?:[a-z]{1,2}\)|\d{1,3}\))\s*").unwrap());
    let body = lead_re.replace(text, "");

    // Mask inline Czech letter/number list syntax such as `písm. a)`, `písm. a) až c)`, `a), b) a c)`, `bodu 1)`
    static PISM_RE: OnceLock<Regex> = OnceLock::new();
    let pism_re = PISM_RE.get_or_init(|| {
        Regex::new(r"(?i)(?:\b(?:písm\.|písmen[aeyu]?|písmeno|písmenem|bod[uey]?|odst\.)\s+|[a-z]\)\s*(?:,|a|až|nebo|či)\s+)[a-z]{1,2}\)").unwrap()
    });
    let mut parens_body = body.to_string();
    for _ in 0..4 {
        let next = pism_re.replace_all(&parens_body, " ").to_string();
        if next == parens_body {
            break;
        }
        parens_body = next;
    }
    // Also mask standalone Czech letter list items like ` a),` or ` c) ` or ` a)` at end
    static STANDALONE_PISM_RE: OnceLock<Regex> = OnceLock::new();
    let standalone_re = STANDALONE_PISM_RE.get_or_init(|| {
        Regex::new(r"(?:^|[\s,])(?:[a-z]{1,2}\)|[1-9]\d?\))(?:[\s,.;:]|$)").unwrap()
    });
    for _ in 0..4 {
        let next = standalone_re.replace_all(&parens_body, " ").to_string();
        if next == parens_body {
            break;
        }
        parens_body = next;
    }

    // 3a. Unbalanced parentheses (kernel-provable via Evidence.parens when Lean's unbalancedParens agrees!)
    if lean_unbalanced_parens(&parens_body) {
        // Use full text when short enough for fast Lean kernel reduction, else fall back to Mechanical
        let char_len = text.chars().count();
        let (excerpt, basis, evidence) = if char_len <= 320 && lean_unbalanced_parens(text) {
            (text.to_string(), Basis::Proved, LeanEvidence::Parens)
        } else {
            let ex: String = text.chars().take(180).collect();
            (
                ex,
                Basis::Mechanical,
                LeanEvidence::CompilerNote {
                    msg: format!("unbalanced parentheses in {}", citation),
                },
            )
        };
        out.push(make_fault(
            FaultKind::Punctuation,
            basis,
            act,
            unit_key,
            subpath,
            anchor,
            citation,
            &excerpt,
            "",
            "",
            format!("Unbalanced parentheses in {}", citation),
            "low",
            "unbalanced-parens",
            "punctuation",
            true,
            Some(evidence),
        ));
    }

    // 3b. Unbalanced Czech quotation marks „...“
    let open_q = body.chars().filter(|&c| c == '„').count();
    let close_q = body.chars().filter(|&c| c == '“').count();
    if open_q != close_q {
        let excerpt: String = text.chars().take(180).collect();
        out.push(make_fault(
            FaultKind::Punctuation,
            Basis::Mechanical,
            act,
            unit_key,
            subpath,
            anchor,
            citation,
            &excerpt,
            "",
            "",
            format!(
                "Unbalanced Czech quotation marks in {} (opening „ = {}, closing “ = {})",
                citation, open_q, close_q
            ),
            "low",
            "unbalanced-quotes",
            "punctuation",
            true,
            Some(LeanEvidence::CompilerNote {
                msg: format!("unbalanced Czech quotes ({open_q} vs {close_q})"),
            }),
        ));
    }

    // 3c. Repeated adjacent words (extraWord)
    // Rust regex doesn't support backreferences, so tokenize Unicode letter words sequentially.
    static WORD_RE: OnceLock<Regex> = OnceLock::new();
    let word_re = WORD_RE.get_or_init(|| Regex::new(r"\p{L}{2,}").unwrap());
    let matches: Vec<regex::Match<'_>> = word_re.find_iter(text).collect();
    for win in matches.windows(2) {
        let a = win[0];
        let b = win[1];
        let between = &text[a.end()..b.start()];
        if !between.is_empty() && between.chars().all(|c| c.is_whitespace()) {
            let wa = a.as_str().to_lowercase();
            let wb = b.as_str().to_lowercase();
            if wa == wb && !matches!(wa.as_str(), "iii" | "ii") {
                let phrase = &text[a.start()..b.end()];
                out.push(make_fault(
                    FaultKind::ExtraWord,
                    Basis::Mechanical,
                    act,
                    unit_key,
                    subpath,
                    anchor,
                    citation,
                    phrase,
                    "",
                    "",
                    format!("Repeated adjacent word '{}' in {}", phrase, citation),
                    "low",
                    "repeated-word",
                    "wording",
                    true,
                    Some(LeanEvidence::CompilerNote {
                        msg: format!("repeated word '{}'", phrase),
                    }),
                ));
            }
        }
    }

    // 3d. Figure slip: spelled-out Czech number immediately followed by mismatched numeral in parentheses
    static FIG_RE: OnceLock<Regex> = OnceLock::new();
    let fig_re = FIG_RE.get_or_init(|| {
        Regex::new(r"(?i)\b(jeden|jedna|jedno|dva|dvě|tři|čtyři|pět|šest|sedm|osm|devět|deset|dvanáct|patnáct|dvacet|třicet)\s*\((\d+)\)").unwrap()
    });
    for cap in fig_re.captures_iter(text) {
        let word_num = cap[1].to_lowercase();
        let expected: Option<u32> = match word_num.as_str() {
            "jeden" | "jedna" | "jedno" => Some(1),
            "dva" | "dvě" => Some(2),
            "tři" => Some(3),
            "čtyři" => Some(4),
            "pět" => Some(5),
            "šest" => Some(6),
            "sedm" => Some(7),
            "osm" => Some(8),
            "devět" => Some(9),
            "deset" => Some(10),
            "dvanáct" => Some(12),
            "patnáct" => Some(15),
            "dvacet" => Some(20),
            "třicet" => Some(30),
            _ => None,
        };
        if let (Some(exp), Ok(actual)) = (expected, cap[2].parse::<u32>()) {
            if exp != actual {
                let words = cap.get(0).unwrap().as_str();
                out.push(make_fault(
                    FaultKind::FigureSlip,
                    Basis::Mechanical,
                    act,
                    unit_key,
                    subpath,
                    anchor,
                    citation,
                    words,
                    "",
                    "",
                    format!(
                        "Spelled-out number '{}' disagrees with parenthetical numeral ({}) in {}",
                        &cap[1], actual, citation
                    ),
                    "high",
                    "number-mismatch",
                    "figure",
                    true,
                    Some(LeanEvidence::CompilerNote {
                        msg: format!("figure slip '{}'", words),
                    }),
                ));
            }
        }
    }
}

// ============================================================================
// Family 4: logic (circular, conflictingDefinition, impossibleRule, contradiction, invertedRule)
// ============================================================================

fn check_logic_family(act: &Act, out: &mut Vec<FaultRecord>) {
    // 4a. Circular legislative definitions `(dále jen „X“)`
    // Build directed graph: term A -> term B if A's defining clause mentions B (and B != A)
    let mut def_by_norm: BTreeMap<&str, Vec<&crate::model::DefinedTerm>> = BTreeMap::new();
    for dt in &act.defined_terms {
        def_by_norm
            .entry(dt.term_normalized.as_str())
            .or_default()
            .push(dt);
    }

    // Conflicting definitions: same term defined unscoped in 2+ different provisions with materially different clauses
    for (norm, defs) in &def_by_norm {
        let unscoped: Vec<_> = defs.iter().filter(|d| !d.scoped).collect();
        if unscoped.len() >= 2 {
            let first = unscoped[0];
            for other in unscoped.iter().skip(1) {
                if first.section_unit == other.section_unit && first.subpath == other.subpath {
                    continue;
                }
                let a_norm = normalize_clause(&first.defining_clause, norm);
                let b_norm = normalize_clause(&other.defining_clause, norm);
                if !a_norm.is_empty()
                    && !b_norm.is_empty()
                    && jaccard_words(&a_norm, &b_norm) < 0.35
                {
                    let other_id = canonical_provision_id(
                        &act.collection,
                        act.year,
                        &act.number,
                        &other.section_unit,
                        &other.subpath,
                    );
                    out.push(make_fault(
                        FaultKind::ConflictingDefinition,
                        Basis::Reading,
                        act,
                        &first.section_unit,
                        &first.subpath,
                        &first.anchor,
                        &first.citation,
                        &format!("(dále jen „{}“)", first.term),
                        &other.citation,
                        &other_id,
                        format!(
                            "Term „{}“ is defined inconsistently in {} and {} without scope qualification",
                            first.term, first.citation, other.citation
                        ),
                        "high",
                        "conflicting-definition",
                        "definition",
                        true,
                        Some(LeanEvidence::Overlap {
                            other_act: act.key(),
                            other_unit: other.section_unit.clone(),
                            other_subpath: other.subpath.clone(),
                            msg: format!("conflicting definition of '{}'", first.term),
                        }),
                    ));
                    break;
                }
            }
        }
    }

    // Circularity check on `(dále jen „X“)` graph
    let terms: Vec<&str> = def_by_norm.keys().copied().collect();
    let mut edges: HashMap<&str, Vec<&str>> = HashMap::new();
    for &t in &terms {
        let first = def_by_norm[t][0];
        let clause_before_paren = first
            .defining_clause
            .split("(dále jen")
            .next()
            .unwrap_or("")
            .to_lowercase();
        let mut deps = Vec::new();
        for &other in &terms {
            if other.len() < 4 {
                continue;
            }
            if clause_before_paren.contains(other) {
                if other == t {
                    // Direct self-circular definition
                    out.push(make_fault(
                        FaultKind::Circular,
                        Basis::Reading,
                        act,
                        &first.section_unit,
                        &first.subpath,
                        &first.anchor,
                        &first.citation,
                        &first.defining_clause,
                        &first.citation,
                        &canonical_provision_id(
                            &act.collection,
                            act.year,
                            &act.number,
                            &first.section_unit,
                            &first.subpath,
                        ),
                        format!(
                            "Circular self-definition of term „{}“ in {}",
                            first.term, first.citation
                        ),
                        "high",
                        "circular-definition",
                        "definition",
                        true,
                        Some(LeanEvidence::Reading {
                            msg: format!("circular definition of '{}'", first.term),
                        }),
                    ));
                } else {
                    deps.push(other);
                }
            }
        }
        edges.insert(t, deps);
    }

    // Detect 2-cycles (A -> B -> A)
    let mut reported_pairs: HashSet<(&str, &str)> = HashSet::new();
    for (&a, a_deps) in &edges {
        for &b in a_deps {
            if let Some(b_deps) = edges.get(b) {
                if b_deps.contains(&a) {
                    let pair = if a < b { (a, b) } else { (b, a) };
                    if reported_pairs.insert(pair) {
                        let da = def_by_norm[a][0];
                        let db = def_by_norm[b][0];
                        let db_id = canonical_provision_id(
                            &act.collection,
                            act.year,
                            &act.number,
                            &db.section_unit,
                            &db.subpath,
                        );
                        out.push(make_fault(
                            FaultKind::Circular,
                            Basis::Reading,
                            act,
                            &da.section_unit,
                            &da.subpath,
                            &da.anchor,
                            &da.citation,
                            &da.defining_clause,
                            &db.citation,
                            &db_id,
                            format!(
                                "Mutually circular definitions between „{}“ ({}) and „{}“ ({})",
                                da.term, da.citation, db.term, db.citation
                            ),
                            "high",
                            "circular-definition",
                            "definition",
                            true,
                            Some(LeanEvidence::Reading {
                                msg: format!("mutual cycle '{}' <-> '{}'", da.term, db.term),
                            }),
                        ));
                    }
                }
            }
        }
    }

    // 4b. Provision-level logic checks: impossibleRule, invertedRule, contradiction
    for sec in &act.sections {
        if !sec.status.is_live() {
            continue;
        }
        check_logic_text(
            act,
            &sec.unit_key,
            "",
            &sec.anchor,
            &sec.citation,
            &sec.text,
            out,
        );
        for sub in &sec.subdivisions {
            if !sub.status.is_live() {
                continue;
            }
            check_logic_text(
                act,
                &sec.unit_key,
                &sub.path,
                &sub.anchor,
                &sub.citation,
                &sub.text,
                out,
            );
        }
    }
}

fn check_logic_text(
    act: &Act,
    unit_key: &str,
    subpath: &str,
    anchor: &str,
    citation: &str,
    text: &str,
    out: &mut Vec<FaultRecord>,
) {
    // Impossible numeric range: `nejméně X ... nejvýše Y` with X > Y
    static MIN_MAX_RE: OnceLock<Regex> = OnceLock::new();
    let mm_re = MIN_MAX_RE.get_or_init(|| {
        Regex::new(r"(?i)\bnejméně\s+(\d+)\b[^.;]{0,40}\bnejvýše\s+(\d+)\b").unwrap()
    });
    for cap in mm_re.captures_iter(text) {
        if let (Ok(min_v), Ok(max_v)) = (cap[1].parse::<u64>(), cap[2].parse::<u64>()) {
            if min_v > max_v {
                let words = cap.get(0).unwrap().as_str();
                out.push(make_fault(
                    FaultKind::ImpossibleRule,
                    Basis::Reading,
                    act,
                    unit_key,
                    subpath,
                    anchor,
                    citation,
                    words,
                    "",
                    "",
                    format!(
                        "Impossible numeric bounds in {}: minimum ({min_v}) exceeds maximum ({max_v})",
                        citation
                    ),
                    "high",
                    "impossible-bounds",
                    "logic",
                    true,
                    Some(LeanEvidence::Reading {
                        msg: format!("impossible bounds {min_v} > {max_v}"),
                    }),
                ));
            }
        }
    }

    // Inverted strict range: `více než X a méně než Y` with X >= Y
    static INV_RE: OnceLock<Regex> = OnceLock::new();
    let inv_re = INV_RE.get_or_init(|| {
        Regex::new(r"(?i)\bvíce než\s+(\d+)\b[^.;]{0,30}\ba\s+(?:zároveň\s+)?méně než\s+(\d+)\b")
            .unwrap()
    });
    for cap in inv_re.captures_iter(text) {
        if let (Ok(lo), Ok(hi)) = (cap[1].parse::<u64>(), cap[2].parse::<u64>()) {
            if lo >= hi {
                let words = cap.get(0).unwrap().as_str();
                out.push(make_fault(
                    FaultKind::InvertedRule,
                    Basis::Reading,
                    act,
                    unit_key,
                    subpath,
                    anchor,
                    citation,
                    words,
                    "",
                    "",
                    format!(
                        "Inverted threshold in {}: requires > {lo} and < {hi}",
                        citation
                    ),
                    "high",
                    "inverted-threshold",
                    "logic",
                    true,
                    Some(LeanEvidence::Reading {
                        msg: format!("inverted range >{lo} and <{hi}"),
                    }),
                ));
            }
        }
    }

    // Direct intra-clause contradiction: unconditional prohibition + duty on the same verb without exception marker
    static CONTRA_RE: OnceLock<Regex> = OnceLock::new();
    let contra_re = CONTRA_RE.get_or_init(|| {
        Regex::new(r"(?i)\bnesmí\s+(\p{L}{4,})\b[^.]{0,80}\b(?:je povinen|musí)\s+(\p{L}{4,})\b")
            .unwrap()
    });
    let lower = text.to_lowercase();
    let has_exception = lower.contains("pokud")
        || lower.contains("nestanoví-li")
        || lower.contains("s výjimkou")
        || lower.contains("ledaže")
        || lower.contains("jinak");
    if !has_exception {
        for cap in contra_re.captures_iter(text) {
            if cap[1].to_lowercase() == cap[2].to_lowercase() {
                let words = cap.get(0).unwrap().as_str();
                out.push(make_fault(
                    FaultKind::Contradiction,
                    Basis::Reading,
                    act,
                    unit_key,
                    subpath,
                    anchor,
                    citation,
                    words,
                    "",
                    "",
                    format!(
                        "Direct deontic contradiction in {} on verb '{}'",
                        citation, &cap[1]
                    ),
                    "high",
                    "deontic-contradiction",
                    "logic",
                    true,
                    Some(LeanEvidence::Reading {
                        msg: format!("contradiction on verb '{}'", &cap[1]),
                    }),
                ));
            }
        }
    }
}

fn normalize_clause(clause: &str, term_norm: &str) -> String {
    let before = clause
        .split("(dále jen")
        .next()
        .unwrap_or(clause)
        .to_lowercase();
    before.replace(term_norm, "")
}

fn jaccard_words(a: &str, b: &str) -> f64 {
    let sa: HashSet<&str> = a.split_whitespace().filter(|w| w.len() >= 4).collect();
    let sb: HashSet<&str> = b.split_whitespace().filter(|w| w.len() >= 4).collect();
    if sa.is_empty() || sb.is_empty() {
        return 1.0;
    }
    let inter = sa.intersection(&sb).count() as f64;
    let union = sa.union(&sb).count() as f64;
    inter / union
}

// ============================================================================
// Family 5: outdated (expired, staleName)
// ============================================================================

fn check_outdated_family(act: &Act, out: &mut Vec<FaultRecord>) {
    for sec in &act.sections {
        if !sec.status.is_live() {
            continue;
        }
        check_outdated_text(
            act,
            &sec.unit_key,
            "",
            &sec.anchor,
            &sec.citation,
            &sec.text,
            out,
        );
        for sub in &sec.subdivisions {
            if !sub.status.is_live() {
                continue;
            }
            check_outdated_text(
                act,
                &sec.unit_key,
                &sub.path,
                &sub.anchor,
                &sub.citation,
                &sub.text,
                out,
            );
        }
    }
}

fn check_outdated_text(
    act: &Act,
    unit_key: &str,
    subpath: &str,
    anchor: &str,
    citation: &str,
    text: &str,
    out: &mut Vec<FaultRecord>,
) {
    // 5a. Expired statutory deadlines (years 1993..=2024 worded as live obligations)
    static EXP_RE: OnceLock<Regex> = OnceLock::new();
    let exp_re = EXP_RE.get_or_init(|| {
        Regex::new(
            r"(?i)\b(?:nejpozději\s+)?do\s+(\d{1,2}\.\s*(?:\d{1,2}\.|ledna|února|března|dubna|května|června|července|srpna|září|října|listopadu|prosince)\s*(199[3-9]|20[01]\d|202[0-4]))\b",
        )
        .unwrap()
    });
    let lower = text.to_lowercase();
    let live_obligation = lower.contains("je povinen")
        || lower.contains("jsou povinni")
        || lower.contains("předloží")
        || lower.contains("vyhlásí")
        || lower.contains("zajistí")
        || lower.contains("podá")
        || lower.contains("provede");
    let historical_lookback = lower.contains("před dnem")
        || lower.contains("za zdaňovací období")
        || lower.contains("narozen")
        || lower.contains("vznikl")
        || lower.contains("nabyl")
        || lower.contains("uzavřen");

    if live_obligation && !historical_lookback {
        if let Some(cap) = exp_re.captures(text) {
            let words = cap.get(0).unwrap().as_str();
            let year = &cap[2];
            out.push(make_fault(
                FaultKind::Expired,
                Basis::Mechanical,
                act,
                unit_key,
                subpath,
                anchor,
                citation,
                words,
                "",
                "",
                format!(
                    "Live obligation in {} carries a past deadline ({}, year {})",
                    citation, words, year
                ),
                "medium",
                "expired-deadline",
                "temporal",
                true,
                Some(LeanEvidence::CompilerNote {
                    msg: format!("expired deadline '{}'", words),
                }),
            ));
        }
    }

    // 5b. Stale institutional / currency names in currently in-force text
    static STALE_PATTERNS: OnceLock<Vec<(Regex, &'static str, &'static str)>> = OnceLock::new();
    let patterns = STALE_PATTERNS.get_or_init(|| {
        vec![
            (
                Regex::new(r"\bKčs\b").unwrap(),
                "Kčs",
                "Czechoslovak koruna (Kčs) ceased to exist in February 1993",
            ),
            (
                Regex::new(r"\bČSFR\b").unwrap(),
                "ČSFR",
                "Czech and Slovak Federative Republic (ČSFR) dissolved on 31 Dec 1992",
            ),
            (
                Regex::new(r"(?i)\bFederální(?:ho|mu|m)?\s+shromáždění\b").unwrap(),
                "Federální shromáždění",
                "Federal Assembly (Federální shromáždění) dissolved on 31 Dec 1992",
            ),
            (
                Regex::new(r"(?i)\bČesk(?:á|é|ou)\s+národní\s+rad(?:a|y|ě|u|ou)\b").unwrap(),
                "Česká národní rada",
                "Czech National Council (Česká národní rada) was replaced by the Parliament of the Czech Republic on 1 Jan 1993",
            ),
            (
                Regex::new(r"(?i)\bokresní(?:ho|mu|m|ch|mi)?\s+úřad(?:u|y|ů|ům|ech)?\b").unwrap(),
                "okresní úřad",
                "District offices (okresní úřady) were abolished on 31 Dec 2002 (Act No. 320/2002 Sb.)",
            ),
            (
                Regex::new(r"(?i)\bMinisterstv(?:o|a|u|em)\s+informatiky\b").unwrap(),
                "Ministerstvo informatiky",
                "Ministry of Informatics (Ministerstvo informatiky) was abolished on 1 Jun 2007",
            ),
        ]
    });

    for (re, label, reason) in patterns {
        if let Some(m) = re.find(text) {
            // Exclude historical enactment citations for Česká národní rada (e.g. "zákona České národní rady č. ...")
            if *label == "Česká národní rada" {
                let start = crate::parse::floor_char_boundary(text, m.start().saturating_sub(30));
                let before = text[start..m.start()].to_lowercase();
                if before.contains("zákona") || before.contains("usnesení") {
                    continue;
                }
            }
            let words = m.as_str();
            out.push(make_fault(
                FaultKind::StaleName,
                Basis::Mechanical,
                act,
                unit_key,
                subpath,
                anchor,
                citation,
                words,
                "",
                "",
                format!(
                    "Obsolete name '{}' still appears in active provision {}: {}",
                    words, citation, reason
                ),
                "medium",
                "stale-name",
                "outdated",
                true,
                Some(LeanEvidence::CompilerNote {
                    msg: format!("stale name '{}'", words),
                }),
            ));
        }
    }
}
