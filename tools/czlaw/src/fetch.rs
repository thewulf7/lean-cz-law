use crate::model::{Act, ActMeta, Corpus, Manifest, RepealedAct, STARTER_ACTS};
use crate::parse::{parse_act_fragments, SbrFragment, SbrFragmentPage};
use anyhow::{anyhow, Context, Result};
use chrono::Utc;
use flate2::read::GzDecoder;
use reqwest::blocking::Client;
use serde::Deserialize;
use std::collections::{BTreeMap, HashMap};
use std::fs::{self, File};
use std::io::Read;
use std::path::{Path, PathBuf};
use std::thread;
use std::time::Duration;

const OPENDATA_BASE: &str = "https://opendata.eselpoint.gov.cz/datove-sady-esbirka";
const SBR_CACHE_BASE: &str = "https://e-sbirka.gov.cz/sbr-cache";
const API_BASE: &str = "https://api.e-sbirka.gov.cz";

#[derive(Debug, Clone)]
pub struct FetchOptions {
    pub root: PathBuf,
    pub corpus: String,
    pub acts: Option<String>,
    pub delay_ms: u64,
    pub refresh: bool,
    pub limit: Option<usize>,
    pub api_key: Option<String>,
}

#[derive(Debug, Deserialize)]
struct OpenDataWrapper<T> {
    #[serde(rename = "položky")]
    polozky: Vec<T>,
}

#[derive(Debug, Deserialize)]
struct Raw002Act {
    #[serde(rename = "akt-iri", default)]
    akt_iri: String,
    #[serde(rename = "iri", default)]
    iri: String,
    #[serde(rename = "akt-číslo-předpisu", default)]
    cislo: String,
    #[serde(rename = "akt-rok-předpisu", default)]
    rok: i32,
    #[serde(rename = "akt-sbírka-kód", default)]
    sbirka: String,
    #[serde(rename = "akt-citace", default)]
    citace: String,
    #[serde(rename = "akt-název-vyhlášený", default)]
    nazev: Option<String>,
}

#[derive(Debug, Deserialize)]
struct Raw006Meta {
    #[serde(rename = "akt-iri", default)]
    akt_iri: String,
    #[serde(rename = "akt-citace", default)]
    akt_citace: Option<String>,
    #[serde(rename = "metadata-id", default)]
    metadata_id: i64,
    #[serde(rename = "metadata-cislo-predpisu", default)]
    cislo: Option<String>,
    #[serde(rename = "metadata-rok-předpisu", default)]
    rok: Option<i32>,
    #[serde(rename = "metadata-název", default)]
    nazev: Option<String>,
    #[serde(rename = "metadata-datum-účinnosti-od", default)]
    ucinnost_od: Option<String>,
    #[serde(rename = "metadata-datum-účinnosti-do", default)]
    ucinnost_do: Option<String>,
    #[serde(rename = "metadata-datum-platnosti-do", default)]
    platnost_do: Option<String>,
    #[serde(rename = "metadata-datum-zrušení", default)]
    zruseni: Option<String>,
    #[serde(rename = "cis-esb-typ-právní-akt-položka", default)]
    typ: Option<String>,
    #[serde(rename = "cis-esb-podtyp-právní-akt-položka", default)]
    podtyp: Option<String>,
}

#[derive(Debug, Deserialize)]
struct SbrDocMeta {
    #[serde(rename = "staleUrl", default)]
    stale_url: String,
    #[serde(rename = "typZneni", default)]
    typ_zneni: Option<String>,
    #[serde(rename = "uplnaCitace", default)]
    uplna_citace: Option<String>,
    #[serde(rename = "nazev", default)]
    nazev: Option<String>,
    #[serde(rename = "datumUcinnostiOd", default)]
    datum_ucinnosti_od: Option<String>,
}

