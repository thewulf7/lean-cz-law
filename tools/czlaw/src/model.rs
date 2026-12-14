use serde::{Deserialize, Serialize};
use sha2::{Digest, Sha256};
use std::collections::{BTreeMap, HashMap};

/// Exact 21 starter acts specified for `--corpus starter`.
pub const STARTER_ACTS: &[(&str, i32, &str)] = &[
    ("sb", 1993, "1"),   // Ústava ČR
    ("sb", 1993, "2"),   // Listina základních práv a svobod
    ("sb", 1998, "110"), // Ústavní zákon o bezpečnosti ČR
    ("sb", 2012, "89"),  // Občanský zákoník
    ("sb", 2012, "90"),  // Zákon o obchodních korporacích
    ("sb", 2009, "40"),  // Trestní zákoník
    ("sb", 2006, "262"), // Zákoník práce
    ("sb", 1963, "99"),  // Občanský soudní řád
    ("sb", 1961, "141"), // Trestní řád
    ("sb", 2004, "500"), // Správní řád
    ("sb", 2006, "182"), // Insolvenční zákon
    ("sb", 2009, "280"), // Daňový řád
    ("sb", 1992, "586"), // Zákon o daních z příjmů
    ("sb", 1999, "106"), // Zákon o svobodném přístupu k informacím
    ("sb", 2019, "110"), // Zákon o zpracování osobních údajů
    ("sb", 2000, "128"), // Zákon o obcích
    ("sb", 2000, "129"), // Zákon o krajích
    ("sb", 2021, "283"), // Stavební zákon
    ("sb", 2022, "65"),  // Lex Ukrajina (vč. § 7x–7y novely 24/2025 Sb.)
    ("sb", 2013, "186"), // Zákon o státním občanství ČR
    ("sb", 1999, "326"), // Zákon o pobytu cizinců na území ČR
];

#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub enum Status {
    InForce,
    Repealed,
    Omitted,
    Transferred,
    Renumbered,
    Reserved,
    Vacant,
    Unknown,
}

impl Status {
    pub fn is_live(self) -> bool {
        matches!(self, Status::InForce)
    }

    pub fn lean_ctor(self) -> &'static str {
        match self {
            Status::InForce => ".inForce",
            Status::Repealed => ".repealed",
            Status::Omitted => ".omitted",
            Status::Transferred => ".transferred",
            Status::Renumbered => ".renumbered",
            Status::Reserved => ".reserved",
            Status::Vacant => ".vacant",
            Status::Unknown => ".unknown",
        }
    }
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct ActMeta {
    pub collection: String, // "sb"
    pub year: i32,
    pub number: String,
    pub citation: String, // e.g. "89/2012 Sb."
    pub title: String,
    pub iri: String,
    pub typ: String,    // e.g. "PRAVPRED"
    pub podtyp: String, // e.g. "ZAKON", "ZAKONUST"
    pub effective_from: Option<String>,
    pub effective_to: Option<String>,
    pub repealed_on: Option<String>,
}

impl ActMeta {
    pub fn key(&self) -> String {
        format!("{}/{}/{}", self.collection, self.year, self.number)
    }

