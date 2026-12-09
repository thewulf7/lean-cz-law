use czlaw::check::check_corpus;
use czlaw::export::export_all;
use czlaw::gen_lean::{escape_lean_string, generate_lean_files};
use czlaw::model::{Corpus, Manifest, RepealedAct, STARTER_ACTS};
use czlaw::parse::{
    extract_link_texts, parse_act_fragments, parse_eli, parse_stale_url, strip_xhtml, SbrFragment,
    SbrOdkaz, SbrOdkazCil,
};
use rusqlite::Connection;
use std::collections::BTreeMap;
use std::fs;
use tempfile::tempdir;

fn empty_manifest_with_repealed() -> Manifest {
    let mut repealed_map = BTreeMap::new();
    repealed_map.insert(
        "sb/1964/40".to_string(),
        RepealedAct {
            collection: "sb".to_string(),
            year: 1964,
            number: "40".to_string(),
            citation: "40/1964 Sb.".to_string(),
            title: "Občanský zákoník (zrušený)".to_string(),
            effective_to: Some("2013-12-31".to_string()),
            repealed_on: Some("2014-01-01".to_string()),
        },
    );
    Manifest {
        generated_at: "2026-12-09T00:00:00Z".to_string(),
        as_of_date: "2026-12-09".to_string(),
        total_acts: 46136,
        in_force_pravpred_count: 8954,
        in_force_laws_count: 3280,
        in_force_acts: vec![],
        repealed_map,
    }
}

#[test]
fn test_starter_acts_count_and_contents() {
    assert_eq!(STARTER_ACTS.len(), 18);
    assert!(STARTER_ACTS.contains(&("sb", 1993, "1")));
    assert!(STARTER_ACTS.contains(&("sb", 1993, "2")));
    assert!(STARTER_ACTS.contains(&("sb", 2012, "89")));
    assert!(STARTER_ACTS.contains(&("sb", 2021, "283")));
}

#[test]
fn test_parse_xhtml_and_stale_urls() {
    let xhtml = r##"<var>(4)</var> <czechvoc-termin koncept-id="275121">Zaměstnavatel</czechvoc-termin> podle <a data-odkaz-id="155160163" href="#" class="ext_odkaz">§ 22 odst. 1</a>&nbsp;zákona."##;
    let plain = strip_xhtml(xhtml);
    assert_eq!(plain, "(4) Zaměstnavatel podle § 22 odst. 1 zákona.");

    let links = extract_link_texts(xhtml);
    assert_eq!(
        links.get(&155160163).map(String::as_str),
        Some("§ 22 odst. 1")
    );

    let p1 = parse_stale_url("/sb/2006/262/2026-11-01#par_77-odst_5-pism_a").unwrap();
    assert_eq!(p1.year, 2006);
    assert_eq!(p1.number, "262");
    assert_eq!(p1.unit_key, "s77");
    assert_eq!(p1.subpath, "5/a");

    let p2 = parse_stale_url("/sb/2012/89#par_22-odst_1").unwrap();
    assert_eq!(p2.year, 2012);
    assert_eq!(p2.number, "89");
    assert_eq!(p2.unit_key, "s22");
    assert_eq!(p2.subpath, "1");
}