pub fn run_fetch(opts: &FetchOptions) -> Result<()> {
    let raw_dir = opts.root.join("build").join("raw");
    fs::create_dir_all(&raw_dir)?;

    let client = Client::builder()
        .timeout(Duration::from_secs(60))
        .user_agent("lean-cz-law/0.1 (czlaw CLI; +https://github.com/lean-cz-law)")
        .build()?;

    let p002 = raw_dir.join("002PravniAkt.json.gz");
    let p006 = raw_dir.join("006PravniAktMetadata.json.gz");

    download_cached(
        &client,
        &format!("{OPENDATA_BASE}/002PravniAkt.json.gz"),
        &p002,
        opts.refresh,
        None,
    )?;
    download_cached(
        &client,
        &format!("{OPENDATA_BASE}/006PravniAktMetadata.json.gz"),
        &p006,
        opts.refresh,
        None,
    )?;

    let today = Utc::now().format("%Y-%m-%d").to_string();
    let manifest = build_manifest_from_gz(&p002, &p006, &today)?;

    let manifest_path = opts.root.join("build").join("manifest.json");
    fs::write(&manifest_path, serde_json::to_string_pretty(&manifest)?)?;
    eprintln!(
        "[czlaw fetch] Manifest written: {} total acts, {} in-force PRAVPRED ({} core laws), {} treaties in force, {} repealed acts ({} repealed treaties) -> {}",
        manifest.total_acts,
        manifest.in_force_pravpred_count,
        manifest.in_force_laws_count,
        manifest.treaties_in_force,
        manifest.repealed_map.len(),
        manifest.repealed_treaties.len(),
        manifest_path.display()
    );

    let targets = resolve_targets(&manifest, &opts.corpus, opts.acts.as_deref(), opts.limit)?;
    eprintln!(
        "[czlaw fetch] Fetching {} target act(s) (corpus={}, delay={}ms)...",
        targets.len(),
        opts.corpus,
        opts.delay_ms
    );

    let acts_cache_dir = raw_dir.join("acts");
    fs::create_dir_all(&acts_cache_dir)?;

    let api_base = if opts.api_key.is_some() {
        API_BASE
    } else {
        SBR_CACHE_BASE
    };

    let mut fetched_acts: Vec<Act> = Vec::new();
    for (idx, target) in targets.iter().enumerate() {
        eprintln!(
            "  [{}/{}] {} ({})",
            idx + 1,
            targets.len(),
            target.citation,
            target.stale_url()
        );
        match fetch_one_act(
            &client,
            api_base,
            opts.api_key.as_deref(),
            target,
            &acts_cache_dir,
            opts.delay_ms,
            opts.refresh,
        ) {
            Ok(act) => {
                eprintln!(
                    "    -> {} sections, {} defined terms",
                    act.sections.len(),
                    act.defined_terms.len()
                );
                fetched_acts.push(act);
            }
            Err(err) => {
                eprintln!("    !! failed to fetch {}: {err:#}", target.citation);
            }
        }
    }

    let corpus = Corpus {
        generated_at: Utc::now().to_rfc3339(),
        corpus_name: if opts.acts.is_some() {
            "custom".to_string()
        } else {
            opts.corpus.clone()
        },
        acts: fetched_acts,
    };

    let corpus_path = opts.root.join("build").join("corpus.json");
    fs::write(&corpus_path, serde_json::to_string_pretty(&corpus)?)?;
    eprintln!(
        "[czlaw fetch] Corpus written: {} acts -> {}",
        corpus.acts.len(),
        corpus_path.display()
    );

    Ok(())
}

