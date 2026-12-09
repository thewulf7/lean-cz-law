#!/usr/bin/env node
/**
 * Žurnálka — Ladění českých zákonů (zurnalka.cz)
 * Zero-dependency Node v22 static site generator.
 *
 * Usage:
 *   node web/render_site.mjs [--results-dir results]
 *
 * Reads <resultsDir>/summary.json and <resultsDir>/faults.json, renders:
 *   - <resultsDir>/index.html
 *   - <resultsDir>/html/{reference,numbering,wording,logic,outdated}.html
 *   - <resultsDir>/assets/{styles.css,app.js}
 */

import crypto from "node:crypto";
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

function assetHash(filePath) {
  return crypto.createHash("sha256").update(fs.readFileSync(filePath)).digest("hex").slice(0, 8);
}

const CSS_VER = assetHash(path.join(__dirname, "styles.css"));
const JS_VER = assetHash(path.join(__dirname, "app.js"));

const TOTAL_IN_FORCE_CZ_REGULATIONS = 8954;

const FAMILIES = [
  {
    key: "reference",
    labelCs: "Odkazy",
    labelEn: "Reference",
    title: "Chyby v odkazech (reference)",
    description:
      "Nefunkční vnitřní i vnější odkazy na neexistující, zrušená nebo chybně označená ustanovení jiných zákonů či pododdílů.",
  },
  {
    key: "numbering",
    labelCs: "Číslování",
    labelEn: "Numbering",
    title: "Chyby v číslování (numbering)",
    description:
      "Duplicitní označení paragrafů, odstavců nebo písmen a přerušené číselné řady vzniklé při novelizacích.",
  },
  {
    key: "wording",
    labelCs: "Formulace",
    labelEn: "Wording",
    title: "Textové a formulační chyby (wording)",
    description:
      "Chybějící nebo přebývající slova, překlepy, nesprávná interpunkce, neuzavřené závorky a číselné omyly v textu předpisu.",
  },
  {
    key: "logic",
    labelCs: "Logika",
    labelEn: "Logic",
    title: "Logické a normativní chyby (logic)",
    description:
      "Vnitřní rozpory, kruhové definice, nemožné povinnosti, obrácená pravidla a mezery v normativní struktuře zákonů.",
  },
  {
    key: "outdated",
    labelCs: "Zastaralé",
    labelEn: "Outdated",
    title: "Zastaralé a derogované pasáže (outdated)",
    description:
      "Expirovaná ustanovení, zastaralé názvy orgánů a pasáže zrušené nálezy Ústavního soudu, které stále zůstávají v textu.",
  },
];

const BASIS_META = [
  {
    key: "proved",
    labelCs: "Lean-dokázáno",
    desc: "Formálně ověřeno jádrem Lean 4 (decide +kernel) bez sorry a externích axiomů.",
  },
  {
    key: "mechanical",
    labelCs: "Mechanicky",
    desc: "Deterministicky nalezeno statickou analýzou struktury a textu z e-Sbírky.",
  },
  {
    key: "reading",
    labelCs: "Čtením",
    desc: "Identifikováno při právní a logické analýze normativního textu.",
  },
];