#[test]
fn test_listina_prilohy_parsing() {
    // 2/1993 Sb. (Listina základních práv a svobod) places its operative articles under /dokument/prilohy/...
    let frags = vec![
        SbrFragment {
            id: 1,
            eli: "/eli/cz/sb/1993/2/2021-10-01/dokument/prilohy/hlava_1/cl_1".to_string(),
            stale_url: "/sb/1993/2/2021-10-01#prilohy-cl_1".to_string(),
            kod_typu_fragmentu: "Clanek".to_string(),
            hloubka: 3,
            xhtml: Some("<var>Čl. 1</var>".to_string()),
            uplna_citace: Some("Čl. 1 Listiny základních práv a svobod".to_string()),
            zkracena_citace: Some("Čl. 1 usnesení č. 2/1993 Sb.".to_string()),
            je_ucinny: true,
            odkazy_z_fragmentu: vec![],
        },
        SbrFragment {
            id: 2,
            eli: "/eli/cz/sb/1993/2/2021-10-01/dokument/prilohy/hlava_1/cl_1/odst_1".to_string(),
            stale_url: "/sb/1993/2/2021-10-01#prilohy-cl_1-odst_1".to_string(),
            kod_typu_fragmentu: "Odstavec_Dc".to_string(),
            hloubka: 4,
            xhtml: Some(
                "<var>(1)</var> Lidé jsou svobodní a rovní v důstojnosti i v právech.".to_string(),
            ),
            uplna_citace: None,
            zkracena_citace: Some("Čl. 1 odst. 1 usnesení č. 2/1993 Sb.".to_string()),
            je_ucinny: true,
            odkazy_z_fragmentu: vec![],
        },
    ];

    let (u, s, in_annex) = parse_eli(&frags[1].eli);
    assert_eq!(u, "c1");
    assert_eq!(s, "1");
    assert!(in_annex);

    let act = parse_act_fragments(
        "sb",
        1993,
        "2",
        "2/1993 Sb.",
        "Listina základních práv a svobod",
        "/sb/1993/2/2021-10-01",
        Some("2021-10-01".to_string()),
        &frags,
    );
    assert_eq!(act.sections.len(), 1);
    assert!(act.sections[0].in_annex);
    assert!(act.sections[0].is_article);
    assert_eq!(act.sections[0].unit_key, "c1");
    assert_eq!(act.sections[0].subdivisions.len(), 1);
    assert_eq!(act.sections[0].subdivisions[0].path, "1");
    assert!(act.sections[0].subdivisions[0]
        .text
        .contains("svobodní a rovní"));
}