/// Build `Manifest` from `002PravniAkt.json.gz` and `006PravniAktMetadata.json.gz`.
pub fn build_manifest_from_gz(p002: &Path, p006: &Path, today: &str) -> Result<Manifest> {
    let raw002: OpenDataWrapper<Raw002Act> =
        read_json_gz(p002).with_context(|| format!("reading {}", p002.display()))?;
    let raw006: OpenDataWrapper<Raw006Meta> =
        read_json_gz(p006).with_context(|| format!("reading {}", p006.display()))?;

    let total_acts = raw002.polozky.len();

    let mut act_by_iri: HashMap<String, Raw002Act> = HashMap::with_capacity(total_acts);
    for a in raw002.polozky {
        let key = if !a.akt_iri.is_empty() {
            a.akt_iri.clone()
        } else {
            a.iri.clone()
        };
        act_by_iri.insert(key, a);
    }

    // Deduplicate 006 by `akt-iri`, keeping highest `metadata-id`
    let mut latest_meta: HashMap<String, Raw006Meta> = HashMap::with_capacity(raw006.polozky.len());
    for m in raw006.polozky {
        let key = m.akt_iri.clone();
        match latest_meta.get(&key) {
            Some(existing) if existing.metadata_id >= m.metadata_id => {}
            _ => {
                latest_meta.insert(key, m);
            }
        }
    }

    let mut in_force_acts: Vec<ActMeta> = Vec::new();
    let mut repealed_map: BTreeMap<String, RepealedAct> = BTreeMap::new();
    let mut repealed_treaties: HashMap<String, RepealedAct> = HashMap::new();
    let mut in_force_laws_count = 0usize;
    let mut treaties_in_force = 0usize;

    for (iri, meta) in latest_meta {
        let act002 = act_by_iri.get(&iri);
        let collection = act002
            .map(|a| a.sbirka.clone())
            .or_else(|| extract_collection_from_iri(&iri))
            .unwrap_or_else(|| "sb".to_string());
        let year = meta.rok.or_else(|| act002.map(|a| a.rok)).unwrap_or(0);
        let number = meta
            .cislo
            .clone()
            .or_else(|| act002.map(|a| a.cislo.clone()))
            .unwrap_or_default();
        if year == 0 || number.is_empty() {
            continue;
        }
        let citation = meta
            .akt_citace
            .clone()
            .or_else(|| act002.map(|a| a.citace.clone()))
            .unwrap_or_else(|| {
                if collection == "sm" {
                    format!("{number}/{year} Sb. m. s.")
                } else {
                    format!("{number}/{year} Sb.")
                }
            });
        let title = meta
            .nazev
            .clone()
            .or_else(|| act002.and_then(|a| a.nazev.clone()))
            .unwrap_or_default();

        let typ = meta.typ.clone().unwrap_or_default();
        let podtyp = meta.podtyp.clone().unwrap_or_default();
        let is_treaty = collection == "sm" || typ == "MEZINAKT";

        let is_repealed = is_past_date(meta.zruseni.as_deref(), today)
            || is_past_date(meta.ucinnost_do.as_deref(), today)
            || is_past_date(meta.platnost_do.as_deref(), today);

        if is_repealed {
            let key = format!("{collection}/{year}/{number}");
            let rep = RepealedAct {
                collection: collection.clone(),
                year,
                number: number.clone(),
                citation: citation.clone(),
                title: title.clone(),
                effective_to: meta.ucinnost_do.clone(),
                repealed_on: meta.zruseni.clone(),
            };
            if is_treaty {
                repealed_treaties.insert(key.clone(), rep.clone());
            }
            repealed_map.insert(key, rep);
            continue;
        }

        let started = meta
            .ucinnost_od
            .as_deref()
            .map(|d| d <= today)
            .unwrap_or(true);

        if is_treaty && started {
            treaties_in_force += 1;
        }

        if collection == "sb" && typ == "PRAVPRED" && started {
            if matches!(podtyp.as_str(), "ZAKON" | "ZAKONUST" | "OPATRSEN") {
                in_force_laws_count += 1;
            }
            in_force_acts.push(ActMeta {
                collection,
                year,
                number,
                citation,
                title,
                iri,
                typ,
                podtyp,
                effective_from: meta.ucinnost_od,
                effective_to: meta.ucinnost_do,
                repealed_on: meta.zruseni,
            });
        }
    }

    in_force_acts.sort_by(|a, b| (a.year, &a.number).cmp(&(b.year, &b.number)));
    let in_force_pravpred_count = in_force_acts.len();

    Ok(Manifest {
        generated_at: Utc::now().to_rfc3339(),
        as_of_date: today.to_string(),
        total_acts,
        in_force_pravpred_count,
        in_force_laws_count,
        treaties_in_force,
        in_force_acts,
        repealed_map,
        repealed_treaties,
    })
}

fn is_past_date(date: Option<&str>, today: &str) -> bool {
    match date {
        Some(d) if !d.is_empty() => d <= today,
        _ => false,
    }
}

fn extract_collection_from_iri(iri: &str) -> Option<String> {
    let idx = iri.find("eli/cz/")?;
    let rest = &iri[idx + "eli/cz/".len()..];
    rest.split('/').next().map(|s| s.to_string())
}

fn read_json_gz<T: for<'de> Deserialize<'de>>(path: &Path) -> Result<T> {
    let file = File::open(path)?;
    let mut gz = GzDecoder::new(file);
    let mut buf = String::new();
    gz.read_to_string(&mut buf)?;
    let val = serde_json::from_str(&buf)?;
    Ok(val)
}