    pub fn stale_url(&self) -> String {
        format!("/{}/{}/{}", self.collection, self.year, self.number)
    }
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct RepealedAct {
    pub collection: String,
    pub year: i32,
    pub number: String,
    pub citation: String,
    pub title: String,
    pub effective_to: Option<String>,
    pub repealed_on: Option<String>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct Manifest {
    pub generated_at: String,
    pub as_of_date: String,
    pub total_acts: usize,
    pub in_force_pravpred_count: usize,
    pub in_force_laws_count: usize,
    #[serde(default)]
    pub treaties_in_force: usize,
    pub in_force_acts: Vec<ActMeta>,
    /// Keyed by "sb/<year>/<num>" (e.g. "sb/1964/40")
    pub repealed_map: BTreeMap<String, RepealedAct>,
    /// Keyed by "sm/<year>/<num>" (or "<col>/<year>/<num>") for repealed international treaties
    #[serde(default)]
    pub repealed_treaties: HashMap<String, RepealedAct>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct Corpus {
    pub generated_at: String,
    pub corpus_name: String,
    pub acts: Vec<Act>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct Act {
    pub collection: String,
    pub year: i32,
    pub number: String,
    pub citation: String,
    pub title: String,
    pub version_stale_url: String,
    pub version_date: Option<String>,
    pub sections: Vec<Section>,
    pub defined_terms: Vec<DefinedTerm>,
}

impl Act {
    pub fn key(&self) -> String {
        format!("{}/{}/{}", self.collection, self.year, self.number)
    }

    pub fn lean_module_name(&self) -> String {
        let num_part = ascii_ident_fragment(&self.number);
        let num_clean = num_part.trim_start_matches('_');
        format!("A{}_{}", self.year, num_clean)
    }

    pub fn prefix(&self) -> String {
        format!("/cz/{}/{}/{}/", self.collection, self.year, self.number)
    }
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct Section {
    /// Canonical unit key, e.g. "s1", "s1a", "c1" (for Čl. 1)
    pub unit_key: String,
    /// Human designation, e.g. "§ 1", "Čl. 1"
    pub designation: String,
    /// Numeric part + suffix without symbol, e.g. "1", "1a"
    pub num: String,
    /// True if article (Čl.), false if section (§)
    pub is_article: bool,
    /// True if sourced from `/dokument/prilohy/...` (e.g. Listina 2/1993 Sb.)
    pub in_annex: bool,
    pub status: Status,
    /// Official anchor fragment, e.g. "par_1", "prilohy-cl_1"
    pub anchor: String,
    pub eli: String,
    pub citation: String,
    /// Heading or top-level text of the section
    pub text: String,
    pub subdivisions: Vec<Subdivision>,
    pub refs: Vec<RawRef>,
    #[serde(default)]
    pub has_us_ruling: bool,
    #[serde(default)]
    pub has_derogation: bool,
    #[serde(default)]
    pub has_consolidation_conflict: bool,
    #[serde(default)]
    pub eu_refs: Vec<String>,
}

impl Section {
    pub fn canonical_id(&self, act: &Act) -> String {
        canonical_provision_id(&act.collection, act.year, &act.number, &self.unit_key, "")
    }

    pub fn sub_index(&self, path: &str) -> Option<usize> {
        self.subdivisions.iter().position(|s| s.path == path)
    }
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct Subdivision {
    /// Slash-separated path, e.g. "1", "1/a", "1/a/2"
    pub path: String,
    /// Fragment kind from e-Sbírka, e.g. "Odstavec_Dc", "Pismeno_Lb", "Bod_Dd"
    pub kind: String,
    pub designation: String,
    pub status: Status,
    pub anchor: String,
    pub eli: String,
    pub citation: String,
    pub text: String,
    pub refs: Vec<RawRef>,
    #[serde(default)]
    pub has_us_ruling: bool,
    #[serde(default)]
    pub has_derogation: bool,
    #[serde(default)]
    pub has_consolidation_conflict: bool,
    #[serde(default)]
    pub eu_refs: Vec<String>,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "snake_case")]
pub enum RefOrigin {
    Structured,
    Regex,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct RawRef {
    pub origin: RefOrigin,
    /// e-Sbírka link type, e.g. "INTUSTAN", "JINEUSTAN", "JINYPRED", "REGEX"
    pub link_type: String,
    /// Exact Czech words matched/linked in source text
    pub words: String,
    /// Surrounding sentence or snippet for context
    pub context: String,
    /// Target act collection (default "sb")
    pub target_collection: String,
    /// Target act year
    pub target_year: i32,
    /// Target act number
    pub target_number: String,
    /// Target section unit key (e.g. "s22", "c1"), empty if act-level reference
    pub target_unit: String,
    /// Target subdivision path (e.g. "1/a"), empty if section-level or act-level
    pub target_subpath: String,
    /// Raw target staleUrl from e-Sbírka if available
    pub raw_target_url: String,
}

impl RawRef {
    pub fn target_act_key(&self) -> String {
        format!(
            "{}/{}/{}",
            self.target_collection, self.target_year, self.target_number
        )
    }

    pub fn target_provision_id(&self) -> String {
        if self.target_unit.is_empty() {
            format!(
                "/cz/{}/{}/{}",
                self.target_collection, self.target_year, self.target_number
            )
        } else {
            canonical_provision_id(
                &self.target_collection,
                self.target_year,
                &self.target_number,
                &self.target_unit,
                &self.target_subpath,
            )
        }
    }
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct DefinedTerm {
    pub term: String,
    pub term_normalized: String,
    pub section_unit: String,
    pub subpath: String,
    pub citation: String,
    pub anchor: String,
    pub defining_clause: String,
    pub scoped: bool,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash, PartialOrd, Ord, Serialize, Deserialize)]
#[serde(rename_all = "lowercase")]
pub enum Family {
    Reference,
    Numbering,
    Wording,
    Logic,
    Outdated,
}

impl Family {
    pub fn as_str(self) -> &'static str {
        match self {
            Family::Reference => "reference",
            Family::Numbering => "numbering",
            Family::Wording => "wording",
            Family::Logic => "logic",
            Family::Outdated => "outdated",
        }
    }

    pub fn all() -> &'static [Family] {
        &[
            Family::Reference,
            Family::Numbering,
            Family::Wording,
            Family::Logic,
            Family::Outdated,
        ]
    }
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash, PartialOrd, Ord, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub enum FaultKind {
    // reference
    DanglingRef,
    RefToInactive,
    WrongReference,
    // numbering
    DuplicateDesignation,
    DesignationGap,
    // wording
    WrongWord,
    MissingWord,
    ExtraWord,
    Punctuation,
    FigureSlip,
    // logic
    Contradiction,
    Gap,
    ImpossibleRule,
    Circular,
    ConflictingDefinition,
    InvertedRule,
    // outdated
    Expired,
    StaleName,
    HeldUnconstitutional,
}

impl FaultKind {
    pub fn as_str(self) -> &'static str {
        match self {
            FaultKind::DanglingRef => "danglingRef",
            FaultKind::RefToInactive => "refToInactive",
            FaultKind::WrongReference => "wrongReference",
            FaultKind::DuplicateDesignation => "duplicateDesignation",
            FaultKind::DesignationGap => "designationGap",
            FaultKind::WrongWord => "wrongWord",
            FaultKind::MissingWord => "missingWord",
            FaultKind::ExtraWord => "extraWord",
            FaultKind::Punctuation => "punctuation",
            FaultKind::FigureSlip => "figureSlip",
            FaultKind::Contradiction => "contradiction",
            FaultKind::Gap => "gap",
            FaultKind::ImpossibleRule => "impossibleRule",
            FaultKind::Circular => "circular",
            FaultKind::ConflictingDefinition => "conflictingDefinition",
            FaultKind::InvertedRule => "invertedRule",
            FaultKind::Expired => "expired",
            FaultKind::StaleName => "staleName",
            FaultKind::HeldUnconstitutional => "heldUnconstitutional",
        }
    }

    pub fn pascal_case(self) -> &'static str {
        match self {
            FaultKind::DanglingRef => "DanglingRef",
            FaultKind::RefToInactive => "RefToInactive",
            FaultKind::WrongReference => "WrongReference",
            FaultKind::DuplicateDesignation => "DuplicateDesignation",
            FaultKind::DesignationGap => "DesignationGap",
            FaultKind::WrongWord => "WrongWord",
            FaultKind::MissingWord => "MissingWord",
            FaultKind::ExtraWord => "ExtraWord",
            FaultKind::Punctuation => "Punctuation",
            FaultKind::FigureSlip => "FigureSlip",
            FaultKind::Contradiction => "Contradiction",
            FaultKind::Gap => "Gap",
            FaultKind::ImpossibleRule => "ImpossibleRule",
            FaultKind::Circular => "Circular",
            FaultKind::ConflictingDefinition => "ConflictingDefinition",
            FaultKind::InvertedRule => "InvertedRule",
            FaultKind::Expired => "Expired",
            FaultKind::StaleName => "StaleName",
            FaultKind::HeldUnconstitutional => "HeldUnconstitutional",
        }
    }

    pub fn family(self) -> Family {
        match self {
            FaultKind::DanglingRef | FaultKind::RefToInactive | FaultKind::WrongReference => {
                Family::Reference
            }
            FaultKind::DuplicateDesignation | FaultKind::DesignationGap => Family::Numbering,
            FaultKind::WrongWord
            | FaultKind::MissingWord
            | FaultKind::ExtraWord
            | FaultKind::Punctuation
            | FaultKind::FigureSlip => Family::Wording,
            FaultKind::Contradiction
            | FaultKind::Gap
            | FaultKind::ImpossibleRule
            | FaultKind::Circular
            | FaultKind::ConflictingDefinition
            | FaultKind::InvertedRule => Family::Logic,
            FaultKind::Expired | FaultKind::StaleName | FaultKind::HeldUnconstitutional => {
                Family::Outdated
            }
        }
    }
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash, PartialOrd, Ord, Serialize, Deserialize)]
#[serde(rename_all = "lowercase")]
pub enum Basis {
    Proved,
    Mechanical,
    Reading,
}

impl Basis {
    pub fn as_str(self) -> &'static str {
        match self {
            Basis::Proved => "proved",
            Basis::Mechanical => "mechanical",
            Basis::Reading => "reading",
        }
    }
}

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(tag = "type", rename_all = "camelCase")]
pub enum LeanEvidence {
    Missing {
        target_act: String,
        target_unit: String,
        target_subpath: String,
    },
    NotAmong {
        target_act: String,
        target_unit: String,
    },
    Inactive {
        target_act: String,
        target_unit: String,
        target_subpath: String,
    },
    Duplicate {
        subpath: String,
    },
    LevelSlip {
        target_desc: String,
    },
    Gap {
        prev: String,
        skipped: String,
        next: String,
    },
    Parens,
    CompilerNote {
        msg: String,
    },
    Reading {
        msg: String,
    },
    Overlap {
        other_act: String,
        other_unit: String,
        other_subpath: String,
        msg: String,
    },
    Held {
        case: String,
        holding: String,
    },
}

