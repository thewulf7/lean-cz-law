use crate::model::{
    canonical_provision_id, e_sbirka_url, fault_id_hash, Act, Basis, FaultKind, FaultRecord,
    LeanEvidence, Manifest, RawRef,
};
use crate::parse::{ceil_char_boundary, floor_char_boundary};
use regex::Regex;
use std::collections::{HashMap, HashSet};
use std::sync::OnceLock;

const SCREEN_NOTE_DOCTRINAL: &str =
    "Normativní kolize vyžaduje právně-doktrinální přezkum a posouzení proporcionality.";

const MAX_TENSION_PER_RULE_PER_ACT: usize = 3;

struct SupersededEuRule {
    /// Human label of the repealed directive/regulation
    old_label: &'static str,
    /// Case-insensitive regex matching the repealed directive/regulation number or CELEX code
    pattern: &'static str,
    /// Superseding EU instrument citation
    replacement_citation: &'static str,
    /// EUR-Lex CELEX URL of the superseding EU act
    replacement_url: &'static str,
}

const SUPERSEDED_EU_RULES: &[SupersededEuRule] = &[
    SupersededEuRule {
        old_label: "Směrnice 95/46/ES",
        pattern: r"(?i)(?:\b95/46/(?:ES|EC)\b|31995L0046)",
        replacement_citation: "Nařízení (EU) 2016/679 (GDPR)",
        replacement_url: "https://eur-lex.europa.eu/legal-content/CS/TXT/?uri=CELEX:32016R0679",
    },
    SupersededEuRule {
        old_label: "Směrnice 2004/18/ES",
        pattern: r"(?i)(?:\b2004/18/(?:ES|EC)\b|32004L0018)",
        replacement_citation: "Směrnice 2014/24/EU",
        replacement_url: "https://eur-lex.europa.eu/legal-content/CS/TXT/?uri=CELEX:32014L0024",
    },
    SupersededEuRule {
        old_label: "Směrnice 2004/17/ES",
        pattern: r"(?i)(?:\b2004/17/(?:ES|EC)\b|32004L0017)",
        replacement_citation: "Směrnice 2014/25/EU",
        replacement_url: "https://eur-lex.europa.eu/legal-content/CS/TXT/?uri=CELEX:32014L0025",
    },
    SupersededEuRule {
        old_label: "Směrnice 2002/19–22/ES",
        pattern: r"(?i)(?:\b2002/(?:19|20|21|22)/(?:ES|EC)\b|32002L00(?:19|20|21|22))",
        replacement_citation: "Směrnice (EU) 2018/1972 (EECC)",
        replacement_url: "https://eur-lex.europa.eu/legal-content/CS/TXT/?uri=CELEX:32018L1972",
    },
    SupersededEuRule {
        old_label: "Směrnice 77/388/EHS",
        pattern: r"(?i)(?:\b77/388/(?:EHS|EEC)\b|31977L0388)",
        replacement_citation: "Směrnice 2006/112/ES (DPH)",
        replacement_url: "https://eur-lex.europa.eu/legal-content/CS/TXT/?uri=CELEX:32006L0112",
    },
    SupersededEuRule {
        old_label: "Směrnice 2006/48/ES / 2006/49/ES",
        pattern: r"(?i)(?:\b2006/(?:48|49)/(?:ES|EC)\b|32006L00(?:48|49))",
        replacement_citation: "Nařízení (EU) č. 575/2013 (CRR) / Směrnice 2013/36/EU (CRD IV)",
        replacement_url: "https://eur-lex.europa.eu/legal-content/CS/TXT/?uri=CELEX:32013R0575",
    },
    SupersededEuRule {
        old_label: "Směrnice 98/34/ES",
        pattern: r"(?i)(?:\b98/34/(?:ES|EC)\b|31998L0034)",
        replacement_citation: "Směrnice (EU) 2015/1535",
        replacement_url: "https://eur-lex.europa.eu/legal-content/CS/TXT/?uri=CELEX:32015L1535",
    },
    SupersededEuRule {
        old_label: "Směrnice 1999/93/ES",
        pattern: r"(?i)(?:\b1999/93/(?:ES|EC)\b|31999L0093)",
        replacement_citation: "Nařízení (EU) č. 910/2014 (eIDAS)",
        replacement_url: "https://eur-lex.europa.eu/legal-content/CS/TXT/?uri=CELEX:32014R0910",
    },
    SupersededEuRule {
        old_label: "Směrnice 2000/35/ES",
        pattern: r"(?i)(?:\b2000/35/(?:ES|EC)\b|32000L0035)",
        replacement_citation: "Směrnice 2011/7/EU",
        replacement_url: "https://eur-lex.europa.eu/legal-content/CS/TXT/?uri=CELEX:32011L0007",
    },
    SupersededEuRule {
        old_label: "Směrnice 1999/44/ES",
        pattern: r"(?i)(?:\b1999/44/(?:ES|EC)\b|31999L0044)",
        replacement_citation: "Směrnice (EU) 2019/771",
        replacement_url: "https://eur-lex.europa.eu/legal-content/CS/TXT/?uri=CELEX:32019L0771",
    },
    SupersededEuRule {
        old_label: "Směrnice 93/42/EHS",
        pattern: r"(?i)(?:\b93/42/(?:EHS|EEC)\b|31993L0042)",
        replacement_citation: "Nařízení (EU) 2017/745 (MDR)",
        replacement_url: "https://eur-lex.europa.eu/legal-content/CS/TXT/?uri=CELEX:32017R0745",
    },
    SupersededEuRule {
        old_label: "Směrnice 2005/60/ES",
        pattern: r"(?i)(?:\b2005/60/(?:ES|EC)\b|32005L0060)",
        replacement_citation: "Směrnice (EU) 2015/849 (AMLD4)",
        replacement_url: "https://eur-lex.europa.eu/legal-content/CS/TXT/?uri=CELEX:32015L0849",
    },
    SupersededEuRule {
        old_label: "Směrnice 2004/39/ES (MiFID I)",
        pattern: r"(?i)(?:\b2004/39/(?:ES|EC)\b|32004L0039)",
        replacement_citation: "Směrnice 2014/65/EU (MiFID II)",
        replacement_url: "https://eur-lex.europa.eu/legal-content/CS/TXT/?uri=CELEX:32014L0065",
    },
    SupersededEuRule {
        old_label: "Směrnice 2003/6/ES (MAD)",
        pattern: r"(?i)(?:\b2003/6/(?:ES|EC)\b|32003L0006)",
        replacement_citation: "Nařízení (EU) č. 596/2014 (MAR)",
        replacement_url: "https://eur-lex.europa.eu/legal-content/CS/TXT/?uri=CELEX:32014R0596",
    },
    SupersededEuRule {
        old_label: "Směrnice 2003/71/ES",
        pattern: r"(?i)(?:\b2003/71/(?:ES|EC)\b|32003L0071)",
        replacement_citation: "Nařízení (EU) 2017/1129",
        replacement_url: "https://eur-lex.europa.eu/legal-content/CS/TXT/?uri=CELEX:32017R1129",
    },
];