fn resolve_targets(
    manifest: &Manifest,
    corpus: &str,
    explicit_acts: Option<&str>,
    limit: Option<usize>,
) -> Result<Vec<ActMeta>> {
    let by_key: HashMap<String, &ActMeta> = manifest
        .in_force_acts
        .iter()
        .map(|a| (a.key(), a))
        .collect();

    if let Some(acts_str) = explicit_acts {
        let mut out = Vec::new();
        for tok in acts_str
            .split(',')
            .map(|s| s.trim())
            .filter(|s| !s.is_empty())
        {
            let (num, year) = parse_act_spec(tok)?;
            let key = format!("sb/{year}/{num}");
            if let Some(&meta) = by_key.get(&key) {
                out.push(meta.clone());
            } else {
                out.push(ActMeta {
                    collection: "sb".to_string(),
                    year,
                    number: num.clone(),
                    citation: format!("{num}/{year} Sb."),
                    title: String::new(),
                    iri: format!("esel-esb:eli/cz/sb/{year}/{num}"),
                    typ: "PRAVPRED".to_string(),
                    podtyp: "ZAKON".to_string(),
                    effective_from: None,
                    effective_to: None,
                    repealed_on: None,
                });
            }
        }
        return Ok(out);
    }

    let mut targets: Vec<ActMeta> = match corpus {
        "starter" => STARTER_ACTS
            .iter()
            .map(|(col, year, num)| {
                let key = format!("{col}/{year}/{num}");
                if let Some(&meta) = by_key.get(&key) {
                    meta.clone()
                } else {
                    ActMeta {
                        collection: col.to_string(),
                        year: *year,
                        number: num.to_string(),
                        citation: format!("{num}/{year} Sb."),
                        title: String::new(),
                        iri: format!("esel-esb:eli/cz/{col}/{year}/{num}"),
                        typ: "PRAVPRED".to_string(),
                        podtyp: "ZAKON".to_string(),
                        effective_from: None,
                        effective_to: None,
                        repealed_on: None,
                    }
                }
            })
            .collect(),
        "laws" => manifest
            .in_force_acts
            .iter()
            .filter(|a| matches!(a.podtyp.as_str(), "ZAKON" | "ZAKONUST" | "OPATRSEN"))
            .cloned()
            .collect(),
        "full" => manifest.in_force_acts.clone(),
        other => {
            return Err(anyhow!(
                "unknown --corpus '{other}' (expected starter|laws|full)"
            ))
        }
    };

    if let Some(max_n) = limit {
        targets.truncate(max_n);
    }
    Ok(targets)
}

/// Parse act spec like `89/2012` or `89/2012 Sb.` into `(number, year)`.
pub fn parse_act_spec(spec: &str) -> Result<(String, i32)> {
    let cleaned = spec
        .trim()
        .trim_end_matches("Sb.")
        .trim_end_matches("Sb")
        .trim();
    let (num, year_s) = cleaned
        .split_once('/')
        .ok_or_else(|| anyhow!("invalid act spec '{spec}', expected NUM/YEAR (e.g. 89/2012)"))?;
    let year: i32 = year_s
        .trim()
        .parse()
        .with_context(|| format!("invalid year in act spec '{spec}'"))?;
    Ok((num.trim().to_string(), year))
}