/// Canonical 21-column `SCHEMA.md` fault record, plus optional Lean evidence metadata.
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct FaultRecord {
    pub id: String,
    pub family: String,
    pub kind: String,
    pub basis: String,
    pub citation: String,
    pub provision_id: String,
    pub official_url: String,
    pub words: String,
    pub target_citation: String,
    pub target_id: String,
    pub explanation: String,
    pub severity: String,
    pub source: String,
    #[serde(rename = "where")]
    pub where_field: String,
    pub cause: String,
    pub shape: String,
    pub in_force: bool,
    pub lean_decl: String,
    pub lean_file: String,
    pub screen_note: String,
    pub featured: bool,
    /// Optional structured evidence for `czlaw gen-lean` (not part of the 21 CSV columns).
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub lean_evidence: Option<LeanEvidence>,
}

pub const SCHEMA_COLUMNS: &[&str] = &[
    "id",
    "family",
    "kind",
    "basis",
    "citation",
    "provision_id",
    "official_url",
    "words",
    "target_citation",
    "target_id",
    "explanation",
    "severity",
    "source",
    "where",
    "cause",
    "shape",
    "in_force",
    "lean_decl",
    "lean_file",
    "screen_note",
    "featured",
];

impl FaultRecord {
    pub fn csv_row(&self) -> Vec<String> {
        vec![
            self.id.clone(),
            self.family.clone(),
            self.kind.clone(),
            self.basis.clone(),
            self.citation.clone(),
            self.provision_id.clone(),
            self.official_url.clone(),
            self.words.clone(),
            self.target_citation.clone(),
            self.target_id.clone(),
            self.explanation.clone(),
            self.severity.clone(),
            self.source.clone(),
            self.where_field.clone(),
            self.cause.clone(),
            self.shape.clone(),
            if self.in_force {
                "true".to_string()
            } else {
                "false".to_string()
            },
            self.lean_decl.clone(),
            self.lean_file.clone(),
            self.screen_note.clone(),
            if self.featured {
                "true".to_string()
            } else {
                "false".to_string()
            },
        ]
    }
}