#[test]
fn test_all_five_fault_families() {
    let frags = vec![
        // § 1: danglingRef (§ 999), refToInactive (40/1964 Sb. & § 2 repealed), wrongReference (self-ref + level slip)
        SbrFragment {
            id: 10,
            eli: "/eli/cz/sb/2020/100/2026-01-01/dokument/norma/par_1".to_string(),
            stale_url: "/sb/2020/100/2026-01-01#par_1".to_string(),
            kod_typu_fragmentu: "Paragraf".to_string(),
            hloubka: 2,
            xhtml: Some("<var>§ 1</var>".to_string()),
            uplna_citace: None,
            zkracena_citace: Some("§ 1 zákona č. 100/2020 Sb.".to_string()),
            je_ucinny: true,
            odkazy_z_fragmentu: vec![],
        },
        SbrFragment {
            id: 11,
            eli: "/eli/cz/sb/2020/100/2026-01-01/dokument/norma/par_1/odst_1".to_string(),
            stale_url: "/sb/2020/100/2026-01-01#par_1-odst_1".to_string(),
            kod_typu_fragmentu: "Odstavec_Dc".to_string(),
            hloubka: 3,
            xhtml: Some(
                r##"<var>(1)</var> Postupuje se podle <a data-odkaz-id="1" href="#">§ 999</a>, dále podle <a data-odkaz-id="2" href="#">zákona č. 40/1964 Sb.</a>, dále podle <a data-odkaz-id="3" href="#">§ 2</a> a podle <a data-odkaz-id="4" href="#">§ 1 odst. 1</a> a písm. 2."##
                    .to_string(),
            ),
            uplna_citace: None,
            zkracena_citace: Some("§ 1 odst. 1 zákona č. 100/2020 Sb.".to_string()),
            je_ucinny: true,
            odkazy_z_fragmentu: vec![
                SbrOdkaz {
                    odkaz_id: 1,
                    odkaz_base_id: 1,
                    kod_typu_vazby_odkazu: "INTUSTAN".to_string(),
                    cil: Some(SbrOdkazCil {
                        stale_url: Some("/sb/2020/100/2026-01-01#par_999".to_string()),
                    }),
                },
                SbrOdkaz {
                    odkaz_id: 2,
                    odkaz_base_id: 2,
                    kod_typu_vazby_odkazu: "JINYPRED".to_string(),
                    cil: Some(SbrOdkazCil {
                        stale_url: Some("/sb/1964/40".to_string()),
                    }),
                },
                SbrOdkaz {
                    odkaz_id: 3,
                    odkaz_base_id: 3,
                    kod_typu_vazby_odkazu: "INTUSTAN".to_string(),
                    cil: Some(SbrOdkazCil {
                        stale_url: Some("/sb/2020/100/2026-01-01#par_2".to_string()),
                    }),
                },
                SbrOdkaz {
                    odkaz_id: 4,
                    odkaz_base_id: 4,
                    kod_typu_vazby_odkazu: "INTUSTAN".to_string(),
                    cil: Some(SbrOdkazCil {
                        stale_url: Some("/sb/2020/100/2026-01-01#par_1-odst_1".to_string()),
                    }),
                },
            ],
        },
        // Duplicate (1) + gap to (3) inside § 1 -> numbering: duplicateDesignation + designationGap
        SbrFragment {
            id: 12,
            eli: "/eli/cz/sb/2020/100/2026-01-01/dokument/norma/par_1/odst_1".to_string(),
            stale_url: "/sb/2020/100/2026-01-01#par_1-odst_1".to_string(),
            kod_typu_fragmentu: "Odstavec_Dc".to_string(),
            hloubka: 3,
            // Wording: unbalanced paren, unbalanced quote, repeated word, figureSlip
            xhtml: Some(
                "<var>(1)</var> Úřad úřad uloží pokutu ve výši pět (7) tisíc (neuzavřená závorka a „neuzavřená uvozovka."
                    .to_string(),
            ),
            uplna_citace: None,
            zkracena_citace: Some("§ 1 odst. 1 zákona č. 100/2020 Sb.".to_string()),
            je_ucinny: true,
            odkazy_z_fragmentu: vec![],
        },
        SbrFragment {
            id: 13,
            eli: "/eli/cz/sb/2020/100/2026-01-01/dokument/norma/par_1/odst_3".to_string(),
            stale_url: "/sb/2020/100/2026-01-01#par_1-odst_3".to_string(),
            kod_typu_fragmentu: "Odstavec_Dc".to_string(),
            hloubka: 3,
            // Outdated: expired deadline + staleName (okresní úřad, Kčs)
            xhtml: Some(
                "<var>(3)</var> Okresní úřad je povinen předložit zprávu do 31. prosince 2018 a uhradit 500 Kčs."
                    .to_string(),
            ),
            uplna_citace: None,
            zkracena_citace: Some("§ 1 odst. 3 zákona č. 100/2020 Sb.".to_string()),
            je_ucinny: true,
            odkazy_z_fragmentu: vec![],
        },
        // § 2 repealed
        SbrFragment {
            id: 20,
            eli: "/eli/cz/sb/2020/100/2026-01-01/dokument/norma/par_2".to_string(),
            stale_url: "/sb/2020/100/2026-01-01#par_2".to_string(),
            kod_typu_fragmentu: "Paragraf".to_string(),
            hloubka: 2,
            xhtml: Some("<var>§ 2</var> zrušen".to_string()),
            uplna_citace: None,
            zkracena_citace: Some("§ 2 zákona č. 100/2020 Sb.".to_string()),
            je_ucinny: false,
            odkazy_z_fragmentu: vec![],
        },
        // § 4 (creates section gap § 3!) with logic faults: circular definition, conflicting definition, impossibleRule, invertedRule, contradiction
        SbrFragment {
            id: 40,
            eli: "/eli/cz/sb/2020/100/2026-01-01/dokument/norma/par_4".to_string(),
            stale_url: "/sb/2020/100/2026-01-01#par_4".to_string(),
            kod_typu_fragmentu: "Paragraf".to_string(),
            hloubka: 2,
            xhtml: Some("<var>§ 4</var>".to_string()),
            uplna_citace: None,
            zkracena_citace: Some("§ 4 zákona č. 100/2020 Sb.".to_string()),
            je_ucinny: true,
            odkazy_z_fragmentu: vec![],
        },
        SbrFragment {
            id: 41,
            eli: "/eli/cz/sb/2020/100/2026-01-01/dokument/norma/par_4/odst_1".to_string(),
            stale_url: "/sb/2020/100/2026-01-01#par_4-odst_1".to_string(),
            kod_typu_fragmentu: "Odstavec_Dc".to_string(),
            hloubka: 3,
            xhtml: Some(
                "<var>(1)</var> Správní orgán provádějící kontrolu subjektu podle tohoto zákona (dále jen „kontrolní orgán“) a osoba, kterou kontroluje kontrolní orgán (dále jen „kontrolovaná osoba“). Lhůta činí nejméně 30 dnů a nejvýše 10 dnů. Hodnota je více než 50 a méně než 20. Žadatel nesmí podat žádost a současně je povinen podat žádost."
                    .to_string(),
            ),
            uplna_citace: None,
            zkracena_citace: Some("§ 4 odst. 1 zákona č. 100/2020 Sb.".to_string()),
            je_ucinny: true,
            odkazy_z_fragmentu: vec![],
        },
        SbrFragment {
            id: 42,
            eli: "/eli/cz/sb/2020/100/2026-01-01/dokument/norma/par_4/odst_2".to_string(),
            stale_url: "/sb/2020/100/2026-01-01#par_4-odst_2".to_string(),
            kod_typu_fragmentu: "Odstavec_Dc".to_string(),
            hloubka: 3,
            xhtml: Some(
                "<var>(2)</var> Soukromý auditor vybraný obcí k finančnímu přezkumu (dále jen „kontrolní orgán“). Oprávněná kontrolovaná osoba předkládá doklady (dále jen „kontrolní orgán“)."
                    .to_string(),
            ),
            uplna_citace: None,
            zkracena_citace: Some("§ 4 odst. 2 zákona č. 100/2020 Sb.".to_string()),
            je_ucinny: true,
            odkazy_z_fragmentu: vec![],
        },
    ];

    let act = parse_act_fragments(
        "sb",
        2020,
        "100",
        "100/2020 Sb.",
        "Testovací zákon",
        "/sb/2020/100/2026-01-01",
        Some("2026-01-01".to_string()),
        &frags,
    );

    let corpus = Corpus {
        generated_at: "2026-12-09T00:00:00Z".to_string(),
        corpus_name: "test".to_string(),
        acts: vec![act],
    };
    let manifest = empty_manifest_with_repealed();
    let mut faults = check_corpus(&corpus, &manifest);

    let kinds: Vec<&str> = faults.iter().map(|f| f.kind.as_str()).collect();
    // Reference family
    assert!(kinds.contains(&"danglingRef"), "missing danglingRef in {kinds:?}");
    assert!(kinds.contains(&"refToInactive"), "missing refToInactive in {kinds:?}");
    assert!(kinds.contains(&"wrongReference"), "missing wrongReference in {kinds:?}");
    // Numbering family
    assert!(
        kinds.contains(&"duplicateDesignation"),
        "missing duplicateDesignation in {kinds:?}"
    );
    assert!(kinds.contains(&"designationGap"), "missing designationGap in {kinds:?}");
    // Wording family
    assert!(kinds.contains(&"punctuation"), "missing punctuation in {kinds:?}");
    assert!(kinds.contains(&"extraWord"), "missing extraWord in {kinds:?}");
    assert!(kinds.contains(&"figureSlip"), "missing figureSlip in {kinds:?}");
    // Logic family
    assert!(
        kinds.contains(&"conflictingDefinition"),
        "missing conflictingDefinition in {kinds:?}"
    );
    assert!(kinds.contains(&"impossibleRule"), "missing impossibleRule in {kinds:?}");
    assert!(kinds.contains(&"invertedRule"), "missing invertedRule in {kinds:?}");
    assert!(kinds.contains(&"contradiction"), "missing contradiction in {kinds:?}");
    // Outdated family
    assert!(kinds.contains(&"expired"), "missing expired in {kinds:?}");
    assert!(kinds.contains(&"staleName"), "missing staleName in {kinds:?}");

    // Verify all 5 families present and e-sbirka.cz URLs populated
    for fam in ["reference", "numbering", "wording", "logic", "outdated"] {
        assert!(
            faults.iter().any(|f| f.family == fam),
            "missing family {fam}"
        );
    }
    assert!(faults
        .iter()
        .all(|f| f.official_url.starts_with("https://www.e-sbirka.cz/sb/")));

    // Exercise Lean codegen and export end-to-end in a temp dir
    let dir = tempdir().unwrap();
    let stats = generate_lean_files(dir.path(), &corpus, &mut faults).unwrap();
    assert_eq!(stats.acts_emitted, 1);
    assert!(dir.path().join("CzLaw/Acts/A2020_100/S0.lean").exists());
    assert!(dir.path().join("CzLaw/Acts/A2020_100/Index.lean").exists());
    assert!(dir.path().join("CzLaw/Structure.lean").exists());
    assert!(dir.path().join("CzLaw/Faults.lean").exists());
    assert!(dir.path().join("CzLaw/Faults/DanglingRef/F0.lean").exists());

    let s0 = fs::read_to_string(dir.path().join("CzLaw/Acts/A2020_100/S0.lean")).unwrap();
    assert!(s0.contains("noncomputable def s1 : Sec"));
    assert!(s0.contains("by decide +kernel"));

    let f0 = fs::read_to_string(dir.path().join("CzLaw/Faults/DanglingRef/F0.lean")).unwrap();
    assert!(f0.contains("theorem ok0 :"));
    assert!(f0.contains("by decide +kernel"));
    assert!(f0.contains("noncomputable def all : List Fault"));
    assert!(faults.iter().all(|f| !f.lean_decl.is_empty() && !f.lean_file.is_empty()));

    // Exercise export
    export_all(dir.path(), &faults).unwrap();
    for rel in [
        "results/faults.csv",
        "results/faults.jsonl",
        "results/faults.json",
        "results/faults.sqlite",
        "results/by-family/reference.csv",
        "results/by-family/numbering.jsonl",
        "results/by-family/wording.json",
        "results/by-family/logic.csv",
        "results/by-family/outdated.json",
        "results/proved.csv",
        "results/proved.jsonl",
        "results/mechanical.csv",
        "results/mechanical.jsonl",
        "results/logical.csv",
        "results/logical.jsonl",
        "results/summary.csv",
        "results/summary.json",
        "results/SCHEMA.md",
    ] {
        assert!(dir.path().join(rel).exists(), "missing export {rel}");
    }

    // Verify SQLite row count and 21-column CSV header
    let conn = Connection::open(dir.path().join("results/faults.sqlite")).unwrap();
    let count: i64 = conn
        .query_row("SELECT COUNT(*) FROM faults", [], |r| r.get(0))
        .unwrap();
    assert_eq!(count as usize, faults.len());

    let csv_head = fs::read_to_string(dir.path().join("results/faults.csv"))
        .unwrap()
        .lines()
        .next()
        .unwrap()
        .to_string();
    assert_eq!(csv_head.split(',').count(), 21);
}