fn fetch_one_act(
    client: &Client,
    api_base: &str,
    api_key: Option<&str>,
    meta: &ActMeta,
    acts_cache_dir: &Path,
    delay_ms: u64,
    refresh: bool,
) -> Result<Act> {
    let act_dir = acts_cache_dir.join(format!("{}_{}", meta.year, meta.number));
    fs::create_dir_all(&act_dir)?;

    let stale_url = meta.stale_url();
    let enc_base = urlencoding::encode(&stale_url);
    let meta_url = format!("{api_base}/dokumenty-sbirky/{enc_base}");
    let meta_cache = act_dir.join("meta.json");

    let doc_meta_str =
        fetch_text_cached(client, &meta_url, &meta_cache, refresh, api_key, delay_ms)?;
    let doc_meta: SbrDocMeta = serde_json::from_str(&doc_meta_str)
        .with_context(|| format!("parsing sbr-cache meta for {}", meta.citation))?;

    let version_stale = if doc_meta.stale_url.is_empty() {
        meta.stale_url()
    } else {
        doc_meta.stale_url.clone()
    };
    let enc_ver = urlencoding::encode(&version_stale);

    let mut all_fragments: Vec<SbrFragment> = Vec::new();
    let mut page_idx = 0usize;
    let mut total_pages = 1usize;

    while page_idx < total_pages {
        let page_url =
            format!("{api_base}/dokumenty-sbirky/{enc_ver}/fragmenty?cisloStranky={page_idx}");
        let page_cache = act_dir.join(format!("page_{page_idx}.json"));
        let page_str =
            fetch_text_cached(client, &page_url, &page_cache, refresh, api_key, delay_ms)?;
        let page: SbrFragmentPage = serde_json::from_str(&page_str)
            .with_context(|| format!("parsing fragment page {page_idx} for {}", meta.citation))?;
        if page.pocet_stranek > 0 {
            total_pages = page.pocet_stranek;
        }
        all_fragments.extend(page.seznam);
        page_idx += 1;
    }

    let title = if !meta.title.is_empty() {
        meta.title.clone()
    } else {
        doc_meta.nazev.or(doc_meta.uplna_citace).unwrap_or_default()
    };

    let version_date = version_stale
        .rsplit('/')
        .next()
        .filter(|s| s.len() == 10 && s.chars().nth(4) == Some('-'))
        .map(|s| s.to_string())
        .or(doc_meta.datum_ucinnosti_od);

    let _ = doc_meta.typ_zneni; // AKTUALNI preferred by /dokumenty-sbirky/{staleUrl}

    Ok(parse_act_fragments(
        &meta.collection,
        meta.year,
        &meta.number,
        &meta.citation,
        &title,
        &version_stale,
        version_date,
        &all_fragments,
    ))
}

fn download_cached(
    client: &Client,
    url: &str,
    dest: &Path,
    refresh: bool,
    api_key: Option<&str>,
) -> Result<()> {
    if !refresh && dest.exists() && dest.metadata()?.len() > 0 {
        return Ok(());
    }
    eprintln!("[czlaw fetch] Downloading {url} -> {}", dest.display());
    let mut last_err = None;
    for attempt in 1..=3 {
        let mut req = client.get(url);
        if let Some(key) = api_key {
            req = req.header("esel-api-access-key", key);
        }
        match req.send() {
            Ok(resp) if resp.status().is_success() => {
                let bytes = resp.bytes()?;
                fs::write(dest, &bytes)?;
                return Ok(());
            }
            Ok(resp) => {
                last_err = Some(anyhow!("HTTP {} for {}", resp.status(), url));
            }
            Err(e) => {
                last_err = Some(anyhow!("request error for {url}: {e}"));
            }
        }
        thread::sleep(Duration::from_millis(500 * attempt));
    }
    Err(last_err.unwrap_or_else(|| anyhow!("failed to download {url}")))
}

fn fetch_text_cached(
    client: &Client,
    url: &str,
    cache_path: &Path,
    refresh: bool,
    api_key: Option<&str>,
    delay_ms: u64,
) -> Result<String> {
    if !refresh && cache_path.exists() && cache_path.metadata()?.len() > 0 {
        return Ok(fs::read_to_string(cache_path)?);
    }
    if delay_ms > 0 {
        thread::sleep(Duration::from_millis(delay_ms));
    }
    let mut last_err = None;
    for attempt in 1..=4 {
        let mut req = client.get(url);
        if let Some(key) = api_key {
            req = req.header("esel-api-access-key", key);
        }
        match req.send() {
            Ok(resp) if resp.status().is_success() => {
                let text = resp.text()?;
                fs::write(cache_path, &text)?;
                return Ok(text);
            }
            Ok(resp) => {
                let status = resp.status();
                last_err = Some(anyhow!("HTTP {status} for {url}"));
                if status.as_u16() == 429 || status.is_server_error() {
                    thread::sleep(Duration::from_millis(500 * attempt * attempt));
                    continue;
                }
                break;
            }
            Err(e) => {
                last_err = Some(anyhow!("request error for {url}: {e}"));
                thread::sleep(Duration::from_millis(500 * attempt));
            }
        }
    }
    Err(last_err.unwrap_or_else(|| anyhow!("failed to fetch {url}")))
}