pub fn canonical_provision_id(
    collection: &str,
    year: i32,
    number: &str,
    unit_key: &str,
    subpath: &str,
) -> String {
    if subpath.is_empty() {
        format!("/cz/{collection}/{year}/{number}/{unit_key}")
    } else {
        format!("/cz/{collection}/{year}/{number}/{unit_key}/{subpath}")
    }
}

pub fn e_sbirka_url(collection: &str, year: i32, number: &str, anchor: &str) -> String {
    if anchor.is_empty() {
        format!("https://www.e-sbirka.cz/{collection}/{year}/{number}")
    } else {
        format!("https://www.e-sbirka.cz/{collection}/{year}/{number}#{anchor}")
    }
}

pub fn fault_id_hash(kind: &str, provision_id: &str, target_id: &str, words: &str) -> String {
    let mut hasher = Sha256::new();
    hasher.update(kind.as_bytes());
    hasher.update(b"|");
    hasher.update(provision_id.as_bytes());
    hasher.update(b"|");
    hasher.update(target_id.as_bytes());
    hasher.update(b"|");
    hasher.update(words.as_bytes());
    let digest = hasher.finalize();
    let hex: String = digest.iter().take(6).map(|b| format!("{b:02x}")).collect();
    format!("f_{hex}")
}