fn compiled_eu_rules() -> &'static Vec<(Regex, &'static SupersededEuRule)> {
    static RULES: OnceLock<Vec<(Regex, &'static SupersededEuRule)>> = OnceLock::new();
    RULES.get_or_init(|| {
        SUPERSEDED_EU_RULES
            .iter()
            .map(|r| (Regex::new(r.pattern).unwrap(), r))
            .collect()
    })
}

/// Run all norm-hierarchy conflict checks (Constitutional Court, EU law,
/// international treaties, and normative hierarchy tension analysis) on an `Act`.
pub fn check_hierarchy(act: &Act, manifest: &Manifest, out: &mut Vec<FaultRecord>) {
    let mut tension_counts: HashMap<&'static str, usize> = HashMap::new();

    for sec in &act.sections {
        if !sec.status.is_live() {
            continue;
        }
        check_provision_hierarchy(
            act,
            manifest,
            &sec.unit_key,
            "",
            &sec.anchor,
            &sec.citation,
            &sec.text,
            &sec.refs,
            sec.has_us_ruling,
            sec.has_derogation,
            &sec.eu_refs,
            &mut tension_counts,
            out,
        );
        for sub in &sec.subdivisions {
            if !sub.status.is_live() {
                continue;
            }
            check_provision_hierarchy(
                act,
                manifest,
                &sec.unit_key,
                &sub.path,
                &sub.anchor,
                &sub.citation,
                &sub.text,
                &sub.refs,
                sub.has_us_ruling,
                sub.has_derogation,
                &sub.eu_refs,
                &mut tension_counts,
                out,
            );
        }
    }
}

#[allow(clippy::too_many_arguments)]
fn check_provision_hierarchy(
    act: &Act,
    manifest: &Manifest,
    unit_key: &str,
    subpath: &str,
    anchor: &str,
    citation: &str,
    text: &str,
    refs: &[RawRef],
    has_us_ruling: bool,
    has_derogation: bool,
    eu_refs: &[String],
    tension_counts: &mut HashMap<&'static str, usize>,
    out: &mut Vec<FaultRecord>,
) {
    // 1. Constitutional Court (heldUnconstitutional, basis = mechanical, where = "constitutional_court")
    check_constitutional_court(
        act,
        unit_key,
        subpath,
        anchor,
        citation,
        text,
        has_us_ruling,
        has_derogation,
        out,
    );

    // 2. Superseded EU Law (staleName, basis = mechanical, where = "eu_law")
    check_superseded_eu_law(act, unit_key, subpath, anchor, citation, text, eu_refs, out);

    // 3. Repealed International Treaties (refToInactive, basis = mechanical, where = "international_treaty")
    check_repealed_treaties(
        act, manifest, unit_key, subpath, anchor, citation, text, refs, out,
    );

    // 4. Normative Hierarchy Tension Analyzer (contradiction / gap, basis = reading)
    check_normative_tensions(
        act,
        unit_key,
        subpath,
        anchor,
        citation,
        text,
        tension_counts,
        out,
    );
}

#[allow(clippy::too_many_arguments)]
fn make_hierarchy_fault(
    kind: FaultKind,
    basis: Basis,
    where_layer: &str,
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
    screen_note: &str,
    featured: bool,
    lean_evidence: Option<LeanEvidence>,
) -> FaultRecord {
    let provision_id =
        canonical_provision_id(&act.collection, act.year, &act.number, unit_key, subpath);
    let official_url = e_sbirka_url(&act.collection, act.year, &act.number, anchor);
    let id = fault_id_hash(kind.as_str(), &provision_id, target_id, words);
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
        where_field: where_layer.to_string(),
        cause: cause.to_string(),
        shape: shape.to_string(),
        in_force: true,
        lean_decl: String::new(),
        lean_file: String::new(),
        screen_note: screen_note.to_string(),
        featured,
        lean_evidence,
    }
}