#[test]
fn test_lean_string_escaping() {
    let raw = "„Ústava“\nřádek 2\t\"citace\" \\ konec";
    let esc = escape_lean_string(raw);
    assert_eq!(esc, "„Ústava“\\nřádek 2\\t\\\"citace\\\" \\\\ konec");
}

#[test]
fn test_circular_definitions_and_manifest_gz() {
    use czlaw::fetch::build_manifest_from_gz;
    use flate2::write::GzEncoder;
    use flate2::Compression;
    use std::io::Write;

    // 1. Test mutual circularity (A -> B -> A)
    let frags = vec![
        SbrFragment {
            id: 1,
            eli: "/eli/cz/sb/2022/50/2026-01-01/dokument/norma/par_1".to_string(),
            stale_url: "/sb/2022/50/2026-01-01#par_1".to_string(),
            kod_typu_fragmentu: "Paragraf".to_string(),
            hloubka: 2,
            xhtml: Some(
                "<var>§ 1</var> Provozovatelem je držitel povolení podle tohoto zákona (dále jen „provozovatel“)."
                    .to_string(),
            ),
            uplna_citace: None,
            zkracena_citace: Some("§ 1 zákona č. 50/2022 Sb.".to_string()),
            je_ucinny: true,
            odkazy_z_fragmentu: vec![],
        },
        SbrFragment {
            id: 2,
            eli: "/eli/cz/sb/2022/50/2026-01-01/dokument/norma/par_2".to_string(),
            stale_url: "/sb/2022/50/2026-01-01#par_2".to_string(),
            kod_typu_fragmentu: "Paragraf".to_string(),
            hloubka: 2,
            xhtml: Some(
                "<var>§ 2</var> Držitelem povolení je provozovatel zapsaný v rejstříku (dále jen „držitel povolení“)."
                    .to_string(),
            ),
            uplna_citace: None,
            zkracena_citace: Some("§ 2 zákona č. 50/2022 Sb.".to_string()),
            je_ucinny: true,
            odkazy_z_fragmentu: vec![],
        },
    ];
    let act = parse_act_fragments(
        "sb",
        2022,
        "50",
        "50/2022 Sb.",
        "Zákon o oběhu",
        "/sb/2022/50/2026-01-01",
        Some("2026-01-01".to_string()),
        &frags,
    );
    let corpus = Corpus {
        generated_at: "2026-12-09T00:00:00Z".to_string(),
        corpus_name: "test".to_string(),
        acts: vec![act],
    };
    let faults = check_corpus(&corpus, &empty_manifest_with_repealed());
    assert!(
        faults.iter().any(|f| f.kind == "circular"),
        "expected circular fault, got {:?}",
        faults.iter().map(|f| &f.kind).collect::<Vec<_>>()
    );

    // 2. Test build_manifest_from_gz with 1 in-force act and 1 repealed act
    let dir = tempdir().unwrap();
    let p002 = dir.path().join("002PravniAkt.json.gz");
    let p006 = dir.path().join("006PravniAktMetadata.json.gz");

    let j002 = r#"{"položky":[
        {"akt-iri":"esel-esb:eli/cz/sb/2012/89","akt-číslo-předpisu":"89","akt-rok-předpisu":2012,"akt-sbírka-kód":"sb","akt-citace":"89/2012 Sb.","akt-název-vyhlášený":"Občanský zákoník"},
        {"akt-iri":"esel-esb:eli/cz/sb/1964/40","akt-číslo-předpisu":"40","akt-rok-předpisu":1964,"akt-sbírka-kód":"sb","akt-citace":"40/1964 Sb.","akt-název-vyhlášený":"Starý OZ"}
    ]}"#;
    let j006 = r#"{"položky":[
        {"akt-iri":"esel-esb:eli/cz/sb/2012/89","akt-citace":"89/2012 Sb.","metadata-id":10,"metadata-cislo-predpisu":"89","metadata-rok-předpisu":2012,"metadata-název":"Občanský zákoník","metadata-datum-účinnosti-od":"2014-01-01","metadata-datum-účinnosti-do":null,"metadata-datum-zrušení":null,"cis-esb-typ-právní-akt-položka":"PRAVPRED","cis-esb-podtyp-právní-akt-položka":"ZAKON"},
        {"akt-iri":"esel-esb:eli/cz/sb/1964/40","akt-citace":"40/1964 Sb.","metadata-id":11,"metadata-cislo-predpisu":"40","metadata-rok-předpisu":1964,"metadata-název":"Starý OZ","metadata-datum-účinnosti-od":"1964-04-01","metadata-datum-účinnosti-do":"2013-12-31","metadata-datum-zrušení":"2014-01-01","cis-esb-typ-právní-akt-položka":"PRAVPRED","cis-esb-podtyp-právní-akt-položka":"ZAKON"}
    ]}"#;

    for (path, payload) in [(&p002, j002), (&p006, j006)] {
        let f = fs::File::create(path).unwrap();
        let mut enc = GzEncoder::new(f, Compression::default());
        enc.write_all(payload.as_bytes()).unwrap();
        enc.finish().unwrap();
    }

    let manifest = build_manifest_from_gz(&p002, &p006, "2026-12-09").unwrap();
    assert_eq!(manifest.total_acts, 2);
    assert_eq!(manifest.in_force_pravpred_count, 1);
    assert_eq!(manifest.in_force_laws_count, 1);
    assert!(manifest.repealed_map.contains_key("sb/1964/40"));
}
