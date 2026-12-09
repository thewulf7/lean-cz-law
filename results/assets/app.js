/* ==========================================================================
   Žurnálka — Ladění českých zákonů (zurnalka.cz)
   Vanilla JS Interactive Explorer, Search, Filters, Pagination & Theme Toggle
   Zero external dependencies.
   ========================================================================== */

(function () {
  "use strict";

  const PAGE_SIZE = 50;
  const THEME_KEY = "zurnalka-theme";

  const FAMILY_LABELS = {
    reference: "Odkazy",
    numbering: "Číslování",
    wording: "Formulace",
    logic: "Logika",
    outdated: "Zastaralé",
  };

  const BASIS_LABELS = {
    proved: "Lean-dokázáno",
    mechanical: "Mechanicky",
    reading: "Čtením",
  };

  const SEVERITY_RANK = {
    critical: 4,
    high: 3,
    medium: 2,
    low: 1,
    info: 0,
  };

  const BASIS_RANK = {
    proved: 3,
    mechanical: 2,
    reading: 1,
  };

  function escapeHtml(value) {
    if (value === null || value === undefined) return "";
    return String(value)
      .replace(/&/g, "&amp;")
      .replace(/</g, "&lt;")
      .replace(/>/g, "&gt;")
      .replace(/"/g, "&quot;")
      .replace(/'/g, "&#39;");
  }

  function normalizeText(value) {
    if (!value) return "";
    return String(value)
      .normalize("NFD")
      .replace(/[\u0300-\u036f]/g, "")
      .toLowerCase();
  }

  function extractAct(fault) {
    const citation = String(fault.citation || "");
    const match = citation.match(/\b(\d+\/\d{4}\s*Sb\.)/i);
    if (match) {
      return match[1].replace(/\s+/g, " ").replace(/sb\.$/i, "Sb.");
    }
    const pid = String(fault.provision_id || "");
    const pidMatch = pid.match(/\/cz\/sb\/(\d{4})\/(\d+)/i);
    if (pidMatch) {
      return `${pidMatch[2]}/${pidMatch[1]} Sb.`;
    }
    const where = String(fault.where || "");
    const whereMatch = where.match(/\b(\d+\/\d{4}\s*Sb\.)/i);
    if (whereMatch) {
      return whereMatch[1].replace(/\s+/g, " ").replace(/sb\.$/i, "Sb.");
    }
    return "";
  }

  function isTruthy(val) {
    if (val === true || val === 1) return true;
    if (typeof val === "string") {
      const s = val.trim().toLowerCase();
      return s === "true" || s === "1" || s === "yes" || s === "ano";
    }
    return false;
  }

  function formatSafeUrl(url) {
    if (!url) return "";
    const trimmed = String(url).trim();
    if (/^https?:\/\//i.test(trimmed)) return trimmed;
    if (trimmed.startsWith("/sb/")) return `https://www.e-sbirka.cz${trimmed}`;
    return "";
  }

  function highlightQuote(words, targetCitation, query) {
    const raw = String(words || "");
    if (!raw) return "<span class=\"mono\">—</span>";

    const escaped = escapeHtml(raw);
    const needle = (query && query.trim().length >= 2)
      ? query.trim()
      : (targetCitation && targetCitation.trim().length >= 2 ? targetCitation.trim() : "");

    if (!needle) return escaped;

    const escapedNeedle = escapeHtml(needle).replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
    try {
      const re = new RegExp(`(${escapedNeedle})`, "gi");
      return escaped.replace(re, "<mark>$1</mark>");
    } catch {
      return escaped;
    }
  }

  /* ------------------------------------------------------------------------
     Theme Toggle
     ------------------------------------------------------------------------ */
  function initTheme() {
    const root = document.documentElement;
    const toggle = document.getElementById("theme-toggle");

    function getPreferred() {
      try {
        const stored = localStorage.getItem(THEME_KEY);
        if (stored === "dark" || stored === "light") return stored;
      } catch {
        // ignore storage errors
      }
      if (window.matchMedia && window.matchMedia("(prefers-color-scheme: dark)").matches) {
        return "dark";
      }
      return "light";
    }

    function applyTheme(theme) {
      root.setAttribute("data-theme", theme);
      if (toggle) {
        const isDark = theme === "dark";
        toggle.setAttribute("aria-pressed", String(isDark));
        toggle.textContent = isDark ? "☀ Světlý režim" : "☾ Tmavý režim";
      }
    }

    applyTheme(getPreferred());

    if (toggle) {
      toggle.addEventListener("click", () => {
        const next = root.getAttribute("data-theme") === "dark" ? "light" : "dark";
        try {
          localStorage.setItem(THEME_KEY, next);
        } catch {
          // ignore storage errors
        }
        applyTheme(next);
      });
    }
  }

  /* ------------------------------------------------------------------------
     Copy-to-Clipboard Delegation (works on cards, table, and detail drawers)
     ------------------------------------------------------------------------ */
  function copyText(text) {
    if (navigator.clipboard && typeof navigator.clipboard.writeText === "function") {
      return navigator.clipboard.writeText(text);
    }
    return new Promise((resolve, reject) => {
      try {
        const ta = document.createElement("textarea");
        ta.value = text;
        ta.style.position = "fixed";
        ta.style.opacity = "0";
        document.body.appendChild(ta);
        ta.select();
        document.execCommand("copy");
        document.body.removeChild(ta);
        resolve();
      } catch (err) {
        reject(err);
      }
    });
  }

  function initCopyDelegation() {
    document.addEventListener("click", (ev) => {
      const btn = ev.target.closest("[data-copy]");
      if (!btn) return;
      const value = btn.getAttribute("data-copy");
      if (!value) return;

      const orig = btn.getAttribute("data-copy-label") || btn.textContent;
      btn.setAttribute("data-copy-label", orig);

      copyText(value).then(() => {
        btn.classList.add("copied");
        btn.textContent = "Zkopírováno";
        window.setTimeout(() => {
          btn.classList.remove("copied");
          btn.textContent = orig;
        }, 1400);
      }).catch(() => {
        btn.textContent = "Nelze kopírovat";
        window.setTimeout(() => {
          btn.textContent = orig;
        }, 1400);
      });
    });
  }

  /* ------------------------------------------------------------------------
     Interactive Explorer
     ------------------------------------------------------------------------ */
  function initExplorer() {
    const dataEl = document.getElementById("faults-data");
    const tbody = document.getElementById("faults-tbody");
    if (!dataEl || !tbody) return;

    let rawFaults = [];
    try {
      const parsed = JSON.parse(dataEl.textContent || "[]");
      rawFaults = Array.isArray(parsed) ? parsed : (parsed.faults || []);
    } catch {
      tbody.innerHTML = '<tr><td colspan="6" class="empty-state">Nepodařilo se načíst data chyb.</td></tr>';
      return;
    }

    // Pre-index each fault for fast search & filtering
    const faults = rawFaults.map((f, idx) => {
      const act = extractAct(f);
      const featured = isTruthy(f.featured);
      const inForce = f.in_force === undefined || f.in_force === "" ? true : isTruthy(f.in_force);
      const haystack = normalizeText([
        f.id,
        f.family,
        f.kind,
        f.basis,
        f.citation,
        f.provision_id,
        f.words,
        f.target_citation,
        f.target_id,
        f.explanation,
        f.severity,
        f.source,
        f.where,
        f.cause,
        f.shape,
        f.lean_decl,
        f.lean_file,
        f.screen_note,
        act,
      ].join(" "));

      return {
        ...f,
        _idx: idx,
        _act: act,
        _featured: featured,
        _inForce: inForce,
        _haystack: haystack,
      };
    });

    const elSearch = document.getElementById("filter-search");
    const elFamily = document.getElementById("filter-family");
    const elKind = document.getElementById("filter-kind");
    const elBasis = document.getElementById("filter-basis");
    const elAct = document.getElementById("filter-act");
    const elSeverity = document.getElementById("filter-severity");
    const elSortBy = document.getElementById("sort-by");
    const elSortDir = document.getElementById("sort-dir");
    const elReset = document.getElementById("filter-reset");
    const elStatus = document.getElementById("explorer-status");
    const elPagination = document.getElementById("pagination-bar");
    const elTableWrap = document.getElementById("explorer-section");

    const state = {
      q: "",
      family: "",
      kind: "",
      basis: "",
      act: "",
      severity: "",
      sortBy: "default",
      sortDir: "asc",
      page: 1,
      expanded: new Set(),
    };

    // Populate dynamic dropdowns (kinds, acts, severities)
    function populateSelect(selectEl, values, formatter) {
      if (!selectEl) return;
      const current = selectEl.value;
      const firstOption = selectEl.querySelector("option");
      selectEl.innerHTML = "";
      if (firstOption) selectEl.appendChild(firstOption);
      values.forEach((val) => {
        const opt = document.createElement("option");
        opt.value = val;
        opt.textContent = formatter ? formatter(val) : val;
        selectEl.appendChild(opt);
      });
      if (current && values.includes(current)) {
        selectEl.value = current;
      }
    }

    const uniqueKinds = [...new Set(faults.map((f) => f.kind).filter(Boolean))].sort();
    const uniqueActs = [...new Set(faults.map((f) => f._act).filter(Boolean))].sort((a, b) =>
      a.localeCompare(b, "cs", { numeric: true })
    );
    const uniqueSeverities = [...new Set(faults.map((f) => String(f.severity || "").toLowerCase()).filter(Boolean))]
      .sort((a, b) => (SEVERITY_RANK[b] || 0) - (SEVERITY_RANK[a] || 0));

    populateSelect(elKind, uniqueKinds);
    populateSelect(elAct, uniqueActs);
    populateSelect(elSeverity, uniqueSeverities, (s) => s.toUpperCase());

    // Read initial query params if present
    try {
      const params = new URLSearchParams(window.location.search);
      if (params.get("q") && elSearch) {
        state.q = params.get("q");
        elSearch.value = state.q;
      }
      if (params.get("family") && elFamily) {
        state.family = params.get("family");
        elFamily.value = state.family;
      }
      if (params.get("kind") && elKind) {
        state.kind = params.get("kind");
        elKind.value = state.kind;
      }
      if (params.get("basis") && elBasis) {
        state.basis = params.get("basis");
        elBasis.value = state.basis;
      }
      if (params.get("act") && elAct) {
        state.act = params.get("act");
        elAct.value = state.act;
      }
    } catch {
      // ignore URL parsing errors
    }

    function filterAndSort() {
      const qNorm = normalizeText(state.q.trim());
      const tokens = qNorm ? qNorm.split(/\s+/).filter(Boolean) : [];

      const filtered = faults.filter((f) => {
        if (state.family && f.family !== state.family) return false;
        if (state.kind && f.kind !== state.kind) return false;
        if (state.basis && f.basis !== state.basis) return false;
        if (state.act && f._act !== state.act) return false;
        if (state.severity && String(f.severity || "").toLowerCase() !== state.severity) return false;
        if (tokens.length > 0) {
          for (let i = 0; i < tokens.length; i++) {
            if (!f._haystack.includes(tokens[i])) return false;
          }
        }
        return true;
      });

      const dir = state.sortDir === "desc" ? -1 : 1;
      filtered.sort((a, b) => {
        if (state.sortBy === "default") {
          if (a._featured !== b._featured) return a._featured ? -1 : 1;
          const br = (BASIS_RANK[b.basis] || 0) - (BASIS_RANK[a.basis] || 0);
          if (br !== 0) return br;
          const sr = (SEVERITY_RANK[String(b.severity || "").toLowerCase()] || 0) -
                     (SEVERITY_RANK[String(a.severity || "").toLowerCase()] || 0);
          if (sr !== 0) return sr;
          return String(a.citation || "").localeCompare(String(b.citation || ""), "cs", { numeric: true });
        }
        if (state.sortBy === "severity") {
          const sa = SEVERITY_RANK[String(a.severity || "").toLowerCase()] || 0;
          const sb = SEVERITY_RANK[String(b.severity || "").toLowerCase()] || 0;
          return (sa - sb) * dir || a._idx - b._idx;
        }
        if (state.sortBy === "basis") {
          const ba = BASIS_RANK[a.basis] || 0;
          const bb = BASIS_RANK[b.basis] || 0;
          return (ba - bb) * dir || a._idx - b._idx;
        }
        const va = String(a[state.sortBy] || "");
        const vb = String(b[state.sortBy] || "");
        return va.localeCompare(vb, "cs", { numeric: true }) * dir || a._idx - b._idx;
      });

      return filtered;
    }

    function renderDetailDrawer(f) {
      const url = formatSafeUrl(f.official_url);
      const hasLean = Boolean(f.lean_file || f.lean_decl);
      const quoteHtml = highlightQuote(f.words, f.target_citation, state.q);

      const kvItems = [
        ["ID chyby", f.id, true],
        ["Provision ID", f.provision_id, true],
        ["Rodina / Druh", `${FAMILY_LABELS[f.family] || f.family || "—"} · ${f.kind || "—"}`, false],
        ["Základ důkazu", BASIS_LABELS[f.basis] || f.basis || "—", false],
        ["Závažnost", f.severity || "—", false],
        ["Platnost (in_force)", f._inForce ? "Ano (účinné)" : "Ne (neúčinné / zrušené)", false],
        ["Cílová citace", f.target_citation || "—", true],
        ["Cílové ID", f.target_id || "—", true],
        ["Zdroj", f.source || "—", false],
        ["Umístění (where)", f.where || "—", false],
        ["Příčina (cause)", f.cause || "—", false],
        ["Tvar (shape)", f.shape || "—", false],
      ];

      const kvHtml = kvItems
        .map(
          ([label, val, isMono]) =>
            `<div class="detail-kv"><dt>${escapeHtml(label)}</dt><dd${isMono ? ' class="mono"' : ""}>${escapeHtml(val || "—")}</dd></div>`
        )
        .join("");

      const leanSection = hasLean
        ? `<div class="lean-box">
             <p class="detail-section-label">Lean 4 formální provenience</p>
             ${f.lean_file ? `<div><span class="detail-section-label">Soubor (lean_file)</span><div class="lean-field">${escapeHtml(f.lean_file)}</div></div>` : ""}
             ${f.lean_decl ? `<div><span class="detail-section-label">Deklarace (lean_decl)</span><div class="lean-field">${escapeHtml(f.lean_decl)}</div></div>` : ""}
             <div class="citation-links">
               ${f.lean_decl ? `<button type="button" class="btn btn-xs btn-copy" data-copy="${escapeHtml(f.lean_decl)}">Kopírovat lean_decl</button>` : ""}
               ${url ? `<a class="btn btn-xs" href="${escapeHtml(url)}" target="_blank" rel="noopener noreferrer">Otevřít v e-Sbírce ↗</a>` : ""}
             </div>
           </div>`
        : `<div class="lean-box no-lean">
             <p class="detail-section-label">Provenience &amp; ověření</p>
             <p class="fault-explanation">Tato chyba není svázána s Lean 4 theorem deklarací (základ: <strong>${escapeHtml(BASIS_LABELS[f.basis] || f.basis || "—")}</strong>).</p>
             <div class="citation-links">
               ${url ? `<a class="btn btn-xs" href="${escapeHtml(url)}" target="_blank" rel="noopener noreferrer">Otevřít v e-Sbírce ↗</a>` : ""}
             </div>
           </div>`;

      return `<tr class="detail-row" data-detail-for="${escapeHtml(f.id)}">
        <td colspan="6">
          <div class="detail-drawer">
            <div>
              <p class="detail-section-label">Zákonné znění (words)</p>
              <blockquote class="fault-quote">${quoteHtml}</blockquote>
              ${f.explanation ? `<p class="detail-section-label" style="margin-top:0.85rem">Vysvětlení</p><p class="fault-explanation">${escapeHtml(f.explanation)}</p>` : ""}
              ${f.screen_note ? `<p class="fault-screen-note" style="margin-top:0.65rem"><strong>Poznámka z revize:</strong> ${escapeHtml(f.screen_note)}</p>` : ""}
              <dl class="detail-meta-grid">${kvHtml}</dl>
            </div>
            <div>${leanSection}</div>
          </div>
        </td>
      </tr>`;
    }

    function renderPagination(totalItems, totalPages) {
      if (!elPagination) return;
      if (totalItems === 0) {
        elPagination.innerHTML = "";
        return;
      }

      const start = (state.page - 1) * PAGE_SIZE + 1;
      const end = Math.min(totalItems, state.page * PAGE_SIZE);

      const pages = [];
      const addPage = (p) => {
        if (p >= 1 && p <= totalPages && !pages.includes(p)) pages.push(p);
      };
      addPage(1);
      for (let p = state.page - 2; p <= state.page + 2; p++) addPage(p);
      addPage(totalPages);
      pages.sort((a, b) => a - b);

      let buttonsHtml = `<button type="button" class="btn btn-xs" data-page="${state.page - 1}" ${state.page <= 1 ? "disabled" : ""}>← Předchozí</button>`;
      let prev = 0;
      for (const p of pages) {
        if (prev && p - prev > 1) {
          buttonsHtml += `<span class="mono" style="padding:0 0.2rem">…</span>`;
        }
        buttonsHtml += `<button type="button" class="btn btn-xs page-btn ${p === state.page ? "active" : ""}" data-page="${p}">${p}</button>`;
        prev = p;
      }
      buttonsHtml += `<button type="button" class="btn btn-xs" data-page="${state.page + 1}" ${state.page >= totalPages ? "disabled" : ""}>Další →</button>`;

      elPagination.innerHTML = `
        <div>Stránka <strong>${state.page}</strong> z <strong>${totalPages}</strong> (záznamy ${start}–${end} z ${totalItems})</div>
        <div class="pagination-buttons">${buttonsHtml}</div>
      `;
    }

    function render() {
      const filtered = filterAndSort();
      const totalItems = filtered.length;
      const totalPages = Math.max(1, Math.ceil(totalItems / PAGE_SIZE));
      if (state.page > totalPages) state.page = totalPages;

      if (elStatus) {
        if (totalItems === faults.length) {
          elStatus.textContent = `Celkem ${totalItems.toLocaleString("cs-CZ")} chyb (zobrazeno po ${PAGE_SIZE})`;
        } else {
          elStatus.textContent = `Nalezeno ${totalItems.toLocaleString("cs-CZ")} z ${faults.length.toLocaleString("cs-CZ")} chyb`;
        }
      }

      if (totalItems === 0) {
        tbody.innerHTML = '<tr><td colspan="6" class="empty-state">Žádné chyby neodpovídají zadaným filtrům.</td></tr>';
        renderPagination(0, 1);
        return;
      }

      const slice = filtered.slice((state.page - 1) * PAGE_SIZE, state.page * PAGE_SIZE);
      const rowsHtml = [];

      for (const f of slice) {
        const isExpanded = state.expanded.has(f.id);
        const url = formatSafeUrl(f.official_url);
        const sevLower = String(f.severity || "").toLowerCase();
        const basisLabel = BASIS_LABELS[f.basis] || f.basis || "—";
        const familyLabel = FAMILY_LABELS[f.family] || f.family || "—";

        const badges = [
          `<span class="badge badge-${escapeHtml(f.basis || "mechanical")}">${escapeHtml(basisLabel)}</span>`,
          sevLower ? `<span class="badge badge-sev-${escapeHtml(sevLower)}">${escapeHtml(f.severity)}</span>` : "",
          f._featured ? `<span class="badge badge-featured">★ Vybrané</span>` : "",
          !f._inForce ? `<span class="badge badge-inactive">Neúčinné</span>` : "",
        ].filter(Boolean).join(" ");

        const provBits = [];
        if (f.lean_decl) {
          provBits.push(`<span class="lean-chip" title="${escapeHtml(f.lean_decl)}">⊢ ${escapeHtml(f.lean_decl)}</span>`);
        }
        if (f.target_citation) {
          provBits.push(`<div class="mono" style="margin-top:0.25rem;color:var(--ink-secondary)">→ ${escapeHtml(f.target_citation)}</div>`);
        }
        if (!provBits.length) {
          provBits.push(`<span class="mono" style="color:var(--ink-muted)">—</span>`);
        }

        rowsHtml.push(`
          <tr class="fault-row ${isExpanded ? "expanded" : ""}" data-id="${escapeHtml(f.id)}">
            <td class="cell-badges">
              <div style="display:flex;flex-wrap:wrap;gap:0.25rem">${badges}</div>
              <span class="mono" style="font-size:0.72rem;color:var(--ink-muted)">${escapeHtml(f.id)}</span>
            </td>
            <td class="cell-citation">
              <span class="citation-text">${escapeHtml(f.citation || f.provision_id || "—")}</span>
              <div class="citation-links">
                <button type="button" class="btn btn-xs btn-copy" data-copy="${escapeHtml(f.citation || f.provision_id || f.id)}">Kopírovat</button>
                ${url ? `<a href="${escapeHtml(url)}" target="_blank" rel="noopener noreferrer">e-Sbírka ↗</a>` : ""}
              </div>
            </td>
            <td>
              <div style="display:flex;flex-direction:column;gap:0.25rem;align-items:flex-start">
                <span class="badge badge-family">${escapeHtml(familyLabel)}</span>
                <span class="badge badge-kind">${escapeHtml(f.kind || "—")}</span>
              </div>
            </td>
            <td class="cell-summary">
              <p class="summary-expl">${escapeHtml(f.explanation || "—")}</p>
              ${f.words ? `<p class="summary-quote">„${escapeHtml(f.words)}“</p>` : ""}
            </td>
            <td class="cell-provenance">${provBits.join("")}</td>
            <td style="white-space:nowrap">
              <button type="button" class="btn btn-xs" data-toggle-detail="${escapeHtml(f.id)}" aria-expanded="${isExpanded}">
                ${isExpanded ? "Skrýt ▲" : "Detail ▼"}
              </button>
            </td>
          </tr>
        `);

        if (isExpanded) {
          rowsHtml.push(renderDetailDrawer(f));
        }
      }

      tbody.innerHTML = rowsHtml.join("");
      renderPagination(totalItems, totalPages);
    }

    // Event bindings
    if (elSearch) {
      let timer = null;
      elSearch.addEventListener("input", () => {
        window.clearTimeout(timer);
        timer = window.setTimeout(() => {
          state.q = elSearch.value;
          state.page = 1;
          render();
        }, 90);
      });
    }

    function bindFilter(el, key) {
      if (!el) return;
      el.addEventListener("change", () => {
        state[key] = el.value;
        state.page = 1;
        render();
      });
    }

    bindFilter(elFamily, "family");
    bindFilter(elKind, "kind");
    bindFilter(elBasis, "basis");
    bindFilter(elAct, "act");
    bindFilter(elSeverity, "severity");
    bindFilter(elSortBy, "sortBy");

    if (elSortDir) {
      elSortDir.addEventListener("click", () => {
        state.sortDir = state.sortDir === "asc" ? "desc" : "asc";
        elSortDir.textContent = state.sortDir === "asc" ? "↑ Vzestupně" : "↓ Sestupně";
        render();
      });
    }

    if (elReset) {
      elReset.addEventListener("click", () => {
        state.q = "";
        state.family = "";
        state.kind = "";
        state.basis = "";
        state.act = "";
        state.severity = "";
        state.sortBy = "default";
        state.sortDir = "asc";
        state.page = 1;
        if (elSearch) elSearch.value = "";
        if (elFamily) elFamily.value = "";
        if (elKind) elKind.value = "";
        if (elBasis) elBasis.value = "";
        if (elAct) elAct.value = "";
        if (elSeverity) elSeverity.value = "";
        if (elSortBy) elSortBy.value = "default";
        if (elSortDir) elSortDir.textContent = "↑ Vzestupně";
        render();
      });
    }

    // Table header sort click
    document.querySelectorAll(".faults-table thead th.sortable").forEach((th) => {
      th.addEventListener("click", () => {
        const key = th.getAttribute("data-sort");
        if (!key) return;
        if (state.sortBy === key) {
          state.sortDir = state.sortDir === "asc" ? "desc" : "asc";
        } else {
          state.sortBy = key;
          state.sortDir = "asc";
        }
        if (elSortBy) elSortBy.value = state.sortBy;
        if (elSortDir) elSortDir.textContent = state.sortDir === "asc" ? "↑ Vzestupně" : "↓ Sestupně";
        render();
      });
    });

    // Expandable row toggle
    tbody.addEventListener("click", (ev) => {
      const btn = ev.target.closest("[data-toggle-detail]");
      if (!btn) return;
      const id = btn.getAttribute("data-toggle-detail");
      if (!id) return;
      if (state.expanded.has(id)) {
        state.expanded.delete(id);
      } else {
        state.expanded.add(id);
      }
      render();
    });

    // Pagination clicks
    if (elPagination) {
      elPagination.addEventListener("click", (ev) => {
        const btn = ev.target.closest("[data-page]");
        if (!btn || btn.disabled) return;
        const nextPage = Number(btn.getAttribute("data-page"));
        if (!Number.isFinite(nextPage) || nextPage < 1) return;
        state.page = nextPage;
        render();
        if (elTableWrap && typeof elTableWrap.scrollIntoView === "function") {
          elTableWrap.scrollIntoView({ behavior: "smooth", block: "start" });
        }
      });
    }

    render();
  }

  document.addEventListener("DOMContentLoaded", () => {
    initTheme();
    initCopyDelegation();
    initExplorer();
  });
})();