// ============================================================================
// 1. Constitutional Court (heldUnconstitutional)
// ============================================================================

#[allow(clippy::too_many_arguments)]
fn check_constitutional_court(
    act: &Act,
    unit_key: &str,
    subpath: &str,
    anchor: &str,
    citation: &str,
    text: &str,
    has_us_ruling: bool,
    has_derogation: bool,
    out: &mut Vec<FaultRecord>,
) {
    static US_TEXT_RE: OnceLock<Regex> = OnceLock::new();
    static CASE_RE: OnceLock<Regex> = OnceLock::new();
    static SB_RE: OnceLock<Regex> = OnceLock::new();

    let us_text_re = US_TEXT_RE.get_or_init(|| {
        Regex::new(r"(?i)(?:zrušen[aoy]?\s+nálezem\s+Ústavního\s+soudu|nálezem\s+Ústavního\s+soudu|zrušen[aoy]?\s+nálezem\s+ÚS)").unwrap()
    });
    let case_re =
        CASE_RE.get_or_init(|| Regex::new(r"(?i)(?:sp\.\s*zn\.\s*)?Pl\.\s*ÚS\s*\d+/\d+").unwrap());
    let sb_re = SB_RE.get_or_init(|| Regex::new(r"č\.\s*(\d+)/(\d{4})\s*Sb\.").unwrap());

    let flag_triggered = has_us_ruling && has_derogation;
    let text_match = us_text_re.find(text);

    if !flag_triggered && text_match.is_none() {
        return;
    }

    let case = if let Some(m) = case_re.find(text) {
        m.as_str().trim().to_string()
    } else if let Some(cap) = sb_re.captures(text) {
        format!("Nález Ústavního soudu č. {}/{} Sb.", &cap[1], &cap[2])
    } else {
        "Nález Ústavního soudu ČR (e-Sbírka)".to_string()
    };

    let (holding, explanation) = if flag_triggered {
        (
            "Ustanovení nese v e-Sbírce příznaky maNalezyUS a maDerogace (derogace nálezem Ústavního soudu).".to_string(),
            format!(
                "Účinné ustanovení {} nese v e-Sbírce příznaky nálezu Ústavního soudu a derogace ({}).",
                citation, case
            ),
        )
    } else {
        (
            "Text účinného ustanovení výslovně odkazuje na zrušení nebo derogaci nálezem Ústavního soudu.".to_string(),
            format!(
                "Účinné ustanovení {} výslovně zmiňuje derogaci nálezem Ústavního soudu ({}).",
                citation, case
            ),
        )
    };

    let words = if let Some(m) = text_match {
        snippet_around(text, m.start(), m.end(), 80)
    } else if !text.trim().is_empty() {
        truncate_chars(text.trim(), 220)
    } else {
        citation.to_string()
    };

    let target_id = if let Some(cap) = sb_re.captures(text) {
        format!("https://www.e-sbirka.cz/sb/{}/{}", &cap[2], &cap[1])
    } else {
        "https://nalus.usoud.cz/".to_string()
    };

    out.push(make_hierarchy_fault(
        FaultKind::HeldUnconstitutional,
        Basis::Mechanical,
        "constitutional_court",
        act,
        unit_key,
        subpath,
        anchor,
        citation,
        &words,
        &case,
        &target_id,
        explanation,
        "high",
        "constitutional-court-derogation",
        "constitutional-court",
        "",
        true,
        Some(LeanEvidence::Held {
            case: case.clone(),
            holding,
        }),
    ));
}

// ============================================================================
// 2. Superseded EU Law (staleName)
// ============================================================================