/// Convert any Czech/arbitrary identifier fragment into an ASCII-safe Lean identifier segment.
pub fn ascii_ident_fragment(s: &str) -> String {
    let mut out = String::with_capacity(s.len());
    for ch in s.chars() {
        let mapped = match ch {
            'a'..='z' | 'A'..='Z' | '0'..='9' => Some(ch),
            'á' | 'à' | 'ä' => Some('a'),
            'č' => Some('c'),
            'ď' => Some('d'),
            'é' | 'ě' => Some('e'),
            'í' => Some('i'),
            'ň' => Some('n'),
            'ó' | 'ö' => Some('o'),
            'ř' => Some('r'),
            'š' => Some('s'),
            'ť' => Some('t'),
            'ú' | 'ů' | 'ü' => Some('u'),
            'ý' => Some('y'),
            'ž' => Some('z'),
            'Á' | 'Ä' => Some('A'),
            'Č' => Some('C'),
            'Ď' => Some('D'),
            'É' | 'Ě' => Some('E'),
            'Í' => Some('I'),
            'Ň' => Some('N'),
            'Ó' | 'Ö' => Some('O'),
            'Ř' => Some('R'),
            'Š' => Some('S'),
            'Ť' => Some('T'),
            'Ú' | 'Ů' | 'Ü' => Some('U'),
            'Ý' => Some('Y'),
            'Ž' => Some('Z'),
            _ => Some('_'),
        };
        if let Some(c) = mapped {
            out.push(c);
        }
    }
    if out.is_empty() || out.chars().next().is_some_and(|c| c.is_ascii_digit()) {
        format!("_{out}")
    } else {
        out
    }
}
