use crate::model::{Act, DefinedTerm, RawRef, RefOrigin, Section, Status, Subdivision};
use regex::Regex;
use serde::{Deserialize, Serialize};
use std::collections::HashMap;
use std::sync::OnceLock;

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct SbrFragmentPage {
    #[serde(default)]
    pub seznam: Vec<SbrFragment>,
    #[serde(rename = "pocetStranek", default)]
    pub pocet_stranek: usize,
}

#[derive(Debug, Clone, Default, Serialize, Deserialize)]
pub struct SbrFragment {
    #[serde(default)]
    pub id: i64,
    #[serde(default)]
    pub eli: String,
    #[serde(rename = "staleUrl", default)]
    pub stale_url: String,
    #[serde(rename = "kodTypuFragmentu", default)]
    pub kod_typu_fragmentu: String,
    #[serde(default)]
    pub hloubka: i32,
    #[serde(default)]
    pub xhtml: Option<String>,
    #[serde(rename = "uplnaCitace", default)]
    pub uplna_citace: Option<String>,
    #[serde(rename = "zkracenaCitace", default)]
    pub zkracena_citace: Option<String>,
    #[serde(rename = "jeUcinny", default = "default_true")]
    pub je_ucinny: bool,
    #[serde(rename = "odkazyZFragmentu", default)]
    pub odkazy_z_fragmentu: Vec<SbrOdkaz>,
    #[serde(rename = "maNalezyUS", default)]
    pub ma_nalezy_us: bool,
    #[serde(rename = "maDerogace", default)]
    pub ma_derogace: bool,
    #[serde(rename = "maKonsolidacniKonflikty", default)]
    pub ma_konsolidacni_konflikty: bool,
}