#[allow(clippy::too_many_arguments)]
fn check_superseded_eu_law(
    act: &Act,
    unit_key: &str,
    subpath: &str,
    anchor: &str,
    citation: &str,
    text: &str,
    eu_refs: &[String],
    out: &mut Vec<FaultRecord>,
) {
    let mut matched_targets: HashSet<&'static str> = HashSet::new();

    for (re, rule) in compiled_eu_rules() {
        let mut matched_words: Option<String> = None;

        if let Some(m) = re.find(text) {
            matched_words = Some(snippet_around(text, m.start(), m.end(), 60));
        } else {
            for er in eu_refs {
                if re.is_match(er) {
                    matched_words = Some(truncate_chars(er.trim(), 200));
                    break;
                }
            }
        }

        if let Some(words) = matched_words {
            if !matched_targets.insert(rule.replacement_url) {
                continue;
            }
            let explanation = format!(
                "Účinné ustanovení {} odkazuje na zrušený/nahrazený předpis EU ({}); nahrazeno předpisem {}.",
                citation, rule.old_label, rule.replacement_citation
            );
            out.push(make_hierarchy_fault(
                FaultKind::StaleName,
                Basis::Mechanical,
                "eu_law",
                act,
                unit_key,
                subpath,
                anchor,
                citation,
                &words,
                rule.replacement_citation,
                rule.replacement_url,
                explanation,
                "high",
                "superseded-eu-law",
                "eu-directive",
                "",
                true,
                Some(LeanEvidence::CompilerNote {
                    msg: format!(
                        "superseded EU act {} -> {}",
                        rule.old_label, rule.replacement_citation
                    ),
                }),
            ));
        }
    }
}

// ============================================================================
// 3. Repealed International Treaties (refToInactive)
// ============================================================================

#[allow(clippy::too_many_arguments)]
fn check_repealed_treaties(
    act: &Act,
    manifest: &Manifest,
    unit_key: &str,
    subpath: &str,
    anchor: &str,
    citation: &str,
    text: &str,
    refs: &[RawRef],
    out: &mut Vec<FaultRecord>,
) {
    if manifest.repealed_treaties.is_empty() {
        return;
    }

    let lower_text = text.to_lowercase();
    let is_historical_context = lower_text.contains("zrušuje se")
        || lower_text.contains("zrušují se")
        || lower_text.contains("podle dosavadních")
        || lower_text.contains("dřívějších předpisů")
        || lower_text.contains("před účinností tohoto zákona");
    if is_historical_context {
        return;
    }

    let mut reported_keys: HashSet<String> = HashSet::new();

    // 3a. Structured or regex refs pointing to repealed treaties
    for r in refs {
        let key = r.target_act_key();
        if let Some(rep) = manifest.repealed_treaties.get(&key) {
            if !reported_keys.insert(key) {
                continue;
            }
            let when = rep
                .repealed_on
                .as_deref()
                .or(rep.effective_to.as_deref())
                .unwrap_or("neznámé datum");
            let target_id = format!("/cz/{}/{}/{}", rep.collection, rep.year, rep.number);
            let explanation = format!(
                "Účinné ustanovení {} odkazuje na zrušenou nebo neúčinnou mezinárodní smlouvu {} (ukončena {}).",
                citation, rep.citation, when
            );
            out.push(make_hierarchy_fault(
                FaultKind::RefToInactive,
                Basis::Mechanical,
                "international_treaty",
                act,
                unit_key,
                subpath,
                anchor,
                citation,
                &r.words,
                &rep.citation,
                &target_id,
                explanation,
                "high",
                "repealed-international-treaty",
                "international-treaty",
                "",
                true,
                Some(LeanEvidence::CompilerNote {
                    msg: format!("repealed treaty {} ended {}", rep.citation, when),
                }),
            ));
        }
    }

    // 3b. Plain-text citations to `N/YYYY Sb. m. s.`
    static SMS_RE: OnceLock<Regex> = OnceLock::new();
    let sms_re = SMS_RE
        .get_or_init(|| Regex::new(r"(?i)(?:č\.\s*)?(\d+)/(\d{4})\s*Sb\.\s*m\.\s*s\.").unwrap());
    for cap in sms_re.captures_iter(text) {
        let num = &cap[1];
        let year = &cap[2];
        let key = format!("sm/{year}/{num}");
        if let Some(rep) = manifest.repealed_treaties.get(&key) {
            if !reported_keys.insert(key) {
                continue;
            }
            let full = cap.get(0).unwrap();
            let words = snippet_around(text, full.start(), full.end(), 50);
            let when = rep
                .repealed_on
                .as_deref()
                .or(rep.effective_to.as_deref())
                .unwrap_or("neznámé datum");
            let target_id = format!("/cz/{}/{}/{}", rep.collection, rep.year, rep.number);
            let explanation = format!(
                "Účinné ustanovení {} odkazuje na zrušenou nebo neúčinnou mezinárodní smlouvu {} (ukončena {}).",
                citation, rep.citation, when
            );
            out.push(make_hierarchy_fault(
                FaultKind::RefToInactive,
                Basis::Mechanical,
                "international_treaty",
                act,
                unit_key,
                subpath,
                anchor,
                citation,
                &words,
                &rep.citation,
                &target_id,
                explanation,
                "high",
                "repealed-international-treaty",
                "international-treaty",
                "",
                true,
                Some(LeanEvidence::CompilerNote {
                    msg: format!("repealed treaty {} ended {}", rep.citation, when),
                }),
            ));
        }
    }
}