const SCHEMA_COLUMNS = [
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

function parseArgs(argv) {
  let resultsDir = "results";
  for (let i = 0; i < argv.length; i++) {
    const arg = argv[i];
    if (arg === "--results-dir" && i + 1 < argv.length) {
      resultsDir = argv[++i];
    } else if (arg.startsWith("--results-dir=")) {
      resultsDir = arg.slice("--results-dir=".length);
    } else if (arg === "--help" || arg === "-h") {
      console.log("Usage: node web/render_site.mjs [--results-dir <dir>]");
      process.exit(0);
    }
  }
  return { resultsDir: path.resolve(resultsDir) };
}

function escapeHtml(value) {
  if (value === null || value === undefined) return "";
  return String(value)
    .replace(/&/g, "&amp;")
    .replace(/</g, "&lt;")
    .replace(/>/g, "&gt;")
    .replace(/"/g, "&quot;")
    .replace(/'/g, "&#39;");
}

function safeJsonForScript(data) {
  return JSON.stringify(data)
    .replace(/</g, "\\u003c")
    .replace(/>/g, "\\u003e")
    .replace(/&/g, "\\u0026")
    .replace(/\u2028/g, "\\u2028")
    .replace(/\u2029/g, "\\u2029");
}

function fmtNum(n) {
  return Number(n || 0).toLocaleString("cs-CZ");
}

function fmtPct(part, total) {
  if (!total) return "0 %";
  const pct = (part / total) * 100;
  if (pct > 0 && pct < 0.1) return "< 0,1 %";
  return `${pct.toFixed(1).replace(".", ",")} %`;
}

function fmtBytes(bytes) {
  if (!Number.isFinite(bytes) || bytes < 0) return "";
  if (bytes < 1024) return `${bytes} B`;
  if (bytes < 1024 * 1024) return `${(bytes / 1024).toFixed(1)} KB`;
  return `${(bytes / (1024 * 1024)).toFixed(2)} MB`;
}

function isTruthy(val) {
  if (val === true || val === 1) return true;
  if (typeof val === "string") {
    const s = val.trim().toLowerCase();
    return s === "true" || s === "1" || s === "yes" || s === "ano";
  }
  return false;
}

function normalizeFault(raw, idx) {
  const f = {};
  for (const col of SCHEMA_COLUMNS) {
    f[col] = raw[col] !== undefined && raw[col] !== null ? raw[col] : "";
  }
  if (!f.id) f.id = `fault-${idx + 1}`;
  f.family = String(f.family || "reference").toLowerCase();
  f.basis = String(f.basis || "mechanical").toLowerCase();
  f.in_force = raw.in_force === undefined || raw.in_force === "" ? true : isTruthy(raw.in_force);
  f.featured = isTruthy(raw.featured);
  return f;
}

function extractActKey(fault) {
  const pid = String(fault.provision_id || "");
  const m1 = pid.match(/\/cz\/sb\/(\d{4})\/(\d+)/i);
  if (m1) return `${m1[2]}/${m1[1]} Sb.`;
  const cit = String(fault.citation || "");
  const m2 = cit.match(/\b(\d+\/\d{4}\s*Sb\.)/i);
  if (m2) return m2[1].replace(/\s+/g, " ");
  return "";
}

function readJsonIfExists(filePath) {
  if (!fs.existsSync(filePath)) return null;
  return JSON.parse(fs.readFileSync(filePath, "utf8"));
}

function loadInputs(resultsDir) {
  const faultsPath = path.join(resultsDir, "faults.json");
  const summaryPath = path.join(resultsDir, "summary.json");

  if (!fs.existsSync(faultsPath)) {
    throw new Error(`Missing required input: ${faultsPath}`);
  }

  const rawFaultsJson = JSON.parse(fs.readFileSync(faultsPath, "utf8"));
  const rawList = Array.isArray(rawFaultsJson)
    ? rawFaultsJson
    : Array.isArray(rawFaultsJson.faults)
      ? rawFaultsJson.faults
      : Array.isArray(rawFaultsJson.items)
        ? rawFaultsJson.items
        : [];

  const faults = rawList.map(normalizeFault);
  const rawSummary = readJsonIfExists(summaryPath);

  // Aggregate metrics from faults + merge with summary.json metadata
  const byFamily = Object.fromEntries(FAMILIES.map((f) => [f.key, 0]));
  const byBasis = { proved: 0, mechanical: 0, reading: 0 };
  const byKindMap = new Map();
  const actSet = new Set();

  for (const f of faults) {
    if (byFamily[f.family] !== undefined) byFamily[f.family]++;
    else byFamily[f.family] = 1;

    if (byBasis[f.basis] !== undefined) byBasis[f.basis]++;
    else byBasis[f.basis] = 1;

    const kindKey = `${f.family}::${f.kind}::${f.basis}`;
    byKindMap.set(kindKey, (byKindMap.get(kindKey) || 0) + 1);

    const act = extractActKey(f);
    if (act) actSet.add(act);
  }

  const summaryRows = Array.isArray(rawSummary)
    ? rawSummary
    : Array.isArray(rawSummary?.rows)
      ? rawSummary.rows
      : Array.isArray(rawSummary?.breakdown)
        ? rawSummary.breakdown
        : [...byKindMap.entries()].map(([k, count]) => {
            const [family, kind, basis] = k.split("::");
            return { family, kind, basis, faults: count };
          });

  const metaObj = rawSummary && !Array.isArray(rawSummary) ? rawSummary : {};

  const summary = {
    acts_analyzed: Number(metaObj.acts_analyzed ?? actSet.size),
    total_in_force_regulations: Number(metaObj.total_in_force_regulations ?? TOTAL_IN_FORCE_CZ_REGULATIONS),
    provisions_modeled: Number(metaObj.provisions_modeled ?? 0),
    lean_proved_refs: Number(metaObj.lean_proved_refs ?? 0),
    total_faults: Number(metaObj.total_faults ?? faults.length),
    generated_at: metaObj.generated_at || new Date().toISOString().slice(0, 10),
    corpus: metaObj.corpus || "e-Sbírka ČR",
    by_family: byFamily,
    by_basis: byBasis,
    rows: summaryRows.sort((a, b) => Number(b.faults || 0) - Number(a.faults || 0)),
  };

  return { faults, summary };
}

function highlightFeaturedWords(words, targetCitation) {
  const escaped = escapeHtml(words || "");
  if (!escaped) return "";
  if (targetCitation && String(targetCitation).trim().length >= 2) {
    const escapedTarget = escapeHtml(String(targetCitation).trim()).replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
    try {
      const re = new RegExp(`(${escapedTarget})`, "gi");
      if (re.test(escaped)) {
        return escaped.replace(re, "<mark>$1</mark>");
      }
    } catch {
      // fall through
    }
  }
  return `<mark>${escaped}</mark>`;
}

function renderMasthead({ activePage, assetPrefix, homeHref, familyCounts, summary }) {
  const navLinks = [
    `<a href="${homeHref}" class="${activePage === "index" ? "active" : ""}">Přehled <span class="nav-count">${fmtNum(summary.total_faults)}</span></a>`,
    ...FAMILIES.map((fam) => {
      const href = activePage === "index" ? `html/${fam.key}.html` : `${fam.key}.html`;
      const isActive = activePage === fam.key;
      return `<a href="${href}" class="${isActive ? "active" : ""}">${escapeHtml(fam.labelCs)} <span class="nav-count">${fmtNum(familyCounts[fam.key] || 0)}</span></a>`;
    }),
  ].join("\n        ");

  return `<header class="masthead">
    <div class="container">
      <div class="masthead-top">
        <div class="dateline">
          <span><strong>zurnalka.cz</strong></span>
          <span class="dateline-dot">•</span>
          <span>Aktualizace: ${escapeHtml(summary.generated_at)}</span>
          <span class="dateline-dot">•</span>
          <span>Zdroj: ${escapeHtml(summary.corpus)}</span>
          <span class="edition-pill">Lean 4 · decide +kernel</span>
        </div>
        <button type="button" id="theme-toggle" class="theme-toggle" aria-pressed="false">☾ Tmavý režim</button>
      </div>
      <div class="masthead-brand">
        <div>
          <span class="brand-kicker">Formální audit české legislativy</span>
          <h1 class="brand-title"><a href="${homeHref}">Žurnálka</a></h1>
          <p class="brand-sub">Ladění českých zákonů · Czech Law Debugger</p>
        </div>
        <div id="auth-bar" class="auth-bar" aria-label="Komunitní nástroje a účet" hidden></div>
      </div>
      <nav class="site-nav" aria-label="Kategorie chyb">
        ${navLinks}
      </nav>
    </div>
  </header>`;
}

function renderExplorerHtml({ showFamilyFilter, title, subtitle }) {
  return `<section id="explorer-section" class="section-block">
      <div class="section-head">
        <h2>${escapeHtml(title)}</h2>
        <span class="section-note">${escapeHtml(subtitle)}</span>
      </div>
      <div class="explorer-panel">
        <div class="controls-bar">
          <div class="control-group control-search">
            <label for="filter-search">Hledat v citacích, textu i Lean deklaracích</label>
            <input id="filter-search" type="search" placeholder="Např. 89/2012, § 123, danglingRef, zrušený..." autocomplete="off">
          </div>
          ${
            showFamilyFilter
              ? `<div class="control-group">
            <label for="filter-family">Rodina</label>
            <select id="filter-family">
              <option value="">Všechny rodiny</option>
              ${FAMILIES.map((f) => `<option value="${f.key}">${escapeHtml(f.labelCs)} (${f.key})</option>`).join("")}
            </select>
          </div>`
              : ""
          }
          <div class="control-group">
            <label for="filter-kind">Druh (kind)</label>
            <select id="filter-kind">
              <option value="">Všechny druhy</option>
            </select>
          </div>
          <div class="control-group">
            <label for="filter-basis">Základ důkazu</label>
            <select id="filter-basis">
              <option value="">Všechny základy</option>
              <option value="proved">Lean-dokázáno (proved)</option>
              <option value="mechanical">Mechanicky (mechanical)</option>
              <option value="reading">Čtením (reading)</option>
            </select>
          </div>
          <div class="control-group">
            <label for="filter-act">Předpis (Sb.)</label>
            <select id="filter-act">
              <option value="">Všechny předpisy</option>
            </select>
          </div>
          <div class="control-group">
            <label for="filter-severity">Závažnost</label>
            <select id="filter-severity">
              <option value="">Všechny</option>
            </select>
          </div>
          <div class="control-group">
            <label for="sort-by">Řazení</label>
            <select id="sort-by">
              <option value="default">Výchozí (vybrané &amp; Lean)</option>
              <option value="citation">Citace</option>
              <option value="family">Rodina</option>
              <option value="kind">Druh</option>
              <option value="basis">Základ důkazu</option>
              <option value="severity">Závažnost</option>
              <option value="id">ID</option>
            </select>
          </div>
        </div>
        <div class="controls-meta">
          <div id="explorer-status">Načítání dat…</div>
          <div class="controls-meta-actions">
            <button type="button" id="sort-dir" class="btn btn-xs">↑ Vzestupně</button>
            <button type="button" id="filter-reset" class="btn btn-xs">Vymazat filtry</button>
          </div>
        </div>
        <div class="table-wrap">
          <table class="faults-table">
            <thead>
              <tr>
                <th class="sortable" data-sort="basis">Důkaz / ID</th>
                <th class="sortable" data-sort="citation">Citace</th>
                <th class="sortable" data-sort="kind">Rodina &amp; Druh</th>
                <th>Shrnutí &amp; citovaný text</th>
                <th>Lean provenience / Cíl</th>
                <th>Detail</th>
              </tr>
            </thead>
            <tbody id="faults-tbody">
              <tr><td colspan="6" class="empty-state">Zapněte JavaScript pro interaktivní vyhledávání.</td></tr>
            </tbody>
          </table>
        </div>
        <div id="pagination-bar" class="pagination-bar"></div>
      </div>
    </section>`;
}

function renderFeaturedCard(f) {
  const familyObj = FAMILIES.find((fam) => fam.key === f.family);
  const basisObj = BASIS_META.find((b) => b.key === f.basis);
  const url = /^https?:\/\//i.test(String(f.official_url || "")) ? f.official_url : "";
  const sevLower = String(f.severity || "").toLowerCase();

  return `<article class="fault-card basis-${escapeHtml(f.basis)}">
    <div class="fault-card-badges">
      ${f.featured ? '<span class="badge badge-featured">★ Vybrané</span>' : ""}
      <span class="badge badge-${escapeHtml(f.basis)}">${escapeHtml(basisObj ? basisObj.labelCs : f.basis)}</span>
      <span class="badge badge-family">${escapeHtml(familyObj ? familyObj.labelCs : f.family)}</span>
      <span class="badge badge-kind">${escapeHtml(f.kind)}</span>
      ${sevLower ? `<span class="badge badge-sev-${escapeHtml(sevLower)}">${escapeHtml(f.severity)}</span>` : ""}
    </div>
    <div class="fault-card-citation">
      <h3>${escapeHtml(f.citation || f.provision_id || f.id)}</h3>
      <button type="button" class="btn btn-xs btn-copy" data-copy="${escapeHtml(f.citation || f.provision_id || f.id)}">Kopírovat</button>
    </div>
    ${f.words ? `<blockquote class="fault-quote">${highlightFeaturedWords(f.words, f.target_citation)}</blockquote>` : ""}
    ${f.explanation ? `<p class="fault-explanation">${escapeHtml(f.explanation)}</p>` : ""}
    ${f.screen_note ? `<p class="fault-screen-note"><strong>Revize:</strong> ${escapeHtml(f.screen_note)}</p>` : ""}
    <div class="fault-card-foot">
      <div>
        ${
          f.lean_decl
            ? `<span class="lean-chip" title="${escapeHtml(f.lean_file ? `${f.lean_file} :: ${f.lean_decl}` : f.lean_decl)}">⊢ ${escapeHtml(f.lean_decl)}</span>`
            : f.target_citation
              ? `<span class="mono">→ ${escapeHtml(f.target_citation)}</span>`
              : `<span class="mono">${escapeHtml(f.id)}</span>`
        }
      </div>
      <div>
        ${url ? `<a href="${escapeHtml(url)}" target="_blank" rel="noopener noreferrer">e-Sbírka ↗</a>` : ""}
      </div>
    </div>
  </article>`;
}

function renderDownloads(resultsDir) {
  const candidates = [
    { file: "faults.csv", desc: "Kompletní 21-sloupcová tabulka chyb (CSV)" },
    { file: "faults.jsonl", desc: "Řádkový JSON (JSON Lines) pro streamové zpracování" },
    { file: "faults.json", desc: "Kompletní JSON pole všech nalezených chyb" },
    { file: "faults.sqlite", desc: "SQLite databáze s indexy pro rychlé SQL dotazy" },
    { file: "summary.csv", desc: "Souhrnné počty podle rodiny, druhu a základu (CSV)" },
    { file: "summary.json", desc: "Souhrnná metadata a statistiky běhu (JSON)" },
    { file: "SCHEMA.md", desc: "Dokumentace 21-sloupcového schématu chyb" },
  ];

  return candidates
    .map((item) => {
      const fullPath = path.join(resultsDir, item.file);
      let sizeText = "Exportovaný soubor";
      if (fs.existsSync(fullPath)) {
        const stat = fs.statSync(fullPath);
        sizeText = fmtBytes(stat.size);
      }
      return `<a class="download-card" href="${escapeHtml(item.file)}" download>
        <span class="download-name">${escapeHtml(item.file)}</span>
        <span class="download-desc">${escapeHtml(item.desc)}</span>
        <span class="download-size">${escapeHtml(sizeText)}</span>
      </a>`;
    })
    .join("\n        ");
}

function renderModals() {
  return `<div id="modal-backdrop" class="modal-backdrop" hidden>
    <div id="auth-modal" class="modal-dialog" role="dialog" aria-modal="true" aria-labelledby="auth-modal-title" hidden>
      <div class="modal-header">
        <h2 id="auth-modal-title" class="modal-title">Účet na Žurnálce</h2>
        <button type="button" class="modal-close" data-modal-close aria-label="Zavřít">✕</button>
      </div>
      <div class="modal-body" id="auth-modal-body"></div>
    </div>

    <div id="profile-modal" class="modal-dialog" role="dialog" aria-modal="true" aria-labelledby="profile-modal-title" hidden>
      <div class="modal-header">
        <h2 id="profile-modal-title" class="modal-title">Můj profil</h2>
        <button type="button" class="modal-close" data-modal-close aria-label="Zavřít">✕</button>
      </div>
      <div class="modal-body" id="profile-modal-body"></div>
    </div>

    <div id="suggest-modal" class="modal-dialog modal-lg" role="dialog" aria-modal="true" aria-labelledby="suggest-modal-title" hidden>
      <div class="modal-header">
        <h2 id="suggest-modal-title" class="modal-title">Navrhnout chybu v zákoně</h2>
        <button type="button" class="modal-close" data-modal-close aria-label="Zavřít">✕</button>
      </div>
      <div class="modal-body" id="suggest-modal-body"></div>
    </div>

    <div id="suggestions-modal" class="modal-dialog modal-xl" role="dialog" aria-modal="true" aria-labelledby="suggestions-modal-title" hidden>
      <div class="modal-header">
        <h2 id="suggestions-modal-title" class="modal-title">Návrhy komunity</h2>
        <button type="button" class="modal-close" data-modal-close aria-label="Zavřít">✕</button>
      </div>
      <div class="modal-body" id="suggestions-modal-body"></div>
    </div>

    <div id="moderation-modal" class="modal-dialog modal-xl" role="dialog" aria-modal="true" aria-labelledby="moderation-modal-title" hidden>
      <div class="modal-header">
        <h2 id="moderation-modal-title" class="modal-title">Moderace a správa</h2>
        <button type="button" class="modal-close" data-modal-close aria-label="Zavřít">✕</button>
      </div>
      <div class="modal-body" id="moderation-modal-body"></div>
    </div>
  </div>
  <div id="toast-region" class="toast-region" aria-live="polite" aria-atomic="true"></div>`;
}

function renderFooter() {
  return `<footer class="site-footer">
    <div class="container footer-inner">
      <div>
        <p><strong>Žurnálka — Ladění českých zákonů (zurnalka.cz)</strong></p>
        <p>Otevřený formální audit účinných právních předpisů České republiky pomocí dokazovače <strong>Lean 4</strong> a otevřených dat <strong>e-Sbírky</strong> (MV ČR). Inspirováno projektem <code>lexifina/lean-us-law</code>.</p>
      </div>
      <div>
        <p class="mono">21-sloupcové schéma · 100 % statický export · bez externích závislostí</p>
      </div>
    </div>
  </footer>`;
}

function renderIndexPage(resultsDir, faults, summary) {
  const actsPct = Math.min(100, (summary.acts_analyzed / (summary.total_in_force_regulations || TOTAL_IN_FORCE_CZ_REGULATIONS)) * 100);
  const maxFamily = Math.max(1, ...FAMILIES.map((f) => summary.by_family[f.key] || 0));
  const maxBasis = Math.max(1, ...BASIS_META.map((b) => summary.by_basis[b.key] || 0));

  // Featured cards: prioritize featured === true, then logic family, then proved faults
  const featuredCandidates = [
    ...faults.filter((f) => f.featured),
    ...faults.filter((f) => !f.featured && f.family === "logic"),
    ...faults.filter((f) => !f.featured && f.family !== "logic" && f.basis === "proved"),
  ].slice(0, 12);

  const familyBarsHtml = FAMILIES.map((fam) => {
    const count = summary.by_family[fam.key] || 0;
    const widthPct = count > 0 ? Math.max(2, (count / maxFamily) * 100) : 0;
    return `<div class="bar-item">
      <div class="bar-row-head">
        <a class="bar-label" href="html/${fam.key}.html">${escapeHtml(fam.labelCs)} <span class="mono" style="font-weight:400;color:var(--ink-muted)">(${fam.key})</span></a>
        <span class="bar-meta">${fmtNum(count)} · ${fmtPct(count, summary.total_faults)}</span>
      </div>
      <div class="bar-track"><div class="bar-fill fam-${fam.key}" style="width:${widthPct.toFixed(1)}%"></div></div>
    </div>`;
  }).join("\n          ");

  const basisBarsHtml = BASIS_META.map((b) => {
    const count = summary.by_basis[b.key] || 0;
    const widthPct = count > 0 ? Math.max(2, (count / maxBasis) * 100) : 0;
    return `<div class="bar-item">
      <div class="bar-row-head">
        <span class="bar-label">${escapeHtml(b.labelCs)} <span class="mono" style="font-weight:400;color:var(--ink-muted)">(${b.key})</span></span>
        <span class="bar-meta">${fmtNum(count)} · ${fmtPct(count, summary.total_faults)}</span>
      </div>
      <div class="bar-track"><div class="bar-fill basis-${b.key}" style="width:${widthPct.toFixed(1)}%"></div></div>
    </div>`;
  }).join("\n          ");

  const kindRowsHtml = summary.rows
    .slice(0, 15)
    .map(
      (r) => `<tr>
        <td><a href="html/${escapeHtml(r.family)}.html">${escapeHtml(r.family)}</a></td>
        <td class="mono">${escapeHtml(r.kind)}</td>
        <td><span class="badge badge-${escapeHtml(r.basis)}">${escapeHtml(r.basis)}</span></td>
        <td class="num">${fmtNum(r.faults)}</td>
      </tr>`
    )
    .join("\n            ");

  return `<!doctype html>
<html lang="cs">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Žurnálka — Ladění českých zákonů (zurnalka.cz)</title>
  <meta name="description" content="Formální ověřování a ladění účinných českých zákonů v Lean 4 nad otevřenými daty e-Sbírky.">
  <link rel="stylesheet" href="assets/styles.css?v=${CSS_VER}">
</head>
<body>
  ${renderMasthead({
    activePage: "index",
    assetPrefix: "assets",
    homeHref: "index.html",
    familyCounts: summary.by_family,
    summary,
  })}

  <main class="container">
    <section class="hero">
      <p class="hero-kicker">Strojově ověřený audit Sbírky zákonů</p>
      <h2>Hledáme rozbité odkazy, duplicitní číslování a logické spory v účinných českých zákonech.</h2>
      <p>Každý analyzovaný předpis z oficiální e-Sbírky převádíme do formálního modelu v dokazovači <strong>Lean 4</strong>. Chyby označené jako <strong>Lean-dokázáno</strong> jsou ověřeny přímo jádrem (<code>decide +kernel</code>) s dohledatelnou deklarací a přímým odkazem do Sbírky zákonů.</p>
    </section>

    <section class="kpi-grid" aria-label="Klíčové ukazatele">
      <div class="kpi-card kpi-accent">
        <span class="kpi-label">Analyzované předpisy</span>
        <div class="kpi-value">${fmtNum(summary.acts_analyzed)} <span class="kpi-denom">/ ${fmtNum(summary.total_in_force_regulations)}</span></div>
        <span class="kpi-sub">Pokrytí účinných právních předpisů (Sb. PRAVPRED): ${fmtPct(summary.acts_analyzed, summary.total_in_force_regulations)}</span>
        <div class="kpi-progress" aria-hidden="true"><div class="kpi-progress-fill" style="width:${actsPct.toFixed(2)}%"></div></div>
      </div>

      <div class="kpi-card">
        <span class="kpi-label">Modelovaná ustanovení</span>
        <div class="kpi-value">${fmtNum(summary.provisions_modeled)}</div>
        <span class="kpi-sub">Paragrafy, články, odstavce a písmena v grafu</span>
      </div>

      <div class="kpi-card kpi-proved">
        <span class="kpi-label">Lean-ověřené odkazy</span>
        <div class="kpi-value">${fmtNum(summary.lean_proved_refs)}</div>
        <span class="kpi-sub">Křížové odkazy potvrzené v jádru Lean 4</span>
      </div>

      <div class="kpi-card">
        <span class="kpi-label">Nalezené chyby podle základu</span>
        <div class="kpi-value">${fmtNum(summary.total_faults)}</div>
        <div class="basis-pills">
          <span class="badge badge-proved">Lean: ${fmtNum(summary.by_basis.proved || 0)}</span>
          <span class="badge badge-mechanical">Mech: ${fmtNum(summary.by_basis.mechanical || 0)}</span>
          <span class="badge badge-reading">Čtení: ${fmtNum(summary.by_basis.reading || 0)}</span>
        </div>
      </div>
    </section>

    <section class="section-block">
      <div class="section-head">
        <h2>Rozložení nalezených chyb</h2>
        <span class="section-note">Kliknutím na rodinu otevřete specializovaný přehled</span>
      </div>
      <div class="breakdown-grid">
        <div class="panel">
          <h3>Podle rodiny chyb (5 kategorií)</h3>
          <div class="bar-list">
            ${familyBarsHtml}
          </div>
        </div>
        <div class="panel">
          <h3>Podle základu důkazu &amp; druhu</h3>
          <div class="bar-list">
            ${basisBarsHtml}
          </div>
          ${
            kindRowsHtml
              ? `<table class="kind-table">
            <thead>
              <tr><th>Rodina</th><th>Druh (kind)</th><th>Základ</th><th class="num">Počet</th></tr>
            </thead>
            <tbody>
              ${kindRowsHtml}
            </tbody>
          </table>`
              : ""
          }
        </div>
      </div>
    </section>

    ${
      featuredCandidates.length > 0
        ? `<section class="section-block">
      <div class="section-head">
        <h2>Vybrané logické a Lean-dokázané nálezy</h2>
        <span class="section-note">Zvýrazněné pasáže přímo z účinného znění e-Sbírky</span>
      </div>
      <div class="featured-grid">
        ${featuredCandidates.map(renderFeaturedCard).join("\n        ")}
      </div>
    </section>`
        : ""
    }

    ${renderExplorerHtml({
      showFamilyFilter: true,
      title: "Interaktivní katalog všech chyb",
      subtitle: "Okamžité vyhledávání bez diakritiky, filtry, řazení, stránkování po 50 řádcích a rozbalovací 21-sloupcový detail",
    })}

    <section class="section-block">
      <div class="section-head">
        <h2>Otevřená data ke stažení</h2>
        <span class="section-note">Strojově čitelné exporty pro další analýzu a ověření</span>
      </div>
      <div class="downloads-grid">
        ${renderDownloads(resultsDir)}
      </div>
    </section>
  </main>

  ${renderFooter()}

  ${renderModals()}

  <script id="faults-data" type="application/json">${safeJsonForScript(faults)}</script>
  <script src="assets/app.js?v=${JS_VER}" defer></script>
</body>
</html>
`;
}

function renderFamilyPage(fam, familyFaults, summary) {
  const provedCount = familyFaults.filter((f) => f.basis === "proved").length;
  const mechCount = familyFaults.filter((f) => f.basis === "mechanical").length;
  const readingCount = familyFaults.filter((f) => f.basis === "reading").length;
  const distinctActs = new Set(familyFaults.map(extractActKey).filter(Boolean)).size;

  return `<!doctype html>
<html lang="cs">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>${escapeHtml(fam.labelCs)} — Žurnálka (zurnalka.cz)</title>
  <meta name="description" content="${escapeHtml(fam.description)}">
  <link rel="stylesheet" href="../assets/styles.css?v=${CSS_VER}">
</head>
<body>
  ${renderMasthead({
    activePage: fam.key,
    assetPrefix: "../assets",
    homeHref: "../index.html",
    familyCounts: summary.by_family,
    summary,
  })}

  <main class="container">
    <section class="hero">
      <p class="hero-kicker">Rodina chyb · ${escapeHtml(fam.key)}</p>
      <h2>${escapeHtml(fam.title)}</h2>
      <p>${escapeHtml(fam.description)}</p>
    </section>

    <section class="kpi-grid" aria-label="Statistiky kategorie">
      <div class="kpi-card kpi-accent">
        <span class="kpi-label">Chyby v kategorii</span>
        <div class="kpi-value">${fmtNum(familyFaults.length)}</div>
        <span class="kpi-sub">${fmtPct(familyFaults.length, summary.total_faults)} ze všech nalezených chyb</span>
      </div>
      <div class="kpi-card kpi-proved">
        <span class="kpi-label">Lean-dokázáno (proved)</span>
        <div class="kpi-value">${fmtNum(provedCount)}</div>
        <span class="kpi-sub">Formálně potvrzeno v jádru Lean 4</span>
      </div>
      <div class="kpi-card">
        <span class="kpi-label">Mechanicky / Čtením</span>
        <div class="kpi-value">${fmtNum(mechCount)} <span class="kpi-denom">/ ${fmtNum(readingCount)}</span></div>
        <span class="kpi-sub">Statická kontrola a právní revize</span>
      </div>
      <div class="kpi-card">
        <span class="kpi-label">Dotčené předpisy</span>
        <div class="kpi-value">${fmtNum(distinctActs)}</div>
        <span class="kpi-sub"><a href="../index.html">← Zpět na celkový přehled</a></span>
      </div>
    </section>

    ${renderExplorerHtml({
      showFamilyFilter: false,
      title: `Seznam chyb: ${fam.labelCs}`,
      subtitle: "Filtrování podle druhu, základu důkazu, předpisu a závažnosti · rozbalte řádek pro Lean provenienci",
    })}
  </main>

  ${renderFooter()}

  ${renderModals()}

  <script id="faults-data" type="application/json">${safeJsonForScript(familyFaults)}</script>
  <script src="../assets/app.js?v=${JS_VER}" defer></script>
</body>
</html>
`;
}

function main() {
  const { resultsDir } = parseArgs(process.argv.slice(2));
  const { faults, summary } = loadInputs(resultsDir);

  const htmlDir = path.join(resultsDir, "html");
  const assetsDir = path.join(resultsDir, "assets");
  fs.mkdirSync(htmlDir, { recursive: true });
  fs.mkdirSync(assetsDir, { recursive: true });

  // Copy self-contained assets
  fs.copyFileSync(path.join(__dirname, "styles.css"), path.join(assetsDir, "styles.css"));
  fs.copyFileSync(path.join(__dirname, "app.js"), path.join(assetsDir, "app.js"));

  // Render index.html
  const indexHtml = renderIndexPage(resultsDir, faults, summary);
  fs.writeFileSync(path.join(resultsDir, "index.html"), indexHtml, "utf8");

  // Render 5 per-family HTML pages
  for (const fam of FAMILIES) {
    const familyFaults = faults.filter((f) => f.family === fam.key);
    const pageHtml = renderFamilyPage(fam, familyFaults, summary);
    fs.writeFileSync(path.join(htmlDir, `${fam.key}.html`), pageHtml, "utf8");
  }

  console.log(
    `[zurnalka] Rendered site in ${resultsDir}: index.html + ${FAMILIES.length} family pages + assets/ (${faults.length} faults)`
  );
}

main();