fn default_true() -> bool {
    true
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct SbrOdkaz {
    #[serde(rename = "odkazId", default)]
    pub odkaz_id: i64,
    #[serde(rename = "odkazBaseId", default)]
    pub odkaz_base_id: i64,
    #[serde(rename = "kodTypuVazbyOdkazu", default)]
    pub kod_typu_vazby_odkazu: String,
    #[serde(default)]
    pub cil: Option<SbrOdkazCil>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct SbrOdkazCil {
    #[serde(rename = "staleUrl", default)]
    pub stale_url: Option<String>,
}

/// Strip XHTML tags while decoding common HTML entities and collapsing whitespace.
pub fn strip_xhtml(xhtml: &str) -> String {
    static TAG_RE: OnceLock<Regex> = OnceLock::new();
    static WS_RE: OnceLock<Regex> = OnceLock::new();
    let tag_re = TAG_RE.get_or_init(|| Regex::new(r"<[^>]+>").unwrap());
    let ws_re = WS_RE.get_or_init(|| Regex::new(r"\s+").unwrap());

    let no_tags = tag_re.replace_all(xhtml, " ");
    let decoded = decode_entities(&no_tags);
    ws_re.replace_all(decoded.trim(), " ").into_owned()
}

/// Extract a map of `data-odkaz-id -> anchor_text` from fragment XHTML.
pub fn extract_link_texts(xhtml: &str) -> HashMap<i64, String> {
    static LINK_RE: OnceLock<Regex> = OnceLock::new();
    let re = LINK_RE
        .get_or_init(|| Regex::new(r#"<a\b[^>]*data-odkaz-id="(\d+)"[^>]*>(.*?)</a>"#).unwrap());
    let mut out = HashMap::new();
    for cap in re.captures_iter(xhtml) {
        if let Ok(id) = cap[1].parse::<i64>() {
            let txt = strip_xhtml(&cap[2]);
            if !txt.is_empty() {
                out.insert(id, txt);
            }
        }
    }
    out
}

fn decode_entities(s: &str) -> String {
    let mut out = s
        .replace("&nbsp;", " ")
        .replace("\u{00A0}", " ")
        .replace("&amp;", "&")
        .replace("&lt;", "<")
        .replace("&gt;", ">")
        .replace("&quot;", "\"")
        .replace("&apos;", "'")
        .replace("&#39;", "'")
        .replace("&bdquo;", "„")
        .replace("&ldquo;", "“")
        .replace("&ndash;", "–")
        .replace("&mdash;", "—");

    // Numeric decimal entities like &#160;
    static NUM_ENT_RE: OnceLock<Regex> = OnceLock::new();
    let num_re = NUM_ENT_RE.get_or_init(|| Regex::new(r"&#(\d+);").unwrap());
    out = num_re
        .replace_all(&out, |caps: &regex::Captures| {
            caps[1]
                .parse::<u32>()
                .ok()
                .and_then(char::from_u32)
                .map(|c| if c == '\u{00A0}' { ' ' } else { c }.to_string())
                .unwrap_or_default()
        })
        .into_owned();
    out
}

/// Parsed normalized target from an e-Sbírka `staleUrl` such as:
/// - `/sb/2006/262/2026-11-01#par_77-odst_5-pism_a`
/// - `/sb/2012/89#par_22-odst_1`
/// - `/sb/1993/2/2021-10-01#prilohy-cl_1-odst_1`
/// - `/sb/1993/2`
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct ParsedTarget {
    pub collection: String,
    pub year: i32,
    pub number: String,
    pub unit_key: String,
    pub subpath: String,
}

pub fn parse_stale_url(url: &str) -> Option<ParsedTarget> {
    static URL_RE: OnceLock<Regex> = OnceLock::new();
    let re = URL_RE.get_or_init(|| {
        Regex::new(r"^/(sb|sm|ul0|ul1)/(\d{4})/([0-9a-zA-Z]+)(?:/\d{4}-\d{2}-\d{2})?(?:#(.+))?$")
            .unwrap()
    });
    let cap = re.captures(url.trim())?;
    let collection = cap[1].to_string();
    let year: i32 = cap[2].parse().ok()?;
    let number = cap[3].to_string();
    let anchor = cap.get(4).map(|m| m.as_str()).unwrap_or("");
    let (unit_key, subpath) = parse_anchor(anchor);
    Some(ParsedTarget {
        collection,
        year,
        number,
        unit_key,
        subpath,
    })
}

/// Parse an e-Sbírka anchor into `(unit_key, subpath)`.
/// Examples:
/// - `par_22-odst_1-pism_a` -> `("s22", "1/a")`
/// - `prilohy-cl_1-odst_1` -> `("c1", "1")`
/// - `par_1a-odst_2-bod_3` -> `("s1a", "2/3")`
/// - `cast_4` -> `("", "")` (structural container above section level)
pub fn parse_anchor(anchor: &str) -> (String, String) {
    if anchor.is_empty() {
        return (String::new(), String::new());
    }
    let mut unit_key = String::new();
    let mut parts: Vec<String> = Vec::new();
    for seg in anchor.split('-') {
        if let Some(rest) = seg.strip_prefix("par_") {
            unit_key = format!("s{rest}");
        } else if let Some(rest) = seg.strip_prefix("cl_") {
            unit_key = format!("c{rest}");
        } else if let Some(rest) = seg.strip_prefix("odst_") {
            parts.push(rest.to_string());
        } else if let Some(rest) = seg.strip_prefix("pism_") {
            parts.push(rest.to_string());
        } else if let Some(rest) = seg.strip_prefix("bod_") {
            parts.push(rest.to_string());
        }
    }
    (unit_key, parts.join("/"))
}

/// Parse an ELI path into `(unit_key, subpath, in_annex)`.
/// Handles both `/dokument/norma/.../par_2/odst_1` and `/dokument/prilohy/.../cl_1/odst_1` (Listina 2/1993 Sb.).
pub fn parse_eli(eli: &str) -> (String, String, bool) {
    let in_annex = eli.contains("/dokument/prilohy/") || eli.contains("/prilohy/");
    let mut unit_key = String::new();
    let mut parts: Vec<String> = Vec::new();
    for seg in eli.split('/') {
        if let Some(rest) = seg.strip_prefix("par_") {
            unit_key = format!("s{rest}");
        } else if let Some(rest) = seg.strip_prefix("cl_") {
            unit_key = format!("c{rest}");
        } else if let Some(rest) = seg.strip_prefix("odst_") {
            parts.push(rest.to_string());
        } else if let Some(rest) = seg.strip_prefix("pism_") {
            parts.push(rest.to_string());
        } else if let Some(rest) = seg.strip_prefix("bod_") {
            parts.push(rest.to_string());
        }
    }
    (unit_key, parts.join("/"), in_annex)
}

fn infer_status(je_ucinny: bool, plain_text: &str) -> Status {
    let lower = plain_text.to_lowercase();
    if !je_ucinny {
        if lower.contains("vypuštěn") || lower.contains("vypust") {
            return Status::Omitted;
        }
        return Status::Repealed;
    }
    let trimmed = lower.trim();
    if trimmed == "zrušen"
        || trimmed == "zrušeno"
        || trimmed == "zrušena"
        || trimmed.ends_with(" zrušen")
        || trimmed.ends_with(" zrušeno")
        || trimmed.contains(") zrušen")
        || trimmed.contains(") zrušeno")
    {
        return Status::Repealed;
    }
    if trimmed == "vypuštěn"
        || trimmed == "vypuštěno"
        || trimmed.ends_with(" vypuštěn")
        || trimmed.contains(") vypuštěn")
    {
        return Status::Omitted;
    }
    Status::InForce
}

/// Extract legislative abbreviations `(dále jen „...“)` from a provision's text.
pub fn extract_defined_terms(
    text: &str,
    section_unit: &str,
    subpath: &str,
    citation: &str,
    anchor: &str,
) -> Vec<DefinedTerm> {
    static DEF_RE: OnceLock<Regex> = OnceLock::new();
    let re =
        DEF_RE.get_or_init(|| Regex::new(r#"\(dále jen\s*[„"‚]([^“"‘)]{2,80})[“"‘]\)"#).unwrap());
    let lower = text.to_lowercase();
    let scoped = lower.contains("pro účely této části")
        || lower.contains("pro účely této hlavy")
        || lower.contains("pro účely tohoto dílu")
        || lower.contains("pro účely tohoto odstavce")
        || lower.contains("pro účely tohoto paragrafu")
        || lower.contains("pro účely tohoto ustanovení");

    let mut out = Vec::new();
    for cap in re.captures_iter(text) {
        let term = cap[1].trim().to_string();
        if term.is_empty() {
            continue;
        }
        let m = cap.get(0).unwrap();
        // Capture up to ~160 chars preceding the `(dále jen „...“)` as the defining clause
        let start = floor_char_boundary(text, m.start().saturating_sub(160));
        let defining_clause = text[start..m.end()].trim().to_string();
        out.push(DefinedTerm {
            term_normalized: term.to_lowercase(),
            term,
            section_unit: section_unit.to_string(),
            subpath: subpath.to_string(),
            citation: citation.to_string(),
            anchor: anchor.to_string(),
            defining_clause,
            scoped,
        });
    }
    out
}

/// Fallback regex citation extractor for unlinked references in Czech statutory text.
pub fn extract_regex_refs(
    text: &str,
    cur_collection: &str,
    cur_year: i32,
    cur_number: &str,
    structured_words: &[String],
) -> Vec<RawRef> {
    static EXT_ACT_RE: OnceLock<Regex> = OnceLock::new();
    static INT_PAR_RE: OnceLock<Regex> = OnceLock::new();

    // Match explicit external act citations: `č. 40/1964 Sb.` or `§ 12 odst. 1 zákona č. 89/2012 Sb.`
    let ext_re = EXT_ACT_RE.get_or_init(|| {
        Regex::new(
            r"(?:§\s*(\d+[a-z]?)(?:\s+odst\.\s*(\d+))?(?:\s+písm\.\s*([a-z])\))?\s+(?:zákona|ústavního zákona|vyhlášky|nařízení)\s+)?č\.\s*(\d+)/(\d{4})\s*Sb\.",
        )
        .unwrap()
    });
    // Match internal `§ N odst. M písm. X)` not immediately followed by `zákona č.`
    let int_re = INT_PAR_RE.get_or_init(|| {
        Regex::new(r"§\s*(\d+[a-z]?)(?:\s+odst\.\s*(\d+))?(?:\s+písm\.\s*([a-z])\))?").unwrap()
    });

    let mut refs = Vec::new();
    let mut covered_ranges: Vec<(usize, usize)> = Vec::new();

    for cap in ext_re.captures_iter(text) {
        let full = cap.get(0).unwrap();
        let words = full.as_str().trim().to_string();
        covered_ranges.push((full.start(), full.end()));
        if structured_words
            .iter()
            .any(|w| w.contains(&words) || words.contains(w.as_str()))
        {
            continue;
        }
        let target_number = cap[4].to_string();
        let target_year: i32 = match cap[5].parse() {
            Ok(y) => y,
            Err(_) => continue,
        };
        let target_unit = cap
            .get(1)
            .map(|m| format!("s{}", m.as_str()))
            .unwrap_or_default();
        let mut sub_parts = Vec::new();
        if let Some(o) = cap.get(2) {
            sub_parts.push(o.as_str());
        }
        if let Some(p) = cap.get(3) {
            sub_parts.push(p.as_str());
        }
        refs.push(RawRef {
            origin: RefOrigin::Regex,
            link_type: if target_unit.is_empty() {
                "REGEX_JINYPRED".to_string()
            } else {
                "REGEX_JINEUSTAN".to_string()
            },
            words,
            context: snippet_around(text, full.start(), full.end()),
            target_collection: "sb".to_string(),
            target_year,
            target_number,
            target_unit,
            target_subpath: sub_parts.join("/"),
            raw_target_url: String::new(),
        });
    }

    for cap in int_re.captures_iter(text) {
        let full = cap.get(0).unwrap();
        if covered_ranges
            .iter()
            .any(|&(s, e)| full.start() >= s && full.end() <= e)
        {
            continue;
        }
        // Skip if followed within 40 chars by external act reference (`zákona`, `Sb.`, `občanského zákoníku`, etc.)
        let after_end = ceil_char_boundary(text, (full.end() + 45).min(text.len()));
        let after = &text[full.end()..after_end].to_lowercase();
        if after.contains("zákona")
            || after.contains("sb.")
            || after.contains("zákoníku")
            || after.contains("řádu")
            || after.contains("vyhlášky")
            || after.contains("nařízení")
        {
            continue;
        }
        let words = full.as_str().trim().to_string();
        if structured_words.iter().any(|w| w == &words) {
            continue;
        }
        let target_unit = format!("s{}", &cap[1]);
        let mut sub_parts = Vec::new();
        if let Some(o) = cap.get(2) {
            sub_parts.push(o.as_str());
        }
        if let Some(p) = cap.get(3) {
            sub_parts.push(p.as_str());
        }
        refs.push(RawRef {
            origin: RefOrigin::Regex,
            link_type: "REGEX_INTUSTAN".to_string(),
            words,
            context: snippet_around(text, full.start(), full.end()),
            target_collection: cur_collection.to_string(),
            target_year: cur_year,
            target_number: cur_number.to_string(),
            target_unit,
            target_subpath: sub_parts.join("/"),
            raw_target_url: String::new(),
        });
    }

    refs
}

fn snippet_around(text: &str, start: usize, end: usize) -> String {
    let s = floor_char_boundary(text, start.saturating_sub(60));
    let e = ceil_char_boundary(text, (end + 60).min(text.len()));
    text[s..e].trim().to_string()
}

pub fn floor_char_boundary(s: &str, mut idx: usize) -> usize {
    if idx >= s.len() {
        return s.len();
    }
    while idx > 0 && !s.is_char_boundary(idx) {
        idx -= 1;
    }
    idx
}

pub fn ceil_char_boundary(s: &str, mut idx: usize) -> usize {
    if idx >= s.len() {
        return s.len();
    }
    while idx < s.len() && !s.is_char_boundary(idx) {
        idx += 1;
    }
    idx
}

/// Parse an ordered list of e-Sbírka `SbrFragment`s into a structured `Act`.
/// Preserves `/dokument/prilohy/...` sections (critical for `2/1993 Sb.` Listina!).
pub fn parse_act_fragments(
    collection: &str,
    year: i32,
    number: &str,
    citation: &str,
    title: &str,
    version_stale_url: &str,
    version_date: Option<String>,
    fragments: &[SbrFragment],
) -> Act {
    let mut sections: Vec<Section> = Vec::new();
    let mut sec_index_by_key: HashMap<(String, bool), usize> = HashMap::new();
    let mut defined_terms: Vec<DefinedTerm> = Vec::new();

    for frag in fragments {
        let kind = frag.kod_typu_fragmentu.as_str();
        // Skip footnotes container (`Virtual_PPC`) and pure document root wrappers
        if kind == "Virtual_Document"
            || kind == "Virtual_Prefix"
            || kind == "Virtual_Norma"
            || kind == "Virtual_Postfix"
            || kind == "Virtual_PPC"
        {
            continue;
        }
        // Skip footnotes themselves
        if frag.eli.contains("/ppc/") || kind.starts_with("Poznamka") {
            continue;
        }

        let (eli_unit, eli_sub, in_annex) = parse_eli(&frag.eli);
        let anchor = frag
            .stale_url
            .split_once('#')
            .map(|(_, a)| a.to_string())
            .unwrap_or_default();
        let (anc_unit, anc_sub) = parse_anchor(&anchor);

        let unit_key = if !eli_unit.is_empty() {
            eli_unit
        } else {
            anc_unit
        };
        let subpath = if !eli_sub.is_empty() {
            eli_sub
        } else {
            anc_sub
        };

        if unit_key.is_empty() {
            continue;
        }

        let xhtml = frag.xhtml.as_deref().unwrap_or("");
        let plain = strip_xhtml(xhtml);
        let status = infer_status(frag.je_ucinny, &plain);
        let link_texts = extract_link_texts(xhtml);

        let mut refs = Vec::new();
        let mut structured_words = Vec::new();
        let mut eu_refs = Vec::new();
        for odkaz in &frag.odkazy_z_fragmentu {
            let Some(cil_url) = odkaz.cil.as_ref().and_then(|c| c.stale_url.as_deref()) else {
                continue;
            };
            let url_low = cil_url.to_lowercase();
            if odkaz.kod_typu_vazby_odkazu == "PREDPEU"
                || url_low.contains("eur-lex")
                || url_low.contains("celex")
                || url_low.starts_with("/eu/")
                || url_low.contains("/eu/")
            {
                let words = link_texts
                    .get(&odkaz.odkaz_base_id)
                    .cloned()
                    .unwrap_or_default();
                let entry = if words.is_empty() {
                    cil_url.to_string()
                } else {
                    format!("{words} ({cil_url})")
                };
                if !eu_refs.contains(&entry) {
                    eu_refs.push(entry);
                }
            }
            let Some(parsed) = parse_stale_url(cil_url) else {
                continue;
            };
            let words = link_texts
                .get(&odkaz.odkaz_base_id)
                .cloned()
                .unwrap_or_else(|| cil_url.to_string());
            structured_words.push(words.clone());
            refs.push(RawRef {
                origin: RefOrigin::Structured,
                link_type: odkaz.kod_typu_vazby_odkazu.clone(),
                words,
                context: plain.chars().take(240).collect(),
                target_collection: parsed.collection,
                target_year: parsed.year,
                target_number: parsed.number,
                target_unit: parsed.unit_key,
                target_subpath: parsed.subpath,
                raw_target_url: cil_url.to_string(),
            });
        }

        // Secondary regex extractor for unlinked references
        if !plain.is_empty() {
            let regex_refs =
                extract_regex_refs(&plain, collection, year, number, &structured_words);
            refs.extend(regex_refs);
        }

        let frag_citation = frag
            .zkracena_citace
            .as_deref()
            .or(frag.uplna_citace.as_deref())
            .unwrap_or(citation)
            .to_string();

        // Extract `(dále jen „...“)` legislative definitions
        if !plain.is_empty() && status.is_live() {
            defined_terms.extend(extract_defined_terms(
                &plain,
                &unit_key,
                &subpath,
                &frag_citation,
                &anchor,
            ));
        }

        let is_article = unit_key.starts_with('c');
        let num = unit_key[1..].to_string();
        let sec_desig = if is_article {
            format!("Čl. {num}")
        } else {
            format!("§ {num}")
        };

        let is_section_header = (kind == "Paragraf" || kind == "Clanek") && subpath.is_empty();

        if is_section_header {
            // Note: keep duplicates as separate Section entries so `duplicateDesignation` can detect them!
            let idx = sections.len();
            sections.push(Section {
                unit_key: unit_key.clone(),
                designation: sec_desig,
                num,
                is_article,
                in_annex,
                status,
                anchor,
                eli: frag.eli.clone(),
                citation: frag_citation,
                text: plain,
                subdivisions: Vec::new(),
                refs,
                has_us_ruling: frag.ma_nalezy_us,
                has_derogation: frag.ma_derogace,
                has_consolidation_conflict: frag.ma_konsolidacni_konflikty,
                eu_refs,
            });
            sec_index_by_key.insert((unit_key, in_annex), idx);
            continue;
        }

        // Ensure parent section exists (some acts emit Odstavec directly without a Paragraf wrapper)
        let sec_idx = if let Some(&idx) = sec_index_by_key.get(&(unit_key.clone(), in_annex)) {
            idx
        } else {
            let idx = sections.len();
            sections.push(Section {
                unit_key: unit_key.clone(),
                designation: sec_desig.clone(),
                num: num.clone(),
                is_article,
                in_annex,
                status,
                anchor: if subpath.is_empty() {
                    anchor.clone()
                } else {
                    if is_article {
                        format!("cl_{num}")
                    } else {
                        format!("par_{num}")
                    }
                },
                eli: frag.eli.clone(),
                citation: format!("{sec_desig} {citation}"),
                text: String::new(),
                subdivisions: Vec::new(),
                refs: Vec::new(),
                has_us_ruling: false,
                has_derogation: false,
                has_consolidation_conflict: false,
                eu_refs: Vec::new(),
            });
            sec_index_by_key.insert((unit_key.clone(), in_annex), idx);
            idx
        };

        if subpath.is_empty() {
            // Continuation text or heading inside the section itself
            let sec = &mut sections[sec_idx];
            if !plain.is_empty() {
                if !sec.text.is_empty() {
                    sec.text.push(' ');
                }
                sec.text.push_str(&plain);
            }
            sec.refs.extend(refs);
            sec.has_us_ruling |= frag.ma_nalezy_us;
            sec.has_derogation |= frag.ma_derogace;
            sec.has_consolidation_conflict |= frag.ma_konsolidacni_konflikty;
            for er in eu_refs {
                if !sec.eu_refs.contains(&er) {
                    sec.eu_refs.push(er);
                }
            }
        } else {
            let sub_desig = extract_leading_var(xhtml)
                .unwrap_or_else(|| subpath.rsplit('/').next().unwrap_or(&subpath).to_string());
            sections[sec_idx].subdivisions.push(Subdivision {
                path: subpath,
                kind: kind.to_string(),
                designation: sub_desig,
                status,
                anchor,
                eli: frag.eli.clone(),
                citation: frag_citation,
                text: plain,
                refs,
                has_us_ruling: frag.ma_nalezy_us,
                has_derogation: frag.ma_derogace,
                has_consolidation_conflict: frag.ma_konsolidacni_konflikty,
                eu_refs,
            });
        }
    }

    Act {
        collection: collection.to_string(),
        year,
        number: number.to_string(),
        citation: citation.to_string(),
        title: title.to_string(),
        version_stale_url: version_stale_url.to_string(),
        version_date,
        sections,
        defined_terms,
    }
}

fn extract_leading_var(xhtml: &str) -> Option<String> {
    static VAR_RE: OnceLock<Regex> = OnceLock::new();
    let re = VAR_RE.get_or_init(|| Regex::new(r"<var[^>]*>(.*?)</var>").unwrap());
    let cap = re.captures(xhtml)?;
    let txt = strip_xhtml(&cap[1]);
    if txt.is_empty() {
        None
    } else {
        Some(txt)
    }
}