// ============================================================================
// 4. Normative Hierarchy Tension Analyzer (basis = reading)
// ============================================================================

#[allow(clippy::too_many_arguments)]
fn check_normative_tensions(
    act: &Act,
    unit_key: &str,
    subpath: &str,
    anchor: &str,
    citation: &str,
    text: &str,
    tension_counts: &mut HashMap<&'static str, usize>,
    out: &mut Vec<FaultRecord>,
) {
    if text.trim().is_empty() {
        return;
    }
    let act_key = act.key();
    // Never fire normative tension rules on the Constitution (1/1993) or Charter (2/1993) themselves.
    if act_key == "sb/1993/1" || act_key == "sb/1993/2" {
        return;
    }

    let lower = text.to_lowercase();

    // Rule 1: Exclusion of judicial review -> constitution
    {
        const RULE_ID: &str = "judicial-review-exclusion";
        static RE: OnceLock<Regex> = OnceLock::new();
        let re = RE.get_or_init(|| {
            Regex::new(r"(?i)(?:přezkoumání\s+soudem\s+je\s+vyloučeno|vyloučeno\s+z\s+přezkoumání\s+soudem|soudní\s+přezkum\s+je\s+vyloučen|vyloučena\s+ze\s+soudního\s+přezkumu)").unwrap()
        });
        if tension_counts.get(RULE_ID).copied().unwrap_or(0) < MAX_TENSION_PER_RULE_PER_ACT {
            if let Some(m) = re.find(text) {
                *tension_counts.entry(RULE_ID).or_insert(0) += 1;
                let words = snippet_around(text, m.start(), m.end(), 70);
                out.push(make_hierarchy_fault(
                    FaultKind::Contradiction,
                    Basis::Reading,
                    "constitution",
                    act,
                    unit_key,
                    subpath,
                    anchor,
                    citation,
                    &words,
                    "Čl. 36 odst. 2 Listiny (2/1993 Sb.) & Čl. 6 odst. 1 EÚLP (209/1992 Sb.)",
                    "/cz/sb/1993/2/c36/2",
                    format!(
                        "Ustanovení {} vylučuje soudní přezkum rozhodnutí; v napětí s čl. 36 odst. 2 Listiny základních práv a svobod a čl. 6 odst. 1 EÚLP (právo na přístup k soudu).",
                        citation
                    ),
                    "high",
                    RULE_ID,
                    "hierarchy-tension",
                    SCREEN_NOTE_DOCTRINAL,
                    true,
                    Some(LeanEvidence::Reading {
                        msg: format!(
                            "vyloučení soudního přezkumu v rozporu s čl. 36 odst. 2 Listiny ({})",
                            citation
                        ),
                    }),
                ));
            }
        }
    }

    // Rule 2: Retroactive sanction / liability language -> international_treaty
    {
        const RULE_ID: &str = "retroactive-sanction";
        static RE: OnceLock<Regex> = OnceLock::new();
        let re = RE.get_or_init(|| {
            Regex::new(r"(?i)(?:zpětnou\s+účinnost|i\s+za\s+jednání\s+před\s+nabytím\s+účinnosti)")
                .unwrap()
        });
        let title_low = act.title.to_lowercase();
        let is_sanction_context = lower.contains("trest")
            || lower.contains("přestup")
            || lower.contains("pokut")
            || lower.contains("sankc")
            || lower.contains("odpovědnost")
            || title_low.contains("trestní")
            || title_low.contains("přestup")
            || act_key == "sb/2009/40"
            || act_key == "sb/1961/141";
        if is_sanction_context
            && tension_counts.get(RULE_ID).copied().unwrap_or(0) < MAX_TENSION_PER_RULE_PER_ACT
        {
            if let Some(m) = re.find(text) {
                *tension_counts.entry(RULE_ID).or_insert(0) += 1;
                let words = snippet_around(text, m.start(), m.end(), 70);
                out.push(make_hierarchy_fault(
                    FaultKind::Contradiction,
                    Basis::Reading,
                    "international_treaty",
                    act,
                    unit_key,
                    subpath,
                    anchor,
                    citation,
                    &words,
                    "Čl. 40 odst. 6 Listiny (2/1993 Sb.) & Čl. 7 EÚLP (209/1992 Sb.)",
                    "/cz/sb/1993/2/c40/6",
                    format!(
                        "Ustanovení {} obsahuje formulaci zpětné účinnosti v sankčním/trestním kontextu; v napětí se zákazem retroaktivity podle čl. 40 odst. 6 Listiny a čl. 7 EÚLP.",
                        citation
                    ),
                    "high",
                    RULE_ID,
                    "hierarchy-tension",
                    SCREEN_NOTE_DOCTRINAL,
                    true,
                    Some(LeanEvidence::Reading {
                        msg: format!(
                            "retroaktivní sankční ustanovení v napětí s čl. 40 odst. 6 Listiny a čl. 7 EÚLP ({})",
                            citation
                        ),
                    }),
                ));
            }
        }
    }

    // Rule 3: Strict Czech citizenship restriction outside constitutional/security acts -> eu_law
    if act_key != "sb/1998/110" {
        const RULE_ID: &str = "citizenship-restriction";
        static RE: OnceLock<Regex> = OnceLock::new();
        let re = RE.get_or_init(|| {
            Regex::new(r"(?i)(?:jen|pouze|výhradně)\s+státní\s+občan\s+České\s+republiky").unwrap()
        });
        if tension_counts.get(RULE_ID).copied().unwrap_or(0) < MAX_TENSION_PER_RULE_PER_ACT {
            if let Some(m) = re.find(text) {
                *tension_counts.entry(RULE_ID).or_insert(0) += 1;
                let words = snippet_around(text, m.start(), m.end(), 70);
                out.push(make_hierarchy_fault(
                    FaultKind::Contradiction,
                    Basis::Reading,
                    "eu_law",
                    act,
                    unit_key,
                    subpath,
                    anchor,
                    citation,
                    &words,
                    "Čl. 18 SFEU (zákaz diskriminace na základě státní příslušnosti v EU) & Čl. 3 odst. 1 Listiny",
                    "https://eur-lex.europa.eu/legal-content/CS/TXT/?uri=CELEX:12012E018",
                    format!(
                        "Ustanovení {} omezuje oprávnění výhradně na státní občany ČR; potenciální napětí se zákazem diskriminace dle státní příslušnosti podle čl. 18 SFEU a čl. 3 odst. 1 Listiny.",
                        citation
                    ),
                    "medium",
                    RULE_ID,
                    "hierarchy-tension",
                    SCREEN_NOTE_DOCTRINAL,
                    true,
                    Some(LeanEvidence::Reading {
                        msg: format!(
                            "podmínka výlučného českého státního občanství v napětí s čl. 18 SFEU ({})",
                            citation
                        ),
                    }),
                ));
            }
        }
    }

    // Rule 4: Unconsented biometric/personal data or automated decision-making without explicit safeguard -> eu_law
    {
        const RULE_ID: &str = "automated-biometric-safeguard-gap";
        static BIO_RE: OnceLock<Regex> = OnceLock::new();
        static AUTO_RE: OnceLock<Regex> = OnceLock::new();
        let bio_re = BIO_RE.get_or_init(|| {
            Regex::new(r"(?i)biometrick(?:é|ých)\s+údaj(?:e|ů)\s+bez\s+souhlasu").unwrap()
        });
        let auto_re = AUTO_RE.get_or_init(|| {
            Regex::new(r"(?i)automatizovan(?:é|ého|ému)\s+(?:zpracování|rozhodování)").unwrap()
        });
        let has_safeguard = lower.contains("souhlas")
            || lower.contains("lidský zásah")
            || lower.contains("lidského zásahu");
        let matched = bio_re.find(text).or_else(|| {
            if !has_safeguard {
                auto_re.find(text)
            } else {
                None
            }
        });
        if tension_counts.get(RULE_ID).copied().unwrap_or(0) < MAX_TENSION_PER_RULE_PER_ACT {
            if let Some(m) = matched {
                *tension_counts.entry(RULE_ID).or_insert(0) += 1;
                let words = snippet_around(text, m.start(), m.end(), 70);
                out.push(make_hierarchy_fault(
                    FaultKind::Gap,
                    Basis::Reading,
                    "eu_law",
                    act,
                    unit_key,
                    subpath,
                    anchor,
                    citation,
                    &words,
                    "Čl. 8 Listiny základních práv EU & Čl. 9/22 GDPR (EU) 2016/679",
                    "https://eur-lex.europa.eu/legal-content/CS/TXT/?uri=CELEX:32016R0679",
                    format!(
                        "Ustanovení {} upravuje biometrické údaje bez souhlasu nebo automatizované zpracování bez výslovné záruky souhlasu či lidského zásahu; napětí s čl. 8 Listiny EU a čl. 9/22 GDPR.",
                        citation
                    ),
                    "medium",
                    RULE_ID,
                    "hierarchy-tension",
                    SCREEN_NOTE_DOCTRINAL,
                    true,
                    Some(LeanEvidence::Reading {
                        msg: format!(
                            "chybějící záruka u biometrického/automatizovaného zpracování dle čl. 9/22 GDPR ({})",
                            citation
                        ),
                    }),
                ));
            }
        }
    }

    // Rule 5: Property deprivation / entry without consent or court warrant -> international_treaty
    {
        const RULE_ID: &str = "property-or-home-intrusion";
        static ENTRY_RE: OnceLock<Regex> = OnceLock::new();
        static PROP_RE: OnceLock<Regex> = OnceLock::new();
        let entry_re = ENTRY_RE.get_or_init(|| {
            Regex::new(r"(?i)(?:vstup(?:u|y|em)?|vstoupit)\s+do\s+obydlí").unwrap()
        });
        let prop_re =
            PROP_RE.get_or_init(|| Regex::new(r"(?i)bez\s+souhlasu\s+vlastníka").unwrap());

        let prop_hit = if lower.contains("bez náhrady") {
            prop_re.find(text)
        } else {
            None
        };
        let entry_hit = if !lower.contains("soud") && !lower.contains("příkaz") {
            entry_re.find(text)
        } else {
            None
        };
        let matched = prop_hit.or(entry_hit);
        if tension_counts.get(RULE_ID).copied().unwrap_or(0) < MAX_TENSION_PER_RULE_PER_ACT {
            if let Some(m) = matched {
                *tension_counts.entry(RULE_ID).or_insert(0) += 1;
                let words = snippet_around(text, m.start(), m.end(), 70);
                out.push(make_hierarchy_fault(
                    FaultKind::Contradiction,
                    Basis::Reading,
                    "international_treaty",
                    act,
                    unit_key,
                    subpath,
                    anchor,
                    citation,
                    &words,
                    "Čl. 11 odst. 4 / Čl. 12 Listiny (2/1993 Sb.) & Čl. 8 EÚLP / Čl. 1 Dodatkového protokolu",
                    "/cz/sb/1993/2/c11/4",
                    format!(
                        "Ustanovení {} umožňuje zásah do vlastnictví bez souhlasu a bez náhrady nebo vstup do obydlí bez soudního příkazu; napětí s čl. 11 odst. 4 a čl. 12 Listiny a čl. 8 EÚLP.",
                        citation
                    ),
                    "high",
                    RULE_ID,
                    "hierarchy-tension",
                    SCREEN_NOTE_DOCTRINAL,
                    true,
                    Some(LeanEvidence::Reading {
                        msg: format!(
                            "zásah do vlastnictví nebo obydlí v napětí s čl. 11/12 Listiny a čl. 8 EÚLP ({})",
                            citation
                        ),
                    }),
                ));
            }
        }
    }

    // Rule 6: Statutory delegation / executive decree imposing obligations beyond statute -> constitution
    {
        const RULE_ID: &str = "executive-decree-obligation";
        static DECREE_RE: OnceLock<Regex> = OnceLock::new();
        let decree_re = DECREE_RE.get_or_init(|| {
            Regex::new(r"(?i)(?:stanoví\s+vyhláškou|vyhláškou\s+stanoví)").unwrap()
        });
        let imposes_burden =
            lower.contains("povinnost") || lower.contains("pokut") || lower.contains("sankc");
        if imposes_burden
            && tension_counts.get(RULE_ID).copied().unwrap_or(0) < MAX_TENSION_PER_RULE_PER_ACT
        {
            if let Some(m) = decree_re.find(text) {
                *tension_counts.entry(RULE_ID).or_insert(0) += 1;
                let words = snippet_around(text, m.start(), m.end(), 70);
                out.push(make_hierarchy_fault(
                    FaultKind::Gap,
                    Basis::Reading,
                    "constitution",
                    act,
                    unit_key,
                    subpath,
                    anchor,
                    citation,
                    &words,
                    "Čl. 4 odst. 1 Listiny & Čl. 79 odst. 3 Ústavy ČR (1/1993 Sb.)",
                    "/cz/sb/1993/1/c79/3",
                    format!(
                        "Ustanovení {} deleguje stanovení povinností či sankcí na podzákonnou vyhlášku; vyžaduje přezkum mezí čl. 4 odst. 1 Listiny a čl. 79 odst. 3 Ústavy ČR (výhrada zákona).",
                        citation
                    ),
                    "medium",
                    RULE_ID,
                    "hierarchy-tension",
                    SCREEN_NOTE_DOCTRINAL,
                    true,
                    Some(LeanEvidence::Reading {
                        msg: format!(
                            "delegace povinností/sankcí na vyhlášku v napětí s čl. 4 odst. 1 Listiny a čl. 79 odst. 3 Ústavy ({})",
                            citation
                        ),
                    }),
                ));
            }
        }
    }

    // Rule 7a: Nationality-targeted suspension of citizenship proceedings -> constitution
    {
        const RULE_ID: &str = "citizenship-nationality-suspension";
        static SUSP_RE: OnceLock<Regex> = OnceLock::new();
        let susp_re = SUSP_RE.get_or_init(|| {
            Regex::new(r"(?i)řízení\s+o\s+(?:žádosti\s+o\s+udělení|prohlášení\s+o\s+nabytí)\s+státního\s+občanství").unwrap()
        });
        let suspends = lower.contains("se přeruší") || lower.contains("přerušen");
        let nationality_targeted =
            lower.contains("státní občan") || lower.contains("státního občana");
        if suspends
            && nationality_targeted
            && tension_counts.get(RULE_ID).copied().unwrap_or(0) < MAX_TENSION_PER_RULE_PER_ACT
        {
            if let Some(m) = susp_re.find(text) {
                *tension_counts.entry(RULE_ID).or_insert(0) += 1;
                let words = snippet_around(text, m.start(), m.end(), 100);
                out.push(make_hierarchy_fault(
                    FaultKind::Contradiction,
                    Basis::Reading,
                    "constitution",
                    act,
                    unit_key,
                    subpath,
                    anchor,
                    citation,
                    &words,
                    "Čl. 1 & Čl. 3 odst. 1 Listiny (2/1993 Sb.), Čl. 1 odst. 1 Ústavy ČR & Čl. 8 + 14 EÚLP (209/1992 Sb.)",
                    "/cz/sb/1993/2/c3/1",
                    format!(
                        "Ustanovení {} plošně přerušuje řízení o nabytí státního občanství podle státní příslušnosti žadatele (včetně již zahájených řízení); napětí se zákazem diskriminace (čl. 3 odst. 1 Listiny, čl. 14 EÚLP), ochranou legitimního očekávání (čl. 1 odst. 1 Ústavy ČR) a právem na soukromý život (čl. 8 EÚLP).",
                        citation
                    ),
                    "high",
                    RULE_ID,
                    "hierarchy-tension",
                    SCREEN_NOTE_DOCTRINAL,
                    true,
                    Some(LeanEvidence::Reading {
                        msg: format!(
                            "plošné přerušení řízení o občanství podle státní příslušnosti v napětí s čl. 3 odst. 1 Listiny a čl. 14 EÚLP ({})",
                            citation
                        ),
                    }),
                ));
            }
        }
    }

    // Rule 7b: Mandatory renunciation of prior citizenship (potentially impossible condition) -> international_treaty
    {
        const RULE_ID: &str = "citizenship-renunciation-condition";
        static REN_RE: OnceLock<Regex> = OnceLock::new();
        let ren_re = REN_RE.get_or_init(|| {
            Regex::new(r"(?i)doklad\s+o\s+pozbytí\s+státního\s+občanství").unwrap()
        });
        if lower.contains("státního občanství")
            && tension_counts.get(RULE_ID).copied().unwrap_or(0) < MAX_TENSION_PER_RULE_PER_ACT
        {
            if let Some(m) = ren_re.find(text) {
                *tension_counts.entry(RULE_ID).or_insert(0) += 1;
                let words = snippet_around(text, m.start(), m.end(), 100);
                out.push(make_hierarchy_fault(
                    FaultKind::Contradiction,
                    Basis::Reading,
                    "international_treaty",
                    act,
                    unit_key,
                    subpath,
                    anchor,
                    citation,
                    &words,
                    "Čl. 5 & Čl. 16 Evropské úmluvy o státním občanství (76/2004 Sb. m. s.) & Čl. 3 odst. 1 Listiny",
                    "https://www.e-sbirka.cz/sm/2004/76",
                    format!(
                        "Ustanovení {} podmiňuje nabytí českého občanství předložením dokladu o pozbytí dosavadního státního občanství konkrétního státu; čl. 16 Evropské úmluvy o státním občanství (76/2004 Sb. m. s.) zakazuje vyžadovat pozbytí jiného občanství, pokud to není možné nebo rozumně požadovatelné, a čl. 5 zakazuje diskriminaci.",
                        citation
                    ),
                    "high",
                    RULE_ID,
                    "hierarchy-tension",
                    SCREEN_NOTE_DOCTRINAL,
                    true,
                    Some(LeanEvidence::Reading {
                        msg: format!(
                            "podmínka pozbytí dosavadního občanství v napětí s čl. 5 a 16 Evropské úmluvy o státním občanství 76/2004 Sb. m. s. ({})",
                            citation
                        ),
                    }),
                ));
            }
        }
    }
}

fn snippet_around(text: &str, start: usize, end: usize, radius: usize) -> String {
    let s = floor_char_boundary(text, start.saturating_sub(radius));
    let e = ceil_char_boundary(text, (end + radius).min(text.len()));
    text[s..e].trim().to_string()
}

fn truncate_chars(s: &str, max_chars: usize) -> String {
    s.chars().take(max_chars).collect()
}
