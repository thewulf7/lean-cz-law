/* ==========================================================================
   Žurnálka — Ladění českých zákonů (zurnalka.cz)
   Vanilla JS Interactive Explorer, PR-Review Threads, Auth, Suggestions & Moderation
   Zero external dependencies.
   ========================================================================== */

(function () {
  "use strict";

  const PAGE_SIZE = 50;
  const THEME_KEY = "zurnalka-theme";
  const MUTATING_METHODS = new Set(["POST", "PUT", "PATCH", "DELETE"]);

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

  const HIERARCHY_LAYER_LABELS = {
    constitutional_court: "Nález ÚS",
    constitution: "Ústava / LZPS",
    eu_law: "Právo EU",
    international_treaty: "Mez. smlouva",
  };

  const HIERARCHY_LAYER_KEYS = new Set(Object.keys(HIERARCHY_LAYER_LABELS));

  const VERDICTS = [
    { key: "confirm", icon: "✓", label: "Potvrdit" },
    { key: "false_positive", icon: "✗", label: "Falešný poplach" },
    { key: "needs_context", icon: "?", label: "Vyžaduje kontext" },
    { key: "fixed_in_amendment", icon: "↻", label: "Opraveno novelou" },
  ];

  const VERDICT_MAP = Object.fromEntries(VERDICTS.map((v) => [v.key, v]));

  const DEFAULT_KINDS_BY_FAMILY = {
    reference: ["danglingRef", "refToInactive", "wrongReference"],
    numbering: ["duplicateDesignation", "designationGap"],
    wording: ["punctuation", "extraWord", "missingWord", "typo"],
    logic: ["circular", "conflictingDefinition", "contradiction", "impossibleDuty", "gap"],
    outdated: ["staleName", "expired", "derogated"],
  };

  const SUGGESTION_STATUS_LABELS = {
    approved: "Schváleno",
    pending: "Čeká na recenzi",
    rejected: "Zamítnuto",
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

  const appState = {
    available: false,
    providers: { local: true, github: false },
    me: null,
    summaries: {},
    threads: new Map(),
    threadLoading: new Set(),
    suggestions: [],
    suggestionsTab: "approved",
    moderationTab: "audit",
    drafts: new Map(),
    openInline: null, // { type: 'reply'|'edit'|'hide'|'restore'|'lock', faultId, commentId? }
    pendingAfterLogin: null,
    faults: [],
    kindsByFamily: {},
    explorerApi: null,
  };

  /* ------------------------------------------------------------------------
     Core Utilities (Strict Escaping, Normalization, Dates, Toasts)
     ------------------------------------------------------------------------ */
  function esc(value) {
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

  function formatTimestamp(iso) {
    if (!iso) return "";
    const d = new Date(iso);
    if (Number.isNaN(d.getTime())) return String(iso);
    try {
      return d.toLocaleString("cs-CZ", {
        day: "numeric",
        month: "numeric",
        year: "numeric",
        hour: "2-digit",
        minute: "2-digit",
      });
    } catch {
      return d.toISOString().slice(0, 16).replace("T", " ");
    }
  }

  function isMod(user) {
    return Boolean(user && (user.role === "reviewer" || user.role === "admin"));
  }

  function isAdmin(user) {
    return Boolean(user && user.role === "admin");
  }

  function renderRoleBadge(role) {
    if (role !== "reviewer" && role !== "admin") return "";
    return `<span class="role-badge role-${esc(role)}">${esc(role)}</span>`;
  }

  function showToast(message, isError) {
    const region = document.getElementById("toast-region");
    if (!region) return;
    const el = document.createElement("div");
    el.className = isError ? "toast toast-error" : "toast";
    el.textContent = String(message || "");
    region.appendChild(el);
    window.setTimeout(() => {
      if (el.parentNode) el.parentNode.removeChild(el);
    }, 3600);
  }

  function highlightQuote(words, targetCitation, query) {
    const raw = String(words || "");
    if (!raw) return '<span class="mono">—</span>';

    const escaped = esc(raw);
    const needle =
      query && query.trim().length >= 2
        ? query.trim()
        : targetCitation && targetCitation.trim().length >= 2
          ? targetCitation.trim()
          : "";

    if (!needle) return escaped;

    const escapedNeedle = esc(needle).replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
    try {
      const re = new RegExp(`(${escapedNeedle})`, "gi");
      return escaped.replace(re, "<mark>$1</mark>");
    } catch {
      return escaped;
    }
  }

  /* ------------------------------------------------------------------------
     API Client (100% aligned with zurnalka-api OpenAPI contract)
     ------------------------------------------------------------------------ */
  async function apiFetch(url, options) {
    const opts = options ? { ...options } : {};
    const method = String(opts.method || "GET").toUpperCase();
    const headers = { ...(opts.headers || {}) };

    if (MUTATING_METHODS.has(method)) {
      headers["X-Requested-With"] = "fetch";
      headers["Content-Type"] = "application/json";
    }

    const fetchOpts = {
      method,
      credentials: "same-origin",
      headers,
    };

    if (opts.body !== undefined) {
      fetchOpts.body = typeof opts.body === "string" ? opts.body : JSON.stringify(opts.body);
    }

    let res;
    try {
      res = await fetch(url, fetchOpts);
    } catch {
      return { ok: false, status: 0, data: null, error: "Server není dostupný." };
    }

    if (res.status === 204) {
      return { ok: true, status: 204, data: null, error: "" };
    }

    let data = null;
    const ct = res.headers.get("content-type") || "";
    if (ct.includes("application/json")) {
      try {
        data = await res.json();
      } catch {
        data = null;
      }
    }

    if (!res.ok) {
      const msg =
        (data && (data.error || data.message || data.detail)) ||
        (res.status === 401
          ? "Pro tuto akci je vyžadováno přihlášení."
          : res.status === 403
            ? "Nemáte oprávnění k této akci."
            : res.status === 423
              ? "Toto vlákno je zamčené."
              : res.status === 429
                ? "Příliš mnoho požadavků. Zkuste to prosím za chvíli."
                : `Požadavek selhal (HTTP ${res.status}).`);
      return { ok: false, status: res.status, data, error: String(msg) };
    }

    return { ok: true, status: res.status, data, error: "" };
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
     Copy-to-Clipboard Delegation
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

      copyText(value)
        .then(() => {
          btn.classList.add("copied");
          btn.textContent = "Zkopírováno";
          window.setTimeout(() => {
            btn.classList.remove("copied");
            btn.textContent = orig;
          }, 1400);
        })
        .catch(() => {
          btn.textContent = "Nelze kopírovat";
          window.setTimeout(() => {
            btn.textContent = orig;
          }, 1400);
        });
    });
  }

  /* ------------------------------------------------------------------------
     Modal Manager
     ------------------------------------------------------------------------ */
  const MODAL_IDS = [
    "auth-modal",
    "profile-modal",
    "suggest-modal",
    "suggestions-modal",
    "moderation-modal",
  ];

  function openModal(modalId) {
    const backdrop = document.getElementById("modal-backdrop");
    if (!backdrop) return;
    MODAL_IDS.forEach((id) => {
      const el = document.getElementById(id);
      if (el) el.hidden = id !== modalId;
    });
    backdrop.hidden = false;
  }

  function closeAllModals() {
    const backdrop = document.getElementById("modal-backdrop");
    if (!backdrop) return;
    backdrop.hidden = true;
    MODAL_IDS.forEach((id) => {
      const el = document.getElementById(id);
      if (el) el.hidden = true;
    });
  }

  function initModalEvents() {
    const backdrop = document.getElementById("modal-backdrop");
    if (!backdrop) return;

    backdrop.addEventListener("click", (ev) => {
      if (ev.target === backdrop || ev.target.closest("[data-modal-close]")) {
        closeAllModals();
      }
    });

    document.addEventListener("keydown", (ev) => {
      if (ev.key === "Escape" && !backdrop.hidden) {
        closeAllModals();
      }
    });
  }

  /* ------------------------------------------------------------------------
     Top Navigation / Auth Bar
     ------------------------------------------------------------------------ */
  function renderAuthBar() {
    const bar = document.getElementById("auth-bar");
    if (!bar) return;
    if (!appState.available) {
      bar.hidden = true;
      bar.innerHTML = "";
      return;
    }

    const pendingCount = appState.suggestions.filter((s) => s.status === "pending").length;
    const approvedCount = appState.suggestions.filter((s) => s.status === "approved").length;
    const totalVisibleQueue = pendingCount + approvedCount;
    const badgeTitle = `Schválené: ${approvedCount}, Čekající: ${pendingCount}`;

    const parts = [
      `<button type="button" class="btn btn-xs" data-open-suggestions title="${esc(badgeTitle)}">Návrhy komunity <span class="auth-count-badge">${esc(totalVisibleQueue)}</span></button>`,
      `<button type="button" class="btn btn-xs btn-accent" data-open-suggest>+ Navrhnout chybu</button>`,
      `<span class="auth-divider" aria-hidden="true"></span>`,
    ];

    if (appState.me) {
      const roleHtml = renderRoleBadge(appState.me.role);
      parts.push(
        `<span class="auth-user-pill">${esc(appState.me.display_name)}${roleHtml ? " " + roleHtml : ""}</span>`,
        `<button type="button" class="btn btn-xs" data-open-profile>Profil</button>`
      );
      if (isMod(appState.me)) {
        parts.push(`<button type="button" class="btn btn-xs" data-open-moderation>Moderace</button>`);
      }
      parts.push(`<button type="button" class="btn btn-xs" data-action-logout>Odhlásit</button>`);
    } else {
      parts.push(
        `<button type="button" class="btn btn-xs btn-primary" data-open-auth="login">Přihlásit se</button>`,
        `<button type="button" class="btn btn-xs" data-open-auth="register">Registrace</button>`
      );
    }

    bar.innerHTML = parts.join("");
    bar.hidden = false;
  }

  /* ------------------------------------------------------------------------
     Auth Modal (Login / Register + Optional GitHub OAuth)
     ------------------------------------------------------------------------ */
  function openAuthModal(initialTab, noticeText) {
    const body = document.getElementById("auth-modal-body");
    if (!body) return;

    let activeTab = initialTab === "register" ? "register" : "login";

    function draw(errorMsg) {
      const githubHtml = appState.providers.github
        ? `<a class="btn-github" href="/api/v1/auth/github/start">Přihlásit přes GitHub</a>`
        : "";

      const tabsHtml = `<div class="modal-tabs" role="tablist">
        <button type="button" class="modal-tab ${activeTab === "login" ? "active" : ""}" data-auth-tab="login" role="tab" aria-selected="${activeTab === "login"}">Přihlášení</button>
        <button type="button" class="modal-tab ${activeTab === "register" ? "active" : ""}" data-auth-tab="register" role="tab" aria-selected="${activeTab === "register"}">Registrace</button>
      </div>`;

      const noticeHtml = noticeText
        ? `<div class="community-disclaimer">${esc(noticeText)}</div>`
        : "";
      const errHtml = errorMsg ? `<div class="form-error">${esc(errorMsg)}</div>` : "";

      if (activeTab === "login") {
        body.innerHTML = `${tabsHtml}${noticeHtml}${errHtml}
          <form id="auth-login-form" class="form-stack">
            <div class="form-field">
              <label for="login-email">E-mail</label>
              <input id="login-email" name="email" type="email" required autocomplete="email">
            </div>
            <div class="form-field">
              <label for="login-password">Heslo</label>
              <input id="login-password" name="password" type="password" required autocomplete="current-password">
            </div>
            <button type="submit" class="btn btn-primary">Přihlásit se</button>
          </form>
          ${githubHtml}`;
      } else {
        body.innerHTML = `${tabsHtml}${noticeHtml}${errHtml}
          <form id="auth-register-form" class="form-stack">
            <div class="form-field">
              <label for="reg-email">E-mail (soukromý, nezobrazuje se veřejně)</label>
              <input id="reg-email" name="email" type="email" required autocomplete="email">
            </div>
            <div class="form-field">
              <label for="reg-name">Veřejné jméno (display_name)</label>
              <input id="reg-name" name="display_name" type="text" required minlength="2" maxlength="40" autocomplete="nickname">
              <span class="form-hint">2–40 znaků, zobrazuje se u vašich recenzí a komentářů.</span>
            </div>
            <div class="form-field">
              <label for="reg-password">Heslo</label>
              <input id="reg-password" name="password" type="password" required minlength="10" maxlength="128" autocomplete="new-password">
              <span class="form-hint">Minimálně 10 znaků.</span>
            </div>
            <div class="form-field">
              <label for="reg-bio">Krátké bio / afiliace (volitelné)</label>
              <input id="reg-bio" name="bio" type="text" maxlength="240" placeholder="Např. advokát, právní výzkumník, občan…">
            </div>
            <button type="submit" class="btn btn-primary">Vytvořit účet</button>
          </form>
          ${githubHtml}`;
      }

      body.querySelectorAll("[data-auth-tab]").forEach((btn) => {
        btn.addEventListener("click", () => {
          activeTab = btn.getAttribute("data-auth-tab") || "login";
          draw("");
        });
      });

      const loginForm = body.querySelector("#auth-login-form");
      if (loginForm) {
        loginForm.addEventListener("submit", async (ev) => {
          ev.preventDefault();
          const fd = new FormData(loginForm);
          const submitBtn = loginForm.querySelector('button[type="submit"]');
          if (submitBtn) submitBtn.disabled = true;

          const res = await apiFetch("/api/v1/auth/login", {
            method: "POST",
            body: {
              email: String(fd.get("email") || "").trim(),
              password: String(fd.get("password") || ""),
            },
          });

          if (!res.ok) {
            draw(res.error);
            return;
          }

          await onAuthChanged(res.data, "Přihlášení proběhlo úspěšně.");
        });
      }

      const regForm = body.querySelector("#auth-register-form");
      if (regForm) {
        regForm.addEventListener("submit", async (ev) => {
          ev.preventDefault();
          const fd = new FormData(regForm);
          const password = String(fd.get("password") || "");
          if (password.length < 10) {
            draw("Heslo musí mít alespoň 10 znaků.");
            return;
          }

          const submitBtn = regForm.querySelector('button[type="submit"]');
          if (submitBtn) submitBtn.disabled = true;

          const res = await apiFetch("/api/v1/auth/register", {
            method: "POST",
            body: {
              email: String(fd.get("email") || "").trim(),
              display_name: String(fd.get("display_name") || "").trim(),
              password,
              bio: String(fd.get("bio") || "").trim(),
            },
          });

          if (!res.ok) {
            draw(res.error);
            return;
          }

          await onAuthChanged(res.data, "Účet byl vytvořen a jste přihlášeni.");
        });
      }
    }

    draw("");
    openModal("auth-modal");
  }

  async function onAuthChanged(userObj, toastMsg) {
    appState.me = userObj;
    appState.threads.clear();
    appState.openInline = null;
    closeAllModals();
    renderAuthBar();
    await refreshExpandedThreads();
    if (toastMsg) showToast(toastMsg);

    const pending = appState.pendingAfterLogin;
    appState.pendingAfterLogin = null;
    if (typeof pending === "function" && appState.me) {
      pending();
    }
  }

  async function handleLogout() {
    await apiFetch("/api/v1/auth/logout", { method: "POST" });
    appState.me = null;
    appState.threads.clear();
    appState.openInline = null;
    renderAuthBar();
    await refreshExpandedThreads();
    showToast("Byli jste odhlášeni.");
  }

  /* ------------------------------------------------------------------------
     Profile Modal
     ------------------------------------------------------------------------ */
  function openProfileModal() {
    const body = document.getElementById("profile-modal-body");
    if (!body || !appState.me) return;

    function draw(errorMsg, successMsg) {
      const me = appState.me;
      const errHtml = errorMsg ? `<div class="form-error">${esc(errorMsg)}</div>` : "";
      const okHtml = successMsg ? `<div class="form-success">${esc(successMsg)}</div>` : "";

      body.innerHTML = `${errHtml}${okHtml}
        <form id="profile-form" class="form-stack">
          <div class="form-field">
            <label>E-mail (soukromý)</label>
            <input type="text" value="${esc(me.email || "")}" disabled>
            <span class="form-hint">Role: <strong>${esc(me.role || "user")}</strong> · Účet vytvořen: ${esc(formatTimestamp(me.created_at))}</span>
          </div>
          <div class="form-field">
            <label for="prof-name">Veřejné jméno (display_name)</label>
            <input id="prof-name" name="display_name" type="text" required minlength="2" maxlength="40" value="${esc(me.display_name || "")}">
          </div>
          <div class="form-field">
            <label for="prof-bio">Bio / afiliace</label>
            <textarea id="prof-bio" name="bio" rows="2" maxlength="240">${esc(me.bio || "")}</textarea>
          </div>
          <hr class="form-section-sep">
          <div class="form-field">
            <label for="prof-cur-pass">Současné heslo (pouze při změně hesla)</label>
            <input id="prof-cur-pass" name="current_password" type="password" autocomplete="current-password">
          </div>
          <div class="form-field">
            <label for="prof-new-pass">Nové heslo (min. 10 znaků)</label>
            <input id="prof-new-pass" name="new_password" type="password" minlength="10" maxlength="128" autocomplete="new-password">
          </div>
          <div class="inline-form-actions">
            <button type="button" class="btn" data-modal-close>Zavřít</button>
            <button type="submit" class="btn btn-primary">Uložit změny</button>
          </div>
        </form>`;

      const form = body.querySelector("#profile-form");
      if (form) {
        form.addEventListener("submit", async (ev) => {
          ev.preventDefault();
          const fd = new FormData(form);
          const payload = {
            display_name: String(fd.get("display_name") || "").trim(),
            bio: String(fd.get("bio") || "").trim(),
          };
          const newPassword = String(fd.get("new_password") || "");
          const currentPassword = String(fd.get("current_password") || "");

          if (newPassword) {
            if (newPassword.length < 10) {
              draw("Nové heslo musí mít alespoň 10 znaků.", "");
              return;
            }
            if (!currentPassword) {
              draw("Pro změnu hesla zadejte současné heslo.", "");
              return;
            }
            payload.current_password = currentPassword;
            payload.new_password = newPassword;
          }

          const res = await apiFetch("/api/v1/auth/me", {
            method: "PATCH",
            body: payload,
          });

          if (!res.ok) {
            draw(res.error, "");
            return;
          }

          appState.me = res.data;
          renderAuthBar();
          draw("", "Profil byl aktualizován.");
        });
      }
    }

    draw("", "");
    openModal("profile-modal");
  }

  /* ------------------------------------------------------------------------
     PR-Review Thread Rendering & Mutations
     ------------------------------------------------------------------------ */
  function renderRowReviewBadgesHtml(faultId) {
    if (!appState.available) return "";
    const sum = appState.summaries[faultId];
    if (!sum) return "";

    const chips = [];
    if (sum.comment_count > 0) {
      chips.push(`<span class="rv-chip" title="Počet komentářů">💬 ${esc(sum.comment_count)}</span>`);
    }
    const verdicts = sum.verdicts || {};
    for (const v of VERDICTS) {
      const cnt = Number(verdicts[v.key] || 0);
      if (cnt > 0) {
        chips.push(
          `<span class="rv-chip rv-${esc(v.key)}" title="${esc(v.label)}">${esc(v.icon)} ${esc(cnt)}</span>`
        );
      }
    }
    if (sum.locked) {
      chips.push(`<span class="rv-chip rv-locked" title="Vlákno zamčeno">🔒</span>`);
    }
    if (!chips.length) return "";
    return `<div class="row-review-badges">${chips.join("")}</div>`;
  }

  function updateSummaryFromThread(faultId, thread) {
    if (!thread) return;
    const comments = Array.isArray(thread.comments) ? thread.comments : [];
    const visibleCount = comments.filter((c) => c.status !== "deleted").length;
    appState.summaries[faultId] = {
      comment_count: visibleCount,
      verdicts: thread.verdicts || {
        confirm: 0,
        false_positive: 0,
        needs_context: 0,
        fixed_in_amendment: 0,
      },
      locked: Boolean(thread.locked),
    };
    if (appState.explorerApi && typeof appState.explorerApi.updateRowBadges === "function") {
      appState.explorerApi.updateRowBadges(faultId);
    }
  }

  async function loadThread(faultId, force) {
    if (!appState.available) return;
    if (!force && (appState.threads.has(faultId) || appState.threadLoading.has(faultId))) return;

    appState.threadLoading.add(faultId);
    updateReviewSectionDom(faultId);

    const res = await apiFetch(`/api/v1/findings/${encodeURIComponent(faultId)}/thread`);
    appState.threadLoading.delete(faultId);

    if (res.ok && res.data) {
      appState.threads.set(faultId, res.data);
      updateSummaryFromThread(faultId, res.data);
    }
    updateReviewSectionDom(faultId);
  }

  async function refreshExpandedThreads() {
    if (!appState.available) return;
    const sections = document.querySelectorAll(".review-section[data-review-for]");
    const tasks = [];
    sections.forEach((sec) => {
      const faultId = sec.getAttribute("data-review-for");
      if (faultId) tasks.push(loadThread(faultId, true));
    });
    await Promise.all(tasks);
  }

  function updateReviewSectionDom(faultId) {
    const sections = document.querySelectorAll(".review-section[data-review-for]");
    sections.forEach((sec) => {
      if (sec.getAttribute("data-review-for") === faultId) {
        sec.innerHTML = renderReviewSectionInner(faultId);
      }
    });
  }

  function renderVerdictPill(verdictKey) {
    const v = VERDICT_MAP[verdictKey];
    if (!v) return "";
    return `<span class="rv-chip rv-${esc(v.key)}">${esc(v.icon)} ${esc(v.label)}</span>`;
  }

  function renderInlineFormHtml(faultId, comment) {
    const oi = appState.openInline;
    if (!oi || oi.faultId !== faultId || oi.commentId !== comment.id) return "";

    if (oi.type === "reply") {
      return `<form class="inline-form" data-inline-submit="reply" data-fault-id="${esc(faultId)}" data-comment-id="${esc(comment.id)}">
        <textarea name="body" rows="2" required maxlength="4000" placeholder="Napište odpověď…"></textarea>
        <div class="inline-form-actions">
          <button type="button" class="btn btn-xs" data-inline-cancel="${esc(faultId)}">Zrušit</button>
          <button type="submit" class="btn btn-xs btn-primary">Odeslat odpověď</button>
        </div>
      </form>`;
    }

    if (oi.type === "edit") {
      return `<form class="inline-form" data-inline-submit="edit" data-fault-id="${esc(faultId)}" data-comment-id="${esc(comment.id)}">
        <textarea name="body" rows="3" required maxlength="4000">${esc(comment.body || "")}</textarea>
        <div class="inline-form-actions">
          <button type="button" class="btn btn-xs" data-inline-cancel="${esc(faultId)}">Zrušit</button>
          <button type="submit" class="btn btn-xs btn-primary">Uložit úpravu</button>
        </div>
      </form>`;
    }

    if (oi.type === "hide" || oi.type === "restore") {
      const isHide = oi.type === "hide";
      return `<form class="inline-form" data-inline-submit="${esc(oi.type)}" data-fault-id="${esc(faultId)}" data-comment-id="${esc(comment.id)}">
        <input type="text" name="reason" required minlength="3" maxlength="500" placeholder="${isHide ? "Důvod skrytí komentáře (min. 3 znaky)…" : "Důvod obnovení komentáře (min. 3 znaky)…"}">
        <div class="inline-form-actions">
          <button type="button" class="btn btn-xs" data-inline-cancel="${esc(faultId)}">Zrušit</button>
          <button type="submit" class="btn btn-xs ${isHide ? "btn-danger" : "btn-primary"}">${isHide ? "Skrýt komentář" : "Obnovit komentář"}</button>
        </div>
      </form>`;
    }

    return "";
  }

  function renderSingleCommentHtml(faultId, c, isReply, locked) {
    const author = c.author || {};
    const status = c.status || "visible";
    const isAuthor = Boolean(appState.me && author.id && appState.me.id === author.id);
    const modUser = isMod(appState.me);

    let bodyHtml = "";
    if (status === "hidden") {
      const reasonText = c.moderation_reason
        ? `[Komentář skryt moderátorem: ${c.moderation_reason}]`
        : "[Komentář skryt moderátorem]";
      bodyHtml = `<p class="comment-notice">${esc(reasonText)}</p>`;
    } else if (status === "deleted") {
      bodyHtml = `<p class="comment-notice">[Smazáno autorem]</p>`;
    } else {
      bodyHtml = `<p class="comment-body">${esc(c.body || "")}</p>`;
    }

    const actions = [];
    if (status === "visible") {
      actions.push(
        `<button type="button" class="vote-btn ${c.voted_by_me ? "voted" : ""}" data-vote-comment="${esc(c.id)}" data-fault-id="${esc(faultId)}" aria-pressed="${Boolean(c.voted_by_me)}" title="Podpořit komentář">▲ ${esc(c.votes || 0)}</button>`
      );
      if (!isReply && !locked) {
        actions.push(
          `<button type="button" class="btn btn-xs" data-inline-open="reply" data-fault-id="${esc(faultId)}" data-comment-id="${esc(c.id)}">Odpovědět</button>`
        );
      }
      if (isAuthor) {
        actions.push(
          `<button type="button" class="btn btn-xs" data-inline-open="edit" data-fault-id="${esc(faultId)}" data-comment-id="${esc(c.id)}">Upravit</button>`,
          `<button type="button" class="btn btn-xs btn-danger" data-delete-comment="${esc(c.id)}" data-fault-id="${esc(faultId)}">Smazat</button>`
        );
      }
      if (modUser) {
        actions.push(
          `<button type="button" class="btn btn-xs btn-danger" data-inline-open="hide" data-fault-id="${esc(faultId)}" data-comment-id="${esc(c.id)}">Skrýt</button>`
        );
      }
    } else if (status === "hidden" && modUser) {
      actions.push(
        `<button type="button" class="btn btn-xs" data-inline-open="restore" data-fault-id="${esc(faultId)}" data-comment-id="${esc(c.id)}">Obnovit</button>`
      );
    }

    const itemClass =
      status === "hidden"
        ? "comment-item is-hidden"
        : status === "deleted"
          ? "comment-item is-deleted"
          : "comment-item";

    return `<article class="${itemClass}" data-comment-id="${esc(c.id)}">
      <div class="comment-meta">
        <span class="comment-author">${esc(author.display_name || "Uživatel")}</span>
        ${renderRoleBadge(author.role)}
        ${c.verdict ? renderVerdictPill(c.verdict) : ""}
        <span class="comment-time">${esc(formatTimestamp(c.created_at))}</span>
        ${c.edited_at ? '<span class="comment-edited">(upraveno)</span>' : ""}
      </div>
      ${bodyHtml}
      ${actions.length ? `<div class="comment-actions">${actions.join("")}</div>` : ""}
      ${renderInlineFormHtml(faultId, c)}
    </article>`;
  }

  function renderReviewSectionInner(faultId) {
    if (appState.threadLoading.has(faultId) && !appState.threads.has(faultId)) {
      return `<div class="review-header">
        <div class="review-title-group">
          <h4 class="review-title">Komunitní recenze (PR review)</h4>
          <span class="review-provenance-note">Načítání vlákna…</span>
        </div>
      </div>`;
    }

    const thread = appState.threads.get(faultId) || {
      fault_id: faultId,
      locked: false,
      lock_reason: "",
      verdicts: { confirm: 0, false_positive: 0, needs_context: 0, fixed_in_amendment: 0 },
      my_verdict: null,
      comments: [],
    };

    const verdicts = thread.verdicts || {};
    const locked = Boolean(thread.locked);
    const modUser = isMod(appState.me);

    const lockControlHtml = modUser
      ? locked
        ? `<button type="button" class="btn btn-xs" data-unlock-thread="${esc(faultId)}">Odemknout vlákno</button>`
        : `<button type="button" class="btn btn-xs btn-danger" data-inline-open="lock" data-fault-id="${esc(faultId)}">Zamknout vlákno</button>`
      : "";

    const lockInlineFormHtml =
      modUser &&
      !locked &&
      appState.openInline &&
      appState.openInline.type === "lock" &&
      appState.openInline.faultId === faultId
        ? `<form class="inline-form" style="margin-bottom:0.85rem" data-inline-submit="lock" data-fault-id="${esc(faultId)}">
            <input type="text" name="reason" maxlength="500" placeholder="Důvod zamčení vlákna (volitelné)…">
            <div class="inline-form-actions">
              <button type="button" class="btn btn-xs" data-inline-cancel="${esc(faultId)}">Zrušit</button>
              <button type="submit" class="btn btn-xs btn-danger">Potvrdit zamčení</button>
            </div>
          </form>`
        : "";

    const lockBannerHtml = locked
      ? `<div class="review-lock-banner">🔒 <strong>Vlákno je zamčeno.</strong>${thread.lock_reason ? " " + esc(thread.lock_reason) : ""}</div>`
      : "";

    const verdictButtonsHtml = VERDICTS.map((v) => {
      const cnt = Number(verdicts[v.key] || 0);
      const isActive = thread.my_verdict === v.key;
      return `<button type="button" class="verdict-btn verdict-${esc(v.key)} ${isActive ? "active" : ""}" data-cast-verdict="${esc(v.key)}" data-fault-id="${esc(faultId)}" aria-pressed="${isActive}" ${locked ? "disabled" : ""}>
        <span>${esc(v.icon)} ${esc(v.label)}</span>
        <span class="verdict-count">${esc(cnt)}</span>
      </button>`;
    }).join("");

    // Group comments into top-level + 1-level replies
    const comments = Array.isArray(thread.comments) ? thread.comments : [];
    const byId = new Map(comments.map((c) => [c.id, c]));
    const topLevel = [];
    const repliesMap = new Map();

    for (const c of comments) {
      if (c.parent_id && byId.has(c.parent_id)) {
        if (!repliesMap.has(c.parent_id)) repliesMap.set(c.parent_id, []);
        repliesMap.get(c.parent_id).push(c);
      } else {
        topLevel.push(c);
      }
    }

    let commentsHtml = "";
    if (topLevel.length === 0) {
      commentsHtml = `<div class="comment-empty">Zatím bez komentářů. Přidejte svůj právní nebo technický posudek níže.</div>`;
    } else {
      commentsHtml = topLevel
        .map((c) => {
          const replies = repliesMap.get(c.id) || [];
          const repliesHtml = replies.length
            ? `<div class="comment-replies">${replies
                .map((r) => renderSingleCommentHtml(faultId, r, true, locked))
                .join("")}</div>`
            : "";
          return `<div>${renderSingleCommentHtml(faultId, c, false, locked)}${repliesHtml}</div>`;
        })
        .join("");
    }

    // Composer
    let composerHtml = "";
    if (locked) {
      composerHtml = `<div class="comment-empty">Přidávání nových komentářů je v zamčeném vlákně vypnuto.</div>`;
    } else if (!appState.me) {
      composerHtml = `<div class="composer-signin-prompt">
        <span>Pro přidání komentáře, odpovědi nebo verdiktu se přihlaste.</span>
        <div style="display:flex;gap:0.4rem">
          <button type="button" class="btn btn-xs btn-primary" data-open-auth="login">Přihlásit se</button>
          <button type="button" class="btn btn-xs" data-open-auth="register">Registrace</button>
        </div>
      </div>`;
    } else {
      const draft = appState.drafts.get(faultId) || { body: "", verdict: "" };
      const verdictOpts = [
        `<option value="">Bez verdiktu (pouze komentář)</option>`,
        ...VERDICTS.map(
          (v) =>
            `<option value="${esc(v.key)}" ${draft.verdict === v.key ? "selected" : ""}>${esc(v.icon)} ${esc(v.label)}</option>`
        ),
      ].join("");

      composerHtml = `<form class="comment-composer" data-comment-form="${esc(faultId)}">
        <textarea name="body" rows="3" required maxlength="4000" placeholder="Přidejte komentář k nálezu (citace, novela, právní kontext)…" data-draft-body="${esc(faultId)}">${esc(draft.body)}</textarea>
        <div class="composer-row">
          <select name="verdict" aria-label="Volitelný verdikt" data-draft-verdict="${esc(faultId)}">${verdictOpts}</select>
          <button type="submit" class="btn btn-primary">Odeslat komentář</button>
        </div>
      </form>`;
    }

    return `<div class="review-header">
        <div class="review-title-group">
          <h4 class="review-title">Komunitní recenze (PR review)</h4>
          <span class="review-provenance-note">Odděleno od formálního důkazu Lean 4</span>
        </div>
        <div>${lockControlHtml}</div>
      </div>
      ${lockInlineFormHtml}
      ${lockBannerHtml}
      <div class="verdict-bar" role="group" aria-label="Verdikty komunity">${verdictButtonsHtml}</div>
      <div class="comment-list">${commentsHtml}</div>
      ${composerHtml}`;
  }

  /* ------------------------------------------------------------------------
     Suggest Finding Modal (with Live Duplicate Hint)
     ------------------------------------------------------------------------ */
  function buildKindsByFamily(faults) {
    const map = {};
    for (const fam of Object.keys(DEFAULT_KINDS_BY_FAMILY)) {
      map[fam] = new Set(DEFAULT_KINDS_BY_FAMILY[fam]);
    }
    for (const f of faults) {
      if (f.family && f.kind) {
        if (!map[f.family]) map[f.family] = new Set();
        map[f.family].add(f.kind);
      }
    }
    const out = {};
    for (const [k, set] of Object.entries(map)) {
      out[k] = [...set].sort();
    }
    return out;
  }

  function findDuplicateCandidates(actQuery, provQuery) {
    const aNorm = normalizeText(actQuery.trim());
    const pNorm = normalizeText(provQuery.trim());
    if (aNorm.length < 2 && pNorm.length < 2) return [];

    const tokens = [aNorm, pNorm]
      .join(" ")
      .split(/\s+/)
      .filter((t) => t.length >= 2);
    if (!tokens.length) return [];

    const matches = [];
    for (const f of appState.faults) {
      let ok = true;
      for (const tok of tokens) {
        if (!f._haystack.includes(tok)) {
          ok = false;
          break;
        }
      }
      if (ok) {
        matches.push(f);
        if (matches.length >= 5) break;
      }
    }
    return matches;
  }

  function openSuggestModal() {
    if (!appState.me) {
      appState.pendingAfterLogin = () => openSuggestModal();
      openAuthModal("login", "Pro návrh nové chyby v zákoně se prosím nejprve přihlaste.");
      return;
    }

    const body = document.getElementById("suggest-modal-body");
    if (!body) return;

    const familyOptions = Object.entries(FAMILY_LABELS)
      .map(([key, label]) => `<option value="${esc(key)}">${esc(label)} (${esc(key)})</option>`)
      .join("");

    function kindOptionsFor(familyKey) {
      const list = appState.kindsByFamily[familyKey] || DEFAULT_KINDS_BY_FAMILY[familyKey] || [];
      return list.map((k) => `<option value="${esc(k)}">${esc(k)}</option>`).join("");
    }

    body.innerHTML = `<div class="community-disclaimer">
        Navržené chyby vstupují do fronty <strong>Návrhy komunity</strong> ke schválení recenzenty. Nikdy nemění ani nenahrazují formálně dokázané nálezy Lean 4.
      </div>
      <div id="suggest-error"></div>
      <form id="suggest-form" class="form-stack">
        <div class="form-grid">
          <div class="form-field">
            <label for="sug-act">Citace předpisu (act_citation)</label>
            <input id="sug-act" name="act_citation" type="text" required placeholder="Např. 89/2012 Sb.">
          </div>
          <div class="form-field">
            <label for="sug-prov">Ustanovení (provision_citation)</label>
            <input id="sug-prov" name="provision_citation" type="text" required placeholder="Např. § 123 odst. 4">
          </div>
        </div>
        <div id="suggest-duplicate-hint" hidden></div>
        <div class="form-field">
          <label for="sug-url">Oficiální odkaz na e-Sbírku (official_url)</label>
          <input id="sug-url" name="official_url" type="url" required placeholder="https://www.e-sbirka.cz/sb/2012/89#par_123">
          <span class="form-hint">Musí směřovat na <code>https://www.e-sbirka.cz/...</code></span>
        </div>
        <div class="form-grid">
          <div class="form-field">
            <label for="sug-family">Rodina chyby (family)</label>
            <select id="sug-family" name="family" required>${familyOptions}</select>
          </div>
          <div class="form-field">
            <label for="sug-kind">Druh chyby (kind)</label>
            <select id="sug-kind" name="kind" required>${kindOptionsFor("reference")}</select>
          </div>
        </div>
        <div class="form-field">
          <label for="sug-words">Přesná citace znění ze zákona (words)</label>
          <textarea id="sug-words" name="words" rows="3" required minlength="5" maxlength="2000" placeholder="Zkopírujte přesnou větu nebo pasáž z e-Sbírky…"></textarea>
        </div>
        <div class="form-field">
          <label for="sug-explanation">Vysvětlení chyby (explanation)</label>
          <textarea id="sug-explanation" name="explanation" rows="3" required minlength="10" maxlength="4000" placeholder="Popište, v čem chyba spočívá a proč je problematická…"></textarea>
        </div>
        <div class="inline-form-actions">
          <button type="button" class="btn" data-modal-close>Zrušit</button>
          <button type="submit" class="btn btn-primary">Odeslat návrh k recenzi</button>
        </div>
      </form>`;

    const form = body.querySelector("#suggest-form");
    const elAct = body.querySelector("#sug-act");
    const elProv = body.querySelector("#sug-prov");
    const elFam = body.querySelector("#sug-family");
    const elKind = body.querySelector("#sug-kind");
    const elDup = body.querySelector("#suggest-duplicate-hint");
    const elErr = body.querySelector("#suggest-error");

    if (elFam && elKind) {
      elFam.addEventListener("change", () => {
        elKind.innerHTML = kindOptionsFor(elFam.value);
      });
    }

    function updateDuplicates() {
      if (!elDup || !elAct || !elProv) return;
      const matches = findDuplicateCandidates(elAct.value, elProv.value);
      if (!matches.length) {
        elDup.hidden = true;
        elDup.innerHTML = "";
        return;
      }
      elDup.hidden = false;
      elDup.innerHTML = `<div class="duplicate-hint-box">
        <p class="duplicate-hint-title">Podobné již evidované nálezy v katalogu (${esc(matches.length)}) — můžete komentovat přímo u nich:</p>
        ${matches
          .map(
            (m) => `<div class="duplicate-hint-item">
              <div>
                <span class="mono"><strong>${esc(m.citation || m.id)}</strong></span>
                <span class="badge badge-kind">${esc(m.kind)}</span>
                <div class="form-hint">${esc(String(m.explanation || "").slice(0, 110))}</div>
              </div>
              <button type="button" class="btn btn-xs" data-jump-fault="${esc(m.id)}">Otevřít v katalogu</button>
            </div>`
          )
          .join("")}
      </div>`;
    }

    if (elAct) elAct.addEventListener("input", updateDuplicates);
    if (elProv) elProv.addEventListener("input", updateDuplicates);

    if (elDup) {
      elDup.addEventListener("click", (ev) => {
        const btn = ev.target.closest("[data-jump-fault]");
        if (!btn) return;
        const fid = btn.getAttribute("data-jump-fault");
        if (fid && appState.explorerApi && typeof appState.explorerApi.openFaultById === "function") {
          closeAllModals();
          appState.explorerApi.openFaultById(fid);
        }
      });
    }

    if (form) {
      form.addEventListener("submit", async (ev) => {
        ev.preventDefault();
        if (elErr) elErr.innerHTML = "";

        const fd = new FormData(form);
        const officialUrl = String(fd.get("official_url") || "").trim();
        if (!/^https:\/\/(www\.)?e-sbirka\.cz\//i.test(officialUrl)) {
          if (elErr) {
            elErr.innerHTML =
              '<div class="form-error">Odkaz musí být platná adresa na https://www.e-sbirka.cz/…</div>';
          }
          return;
        }

        const submitBtn = form.querySelector('button[type="submit"]');
        if (submitBtn) submitBtn.disabled = true;

        const res = await apiFetch("/api/v1/suggestions", {
          method: "POST",
          body: {
            act_citation: String(fd.get("act_citation") || "").trim(),
            provision_citation: String(fd.get("provision_citation") || "").trim(),
            official_url: officialUrl,
            words: String(fd.get("words") || "").trim(),
            family: String(fd.get("family") || ""),
            kind: String(fd.get("kind") || ""),
            explanation: String(fd.get("explanation") || "").trim(),
          },
        });

        if (submitBtn) submitBtn.disabled = false;

        if (!res.ok) {
          if (elErr) elErr.innerHTML = `<div class="form-error">${esc(res.error)}</div>`;
          return;
        }

        await refreshSuggestions();
        showToast("Návrh chyby byl odeslán do fronty komunity.");
        openSuggestionsModal("pending");
      });
    }

    openModal("suggest-modal");
  }

  /* ------------------------------------------------------------------------
     Community Suggestions Queue Modal
     ------------------------------------------------------------------------ */
  async function refreshSuggestions() {
    if (!appState.available) return;
    const res = await apiFetch("/api/v1/suggestions");
    if (res.ok && res.data) {
      appState.suggestions = Array.isArray(res.data.suggestions) ? res.data.suggestions : [];
      renderAuthBar();
    }
  }

  async function openSuggestionsModal(initialTab) {
    if (initialTab) appState.suggestionsTab = initialTab;
    const body = document.getElementById("suggestions-modal-body");
    if (!body) return;

    body.innerHTML = '<div class="empty-state">Načítání návrhů komunity…</div>';
    openModal("suggestions-modal");

    await refreshSuggestions();
    renderSuggestionsModalBody();
  }

  function renderSuggestionsModalBody() {
    const body = document.getElementById("suggestions-modal-body");
    if (!body) return;

    const byStatus = {
      approved: appState.suggestions.filter((s) => s.status === "approved"),
      pending: appState.suggestions.filter((s) => s.status === "pending"),
      rejected: appState.suggestions.filter((s) => s.status === "rejected"),
    };

    const tab = appState.suggestionsTab || "approved";
    const items = byStatus[tab] || [];
    const modUser = isMod(appState.me);

    const tabsHtml = `<div class="modal-tabs" role="tablist">
      <button type="button" class="modal-tab ${tab === "approved" ? "active" : ""}" data-sug-tab="approved">Schválené (${esc(byStatus.approved.length)})</button>
      <button type="button" class="modal-tab ${tab === "pending" ? "active" : ""}" data-sug-tab="pending">Čekající na recenzi (${esc(byStatus.pending.length)})</button>
      <button type="button" class="modal-tab ${tab === "rejected" ? "active" : ""}" data-sug-tab="rejected">Zamítnuté (${esc(byStatus.rejected.length)})</button>
    </div>`;

    const disclaimerHtml = `<div class="community-disclaimer">
      <strong>Návrh komunity</strong> — tyto nálezy pocházejí od uživatelů a procházejí recenzí moderátorů. Jsou vždy odlišeny od formálně ověřených nálezů jádra Lean 4.
    </div>`;

    let listHtml = "";
    if (items.length === 0) {
      listHtml = `<div class="empty-state">V této záložce zatím nejsou žádné návrhy.</div>`;
    } else {
      listHtml = `<div class="suggestion-list">${items
        .map((s) => {
          const safeUrl = formatSafeUrl(s.official_url);
          const submitter = s.submitter || {};
          const reviewer = s.reviewer || null;
          const statusLabel = SUGGESTION_STATUS_LABELS[s.status] || s.status;

          const decisionBar =
            modUser && s.status === "pending"
              ? `<div class="suggestion-decision-bar" data-decision-box="${esc(s.id)}">
                  <input type="text" data-decision-note="${esc(s.id)}" maxlength="1000" placeholder="Poznámka recenzenta (povinná při zamítnutí)…">
                  <button type="button" class="btn btn-xs btn-primary" data-decide-suggestion="${esc(s.id)}" data-decision="approved">✓ Schválit</button>
                  <button type="button" class="btn btn-xs btn-danger" data-decide-suggestion="${esc(s.id)}" data-decision="rejected">✗ Zamítnout</button>
                </div>`
              : "";

          const decisionInfo =
            reviewer || s.decision_note
              ? `<div class="fault-screen-note">
                  <strong>Rozhodnutí recenzenta${reviewer ? ` (${esc(reviewer.display_name)})` : ""}:</strong>
                  ${s.decision_note ? esc(s.decision_note) : esc(statusLabel)}
                  ${s.reviewed_at ? ` · <span class="mono">${esc(formatTimestamp(s.reviewed_at))}</span>` : ""}
                </div>`
              : "";

          return `<article class="suggestion-card status-${esc(s.status)}">
            <div class="fault-card-badges">
              <span class="badge badge-community">Návrh komunity</span>
              <span class="badge badge-status-${esc(s.status)}">${esc(statusLabel)}</span>
              <span class="badge badge-family">${esc(FAMILY_LABELS[s.family] || s.family)}</span>
              <span class="badge badge-kind">${esc(s.kind)}</span>
            </div>
            <div class="fault-card-citation">
              <h3>${esc(s.act_citation)} · ${esc(s.provision_citation)}</h3>
              ${safeUrl ? `<a class="btn btn-xs" href="${esc(safeUrl)}" target="_blank" rel="noopener noreferrer">e-Sbírka ↗</a>` : ""}
            </div>
            ${s.words ? `<blockquote class="fault-quote">${esc(s.words)}</blockquote>` : ""}
            ${s.explanation ? `<p class="fault-explanation">${esc(s.explanation)}</p>` : ""}
            ${decisionInfo}
            <div class="suggestion-meta">
              <span>Navrhl(a): <strong>${esc(submitter.display_name || "Uživatel")}</strong> ${renderRoleBadge(submitter.role)}</span>
              <span class="mono">${esc(formatTimestamp(s.created_at))}</span>
            </div>
            ${decisionBar}
          </article>`;
        })
        .join("")}</div>`;
    }

    body.innerHTML = `${tabsHtml}${disclaimerHtml}${listHtml}`;

    body.querySelectorAll("[data-sug-tab]").forEach((btn) => {
      btn.addEventListener("click", () => {
        appState.suggestionsTab = btn.getAttribute("data-sug-tab") || "approved";
        renderSuggestionsModalBody();
      });
    });

    body.querySelectorAll("[data-decide-suggestion]").forEach((btn) => {
      btn.addEventListener("click", async () => {
        const id = btn.getAttribute("data-decide-suggestion");
        const decision = btn.getAttribute("data-decision");
        if (!id || !decision) return;

        const noteInput = body.querySelector(`[data-decision-note="${CSS.escape(id)}"]`);
        const note = noteInput ? noteInput.value.trim() : "";

        if (decision === "rejected" && !note) {
          showToast("Při zamítnutí návrhu zadejte prosím odůvodnění.", true);
          if (noteInput) noteInput.focus();
          return;
        }

        btn.disabled = true;
        const payload = note ? { decision, note } : { decision };
        const res = await apiFetch(`/api/v1/suggestions/${encodeURIComponent(id)}/decision`, {
          method: "POST",
          body: payload,
        });

        if (!res.ok) {
          btn.disabled = false;
          showToast(res.error, true);
          return;
        }

        await refreshSuggestions();
        showToast(decision === "approved" ? "Návrh byl schválen." : "Návrh byl zamítnut.");
        renderSuggestionsModalBody();
      });
    });
  }

  /* ------------------------------------------------------------------------
     Moderation & Admin Modal
     ------------------------------------------------------------------------ */
  async function openModerationModal(initialTab) {
    if (!isMod(appState.me)) return;
    const body = document.getElementById("moderation-modal-body");
    if (!body) return;

    const adminUser = isAdmin(appState.me);
    if (initialTab === "users" && adminUser) {
      appState.moderationTab = "users";
    } else if (!adminUser) {
      appState.moderationTab = "audit";
    } else if (initialTab) {
      appState.moderationTab = initialTab;
    }

    openModal("moderation-modal");
    await renderModerationModalBody();
  }

  async function renderModerationModalBody() {
    const body = document.getElementById("moderation-modal-body");
    if (!body || !isMod(appState.me)) return;

    const adminUser = isAdmin(appState.me);
    const tab = adminUser ? appState.moderationTab : "audit";

    const tabsHtml = `<div class="modal-tabs" role="tablist">
      <button type="button" class="modal-tab ${tab === "audit" ? "active" : ""}" data-mod-tab="audit">Auditní záznam</button>
      ${adminUser ? `<button type="button" class="modal-tab ${tab === "users" ? "active" : ""}" data-mod-tab="users">Správa uživatelů</button>` : ""}
    </div>`;

    body.innerHTML = `${tabsHtml}<div class="empty-state">Načítání dat…</div>`;

    function bindTabs() {
      body.querySelectorAll("[data-mod-tab]").forEach((btn) => {
        btn.addEventListener("click", () => {
          appState.moderationTab = btn.getAttribute("data-mod-tab") || "audit";
          renderModerationModalBody();
        });
      });
    }

    if (tab === "users" && adminUser) {
      const res = await apiFetch("/api/v1/admin/users");
      if (!res.ok) {
        body.innerHTML = `${tabsHtml}<div class="form-error">${esc(res.error)}</div>`;
        bindTabs();
        return;
      }
      const users = Array.isArray(res.data?.users) ? res.data.users : [];
      const rows = users
        .map((u) => {
          const isSelf = appState.me && u.id === appState.me.id;
          const isSuspended = u.status === "suspended";
          return `<tr>
            <td><strong>${esc(u.display_name)}</strong>${u.bio ? `<div class="form-hint">${esc(u.bio)}</div>` : ""}</td>
            <td class="mono">${esc(u.email)}</td>
            <td>
              <select data-admin-role="${esc(u.id)}" ${isSelf ? "disabled" : ""} aria-label="Role pro ${esc(u.display_name)}">
                <option value="user" ${u.role === "user" ? "selected" : ""}>user</option>
                <option value="reviewer" ${u.role === "reviewer" ? "selected" : ""}>reviewer</option>
                <option value="admin" ${u.role === "admin" ? "selected" : ""}>admin</option>
              </select>
            </td>
            <td><span class="badge status-pill-${isSuspended ? "suspended" : "active"}">${isSuspended ? "Pozastaven" : "Aktivní"}</span></td>
            <td class="mono">${esc(formatTimestamp(u.created_at))}</td>
            <td>
              <button type="button" class="btn btn-xs ${isSuspended ? "btn-primary" : "btn-danger"}" data-admin-status="${esc(u.id)}" data-next-status="${isSuspended ? "active" : "suspended"}" ${isSelf ? "disabled" : ""}>
                ${isSuspended ? "Aktivovat" : "Pozastavit"}
              </button>
            </td>
          </tr>`;
        })
        .join("");

      body.innerHTML = `${tabsHtml}
        <div class="admin-table-wrap">
          <table class="admin-table">
            <thead>
              <tr>
                <th>Uživatel</th>
                <th>E-mail</th>
                <th>Role</th>
                <th>Stav</th>
                <th>Vytvořen</th>
                <th>Akce</th>
              </tr>
            </thead>
            <tbody>${rows || '<tr><td colspan="6" class="empty-state">Žádní uživatelé.</td></tr>'}</tbody>
          </table>
        </div>`;

      bindTabs();

      body.querySelectorAll("[data-admin-role]").forEach((sel) => {
        sel.addEventListener("change", async () => {
          const uid = sel.getAttribute("data-admin-role");
          const nextRole = sel.value;
          const r = await apiFetch(`/api/v1/admin/users/${encodeURIComponent(uid)}`, {
            method: "PATCH",
            body: { role: nextRole, reason: `Změna role na ${nextRole}` },
          });
          if (!r.ok) {
            showToast(r.error, true);
            renderModerationModalBody();
            return;
          }
          showToast(`Role uživatele změněna na ${nextRole}.`);
        });
      });

      body.querySelectorAll("[data-admin-status]").forEach((btn) => {
        btn.addEventListener("click", async () => {
          const uid = btn.getAttribute("data-admin-status");
          const nextStatus = btn.getAttribute("data-next-status");
          btn.disabled = true;
          const r = await apiFetch(`/api/v1/admin/users/${encodeURIComponent(uid)}`, {
            method: "PATCH",
            body: {
              status: nextStatus,
              reason: nextStatus === "suspended" ? "Pozastaveno administrátorem" : "Obnoveno administrátorem",
            },
          });
          if (!r.ok) {
            showToast(r.error, true);
          } else {
            showToast(nextStatus === "suspended" ? "Účet byl pozastaven." : "Účet byl aktivován.");
          }
          renderModerationModalBody();
        });
      });
    } else {
      const res = await apiFetch("/api/v1/admin/audit");
      if (!res.ok) {
        body.innerHTML = `${tabsHtml}<div class="form-error">${esc(res.error)}</div>`;
        bindTabs();
        return;
      }
      const events = Array.isArray(res.data?.events) ? res.data.events : [];
      const rows = events
        .map(
          (e) => `<tr>
            <td class="mono">${esc(formatTimestamp(e.created_at))}</td>
            <td><strong>${esc(e.actor_name || "—")}</strong></td>
            <td class="mono">${esc(e.action || "—")}</td>
            <td class="mono">${esc(e.target_type || "")}${e.target_id ? ` / ${esc(e.target_id)}` : ""}</td>
            <td>${esc(e.reason || "—")}</td>
          </tr>`
        )
        .join("");

      body.innerHTML = `${tabsHtml}
        <div class="admin-table-wrap">
          <table class="admin-table">
            <thead>
              <tr>
                <th>Čas</th>
                <th>Aktér</th>
                <th>Akce</th>
                <th>Cíl</th>
                <th>Důvod</th>
              </tr>
            </thead>
            <tbody>${rows || '<tr><td colspan="5" class="empty-state">Zatím žádné moderační záznamy.</td></tr>'}</tbody>
          </table>
        </div>`;

      bindTabs();
    }
  }

  /* ------------------------------------------------------------------------
     Global Interactive Event Delegation (Auth Bar + Review Threads)
     ------------------------------------------------------------------------ */
  function initInteractiveEvents() {
    document.addEventListener("click", async (ev) => {
      const target = ev.target;

      // Auth bar & global openers
      const authBtn = target.closest("[data-open-auth]");
      if (authBtn) {
        openAuthModal(authBtn.getAttribute("data-open-auth"), "");
        return;
      }

      if (target.closest("[data-open-profile]")) {
        openProfileModal();
        return;
      }

      if (target.closest("[data-open-suggest]")) {
        openSuggestModal();
        return;
      }

      if (target.closest("[data-open-suggestions]")) {
        openSuggestionsModal("approved");
        return;
      }

      if (target.closest("[data-open-moderation]")) {
        openModerationModal("audit");
        return;
      }

      if (target.closest("[data-action-logout]")) {
        await handleLogout();
        return;
      }

      // Verdict button
      const verdictBtn = target.closest("[data-cast-verdict]");
      if (verdictBtn && !verdictBtn.disabled) {
        const verdict = verdictBtn.getAttribute("data-cast-verdict");
        const faultId = verdictBtn.getAttribute("data-fault-id");
        if (!verdict || !faultId) return;
        if (!appState.me) {
          openAuthModal("login", "Pro udělení verdiktu se prosím přihlaste.");
          return;
        }
        verdictBtn.disabled = true;
        const res = await apiFetch(`/api/v1/findings/${encodeURIComponent(faultId)}/verdict`, {
          method: "PUT",
          body: { verdict },
        });
        if (!res.ok) {
          showToast(res.error, true);
        } else {
          showToast("Verdikt byl uložen.");
        }
        await loadThread(faultId, true);
        return;
      }

      // Vote button
      const voteBtn = target.closest("[data-vote-comment]");
      if (voteBtn) {
        const commentId = voteBtn.getAttribute("data-vote-comment");
        const faultId = voteBtn.getAttribute("data-fault-id");
        if (!commentId || !faultId) return;
        if (!appState.me) {
          openAuthModal("login", "Pro hlasování u komentáře se prosím přihlaste.");
          return;
        }
        voteBtn.disabled = true;
        const res = await apiFetch(`/api/v1/comments/${encodeURIComponent(commentId)}/vote`, {
          method: "POST",
        });
        if (!res.ok) {
          showToast(res.error, true);
          voteBtn.disabled = false;
          return;
        }
        const thread = appState.threads.get(faultId);
        if (thread && Array.isArray(thread.comments) && res.data) {
          const item = thread.comments.find((c) => c.id === commentId);
          if (item) {
            item.voted_by_me = Boolean(res.data.voted);
            item.votes = Number(res.data.votes || 0);
          }
          updateReviewSectionDom(faultId);
        } else {
          await loadThread(faultId, true);
        }
        return;
      }

      // Delete own comment
      const delBtn = target.closest("[data-delete-comment]");
      if (delBtn) {
        const commentId = delBtn.getAttribute("data-delete-comment");
        const faultId = delBtn.getAttribute("data-fault-id");
        if (!commentId || !faultId) return;
        if (!window.confirm("Opravdu chcete smazat svůj komentář?")) return;

        delBtn.disabled = true;
        const res = await apiFetch(`/api/v1/comments/${encodeURIComponent(commentId)}`, {
          method: "DELETE",
        });
        if (!res.ok) {
          showToast(res.error, true);
          delBtn.disabled = false;
          return;
        }
        showToast("Komentář byl smazán.");
        await loadThread(faultId, true);
        return;
      }

      // Unlock thread
      const unlockBtn = target.closest("[data-unlock-thread]");
      if (unlockBtn) {
        const faultId = unlockBtn.getAttribute("data-unlock-thread");
        if (!faultId) return;
        unlockBtn.disabled = true;
        const res = await apiFetch(`/api/v1/threads/finding/${encodeURIComponent(faultId)}/lock`, {
          method: "POST",
          body: { locked: false },
        });
        if (!res.ok) {
          showToast(res.error, true);
        } else {
          showToast("Vlákno bylo odemčeno.");
        }
        await loadThread(faultId, true);
        return;
      }

      // Open inline form (reply / edit / hide / restore / lock)
      const inlineOpen = target.closest("[data-inline-open]");
      if (inlineOpen) {
        const type = inlineOpen.getAttribute("data-inline-open");
        const faultId = inlineOpen.getAttribute("data-fault-id");
        const commentId = inlineOpen.getAttribute("data-comment-id") || null;
        if (!type || !faultId) return;
        if (type === "reply" && !appState.me) {
          openAuthModal("login", "Pro odpověď na komentář se prosím přihlaste.");
          return;
        }
        const prevFault = appState.openInline ? appState.openInline.faultId : null;
        appState.openInline = { type, faultId, commentId };
        if (prevFault && prevFault !== faultId) updateReviewSectionDom(prevFault);
        updateReviewSectionDom(faultId);
        return;
      }

      // Cancel inline form
      const inlineCancel = target.closest("[data-inline-cancel]");
      if (inlineCancel) {
        const faultId = inlineCancel.getAttribute("data-inline-cancel");
        appState.openInline = null;
        if (faultId) updateReviewSectionDom(faultId);
        return;
      }
    });

    // Preserve composer drafts as user types
    document.addEventListener("input", (ev) => {
      const bodyEl = ev.target.closest("[data-draft-body]");
      if (bodyEl) {
        const fid = bodyEl.getAttribute("data-draft-body");
        if (fid) {
          const cur = appState.drafts.get(fid) || { body: "", verdict: "" };
          cur.body = bodyEl.value;
          appState.drafts.set(fid, cur);
        }
      }
    });

    document.addEventListener("change", (ev) => {
      const verdictEl = ev.target.closest("[data-draft-verdict]");
      if (verdictEl) {
        const fid = verdictEl.getAttribute("data-draft-verdict");
        if (fid) {
          const cur = appState.drafts.get(fid) || { body: "", verdict: "" };
          cur.verdict = verdictEl.value;
          appState.drafts.set(fid, cur);
        }
      }
    });

    // Submit delegation for comment composer and inline forms
    document.addEventListener("submit", async (ev) => {
      const composer = ev.target.closest("[data-comment-form]");
      if (composer) {
        ev.preventDefault();
        const faultId = composer.getAttribute("data-comment-form");
        if (!faultId) return;
        if (!appState.me) {
          openAuthModal("login", "Pro odeslání komentáře se prosím přihlaste.");
          return;
        }
        const fd = new FormData(composer);
        const bodyText = String(fd.get("body") || "").trim();
        const verdict = String(fd.get("verdict") || "").trim();
        if (!bodyText) return;

        const submitBtn = composer.querySelector('button[type="submit"]');
        if (submitBtn) submitBtn.disabled = true;

        const payload = { body: bodyText };
        if (verdict) payload.verdict = verdict;

        const res = await apiFetch(`/api/v1/findings/${encodeURIComponent(faultId)}/comments`, {
          method: "POST",
          body: payload,
        });

        if (!res.ok) {
          if (submitBtn) submitBtn.disabled = false;
          showToast(res.error, true);
          return;
        }

        appState.drafts.delete(faultId);
        showToast("Komentář byl přidán.");
        await loadThread(faultId, true);
        return;
      }

      const inlineForm = ev.target.closest("[data-inline-submit]");
      if (inlineForm) {
        ev.preventDefault();
        const type = inlineForm.getAttribute("data-inline-submit");
        const faultId = inlineForm.getAttribute("data-fault-id");
        const commentId = inlineForm.getAttribute("data-comment-id");
        if (!type || !faultId) return;

        const fd = new FormData(inlineForm);
        const submitBtn = inlineForm.querySelector('button[type="submit"]');
        if (submitBtn) submitBtn.disabled = true;

        let res;
        if (type === "reply") {
          const bodyText = String(fd.get("body") || "").trim();
          if (!bodyText) {
            if (submitBtn) submitBtn.disabled = false;
            return;
          }
          res = await apiFetch(`/api/v1/findings/${encodeURIComponent(faultId)}/comments`, {
            method: "POST",
            body: { body: bodyText, parent_id: commentId },
          });
        } else if (type === "edit") {
          const bodyText = String(fd.get("body") || "").trim();
          if (!bodyText) {
            if (submitBtn) submitBtn.disabled = false;
            return;
          }
          res = await apiFetch(`/api/v1/comments/${encodeURIComponent(commentId)}`, {
            method: "PATCH",
            body: { body: bodyText },
          });
        } else if (type === "hide" || type === "restore") {
          const reason = String(fd.get("reason") || "").trim();
          if (reason.length < 3) {
            if (submitBtn) submitBtn.disabled = false;
            showToast("Zadejte důvod moderace (alespoň 3 znaky).", true);
            return;
          }
          res = await apiFetch(`/api/v1/comments/${encodeURIComponent(commentId)}/moderate`, {
            method: "POST",
            body: { action: type, reason },
          });
        } else if (type === "lock") {
          const reason = String(fd.get("reason") || "").trim();
          const payload = reason ? { locked: true, reason } : { locked: true };
          res = await apiFetch(`/api/v1/threads/finding/${encodeURIComponent(faultId)}/lock`, {
            method: "POST",
            body: payload,
          });
        }

        if (!res || !res.ok) {
          if (submitBtn) submitBtn.disabled = false;
          showToast((res && res.error) || "Akce selhala.", true);
          return;
        }

        appState.openInline = null;
        showToast(
          type === "reply"
            ? "Odpověď byla přidána."
            : type === "edit"
              ? "Komentář byl upraven."
              : type === "hide"
                ? "Komentář byl skryt."
                : type === "restore"
                  ? "Komentář byl obnoven."
                  : "Vlákno bylo zamčeno."
        );
        await loadThread(faultId, true);
      }
    });
  }

  /* ------------------------------------------------------------------------
     Interactive Backend Discovery (Graceful Static Read-Only Fallback)
     ------------------------------------------------------------------------ */
  async function initInteractive() {
    if (window.location.protocol === "file:") {
      appState.available = false;
      return;
    }

    const provRes = await apiFetch("/api/v1/auth/providers");
    if (!provRes.ok || !provRes.data || typeof provRes.data.local !== "boolean") {
      appState.available = false;
      return;
    }

    appState.available = true;
    appState.providers = {
      local: Boolean(provRes.data.local),
      github: Boolean(provRes.data.github),
    };

    const [meRes, sumRes, sugRes] = await Promise.all([
      apiFetch("/api/v1/auth/me"),
      apiFetch("/api/v1/findings/summary"),
      apiFetch("/api/v1/suggestions"),
    ]);

    appState.me = meRes.ok && meRes.data ? meRes.data : null;
    appState.summaries = sumRes.ok && sumRes.data && typeof sumRes.data === "object" ? sumRes.data : {};
    appState.suggestions =
      sugRes.ok && sugRes.data && Array.isArray(sugRes.data.suggestions) ? sugRes.data.suggestions : [];

    renderAuthBar();

    if (appState.explorerApi && typeof appState.explorerApi.render === "function") {
      appState.explorerApi.render();
    }
    await refreshExpandedThreads();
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
      rawFaults = Array.isArray(parsed) ? parsed : parsed.faults || [];
    } catch {
      tbody.innerHTML = '<tr><td colspan="6" class="empty-state">Nepodařilo se načíst data chyb.</td></tr>';
      return;
    }

    // Pre-index each fault for fast search & filtering
    const faults = rawFaults.map((f, idx) => {
      const act = extractAct(f);
      const featured = isTruthy(f.featured);
      const inForce = f.in_force === undefined || f.in_force === "" ? true : isTruthy(f.in_force);
      const haystack = normalizeText(
        [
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
        ].join(" ")
      );

      return {
        ...f,
        _idx: idx,
        _act: act,
        _featured: featured,
        _inForce: inForce,
        _haystack: haystack,
      };
    });

    appState.faults = faults;
    appState.kindsByFamily = buildKindsByFamily(faults);

    const elSearch = document.getElementById("filter-search");
    const elFamily = document.getElementById("filter-family");
    const elKind = document.getElementById("filter-kind");
    const elLayer = document.getElementById("f-layer");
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
      layer: "",
      basis: "",
      act: "",
      severity: "",
      sortBy: "default",
      sortDir: "asc",
      page: 1,
      expanded: new Set(),
    };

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
    const uniqueSeverities = [
      ...new Set(faults.map((f) => String(f.severity || "").toLowerCase()).filter(Boolean)),
    ].sort((a, b) => (SEVERITY_RANK[b] || 0) - (SEVERITY_RANK[a] || 0));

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
      if (params.get("layer") && elLayer) {
        state.layer = params.get("layer");
        elLayer.value = state.layer;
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
        if (state.layer) {
          const whereKey = String(f.where || "").trim();
          if (state.layer === "hierarchy_any") {
            if (!HIERARCHY_LAYER_KEYS.has(whereKey)) return false;
          } else if (whereKey !== state.layer) {
            return false;
          }
        }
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
          const sr =
            (SEVERITY_RANK[String(b.severity || "").toLowerCase()] || 0) -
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
      const targetUrl = formatSafeUrl(f.target_id);
      const whereKey = String(f.where || "").trim();
      const whereLabel = HIERARCHY_LAYER_LABELS[whereKey]
        ? `${HIERARCHY_LAYER_LABELS[whereKey]} (${whereKey})`
        : f.where || "—";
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
        ["Vrstva / umístění (where)", whereLabel, false],
        ["Příčina (cause)", f.cause || "—", false],
        ["Tvar (shape)", f.shape || "—", false],
      ];

      const kvHtml = kvItems
        .map(
          ([label, val, isMono]) =>
            `<div class="detail-kv"><dt>${esc(label)}</dt><dd${isMono ? ' class="mono"' : ""}>${esc(val || "—")}</dd></div>`
        )
        .join("");

      const targetLinkLabel =
        targetUrl && targetUrl.toLowerCase().includes("eur-lex.europa.eu")
          ? "Otevřít v EUR-Lex ↗"
          : targetUrl && targetUrl.toLowerCase().includes("e-sbirka.cz")
            ? "Nadřazená norma v e-Sbírce ↗"
            : "Otevřít zdroj normy ↗";

      const leanSection = hasLean
        ? `<div class="lean-box">
             <p class="detail-section-label">Lean 4 formální provenience</p>
             ${f.lean_file ? `<div><span class="detail-section-label">Soubor (lean_file)</span><div class="lean-field">${esc(f.lean_file)}</div></div>` : ""}
             ${f.lean_decl ? `<div><span class="detail-section-label">Deklarace (lean_decl)</span><div class="lean-field">${esc(f.lean_decl)}</div></div>` : ""}
             <div class="citation-links">
               ${f.lean_decl ? `<button type="button" class="btn btn-xs btn-copy" data-copy="${esc(f.lean_decl)}">Kopírovat lean_decl</button>` : ""}
               ${url ? `<a class="btn btn-xs" href="${esc(url)}" target="_blank" rel="noopener noreferrer">Otevřít v e-Sbírce ↗</a>` : ""}
               ${targetUrl ? `<a class="btn btn-xs" href="${esc(targetUrl)}" target="_blank" rel="noopener noreferrer">${esc(targetLinkLabel)}</a>` : ""}
             </div>
           </div>`
        : `<div class="lean-box no-lean">
             <p class="detail-section-label">Provenience &amp; ověření</p>
             <p class="fault-explanation">Tato chyba není svázána s Lean 4 theorem deklarací (základ: <strong>${esc(BASIS_LABELS[f.basis] || f.basis || "—")}</strong>).</p>
             <div class="citation-links">
               ${url ? `<a class="btn btn-xs" href="${esc(url)}" target="_blank" rel="noopener noreferrer">Otevřít v e-Sbírce ↗</a>` : ""}
               ${targetUrl ? `<a class="btn btn-xs" href="${esc(targetUrl)}" target="_blank" rel="noopener noreferrer">${esc(targetLinkLabel)}</a>` : ""}
             </div>
           </div>`;

      const reviewHtml = appState.available
        ? `<div class="review-section" data-review-for="${esc(f.id)}">${renderReviewSectionInner(f.id)}</div>`
        : "";

      return `<tr class="detail-row" data-detail-for="${esc(f.id)}">
        <td colspan="6">
          <div class="detail-drawer">
            <div>
              <p class="detail-section-label">Zákonné znění (words)</p>
              <blockquote class="fault-quote">${quoteHtml}</blockquote>
              ${f.explanation ? `<p class="detail-section-label" style="margin-top:0.85rem">Vysvětlení</p><p class="fault-explanation">${esc(f.explanation)}</p>` : ""}
              ${f.screen_note ? `<p class="fault-screen-note" style="margin-top:0.65rem"><strong>Poznámka z revize:</strong> ${esc(f.screen_note)}</p>` : ""}
              <dl class="detail-meta-grid">${kvHtml}</dl>
            </div>
            <div>${leanSection}</div>
          </div>
          ${reviewHtml}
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
          `<span class="badge badge-${esc(f.basis || "mechanical")}">${esc(basisLabel)}</span>`,
          sevLower ? `<span class="badge badge-sev-${esc(sevLower)}">${esc(f.severity)}</span>` : "",
          f._featured ? `<span class="badge badge-featured">★ Vybrané</span>` : "",
          !f._inForce ? `<span class="badge badge-inactive">Neúčinné</span>` : "",
        ]
          .filter(Boolean)
          .join(" ");

        const provBits = [];
        const targetUrl = formatSafeUrl(f.target_id);
        const whereKey = String(f.where || "").trim();
        const layerPillHtml = HIERARCHY_LAYER_KEYS.has(whereKey)
          ? `<span class="badge badge-layer layer-${esc(whereKey)}">${esc(HIERARCHY_LAYER_LABELS[whereKey])}</span>`
          : "";

        if (f.lean_decl) {
          provBits.push(`<span class="lean-chip" title="${esc(f.lean_decl)}">⊢ ${esc(f.lean_decl)}</span>`);
        }
        if (f.target_citation) {
          provBits.push(
            `<div class="mono" style="margin-top:0.25rem;color:var(--ink-secondary)">→ ${esc(f.target_citation)}${
              targetUrl
                ? ` <a href="${esc(targetUrl)}" target="_blank" rel="noopener noreferrer">${
                    targetUrl.toLowerCase().includes("eur-lex.europa.eu") ? "EUR-Lex ↗" : "↗"
                  }</a>`
                : ""
            }</div>`
          );
        }
        if (!provBits.length) {
          provBits.push(`<span class="mono" style="color:var(--ink-muted)">—</span>`);
        }

        rowsHtml.push(`
          <tr class="fault-row ${isExpanded ? "expanded" : ""}" data-id="${esc(f.id)}">
            <td class="cell-badges">
              <div style="display:flex;flex-wrap:wrap;gap:0.25rem">${badges}</div>
              <span class="mono" style="font-size:0.72rem;color:var(--ink-muted)">${esc(f.id)}</span>
            </td>
            <td class="cell-citation">
              <span class="citation-text">${esc(f.citation || f.provision_id || "—")}</span>
              <div class="citation-links">
                <button type="button" class="btn btn-xs btn-copy" data-copy="${esc(f.citation || f.provision_id || f.id)}">Kopírovat</button>
                ${url ? `<a href="${esc(url)}" target="_blank" rel="noopener noreferrer">e-Sbírka ↗</a>` : ""}
              </div>
            </td>
            <td>
              <div style="display:flex;flex-direction:column;gap:0.25rem;align-items:flex-start">
                <span class="badge badge-family">${esc(familyLabel)}</span>
                <span class="badge badge-kind">${esc(f.kind || "—")}</span>
                ${layerPillHtml}
              </div>
            </td>
            <td class="cell-summary">
              <p class="summary-expl">${esc(f.explanation || "—")}</p>
              ${f.words ? `<p class="summary-quote">„${esc(f.words)}“</p>` : ""}
            </td>
            <td class="cell-provenance">${provBits.join("")}</td>
            <td style="white-space:nowrap">
              <button type="button" class="btn btn-xs" data-toggle-detail="${esc(f.id)}" aria-expanded="${isExpanded}">
                ${isExpanded ? "Skrýt ▲" : "Detail ▼"}
              </button>
              <div data-row-badges="${esc(f.id)}">${renderRowReviewBadgesHtml(f.id)}</div>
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

    function updateRowBadges(faultId) {
      const hosts = tbody.querySelectorAll("[data-row-badges]");
      hosts.forEach((host) => {
        if (host.getAttribute("data-row-badges") === faultId) {
          host.innerHTML = renderRowReviewBadgesHtml(faultId);
        }
      });
    }

    function openFaultById(faultId) {
      state.q = faultId;
      state.family = "";
      state.kind = "";
      state.layer = "";
      state.basis = "";
      state.act = "";
      state.severity = "";
      state.page = 1;
      state.expanded.add(faultId);
      if (elSearch) elSearch.value = faultId;
      if (elFamily) elFamily.value = "";
      if (elKind) elKind.value = "";
      if (elLayer) elLayer.value = "";
      if (elBasis) elBasis.value = "";
      if (elAct) elAct.value = "";
      if (elSeverity) elSeverity.value = "";
      render();
      if (appState.available) {
        loadThread(faultId, false);
      }
      if (elTableWrap && typeof elTableWrap.scrollIntoView === "function") {
        elTableWrap.scrollIntoView({ behavior: "smooth", block: "start" });
      }
    }

    function filterByLayer(layerKey) {
      state.q = "";
      state.family = "";
      state.kind = "";
      state.layer = layerKey || "";
      state.basis = "";
      state.act = "";
      state.severity = "";
      state.page = 1;
      if (elSearch) elSearch.value = "";
      if (elFamily) elFamily.value = "";
      if (elKind) elKind.value = "";
      if (elLayer) elLayer.value = state.layer;
      if (elBasis) elBasis.value = "";
      if (elAct) elAct.value = "";
      if (elSeverity) elSeverity.value = "";
      render();
      if (elTableWrap && typeof elTableWrap.scrollIntoView === "function") {
        elTableWrap.scrollIntoView({ behavior: "smooth", block: "start" });
      }
    }

    appState.explorerApi = {
      render,
      updateRowBadges,
      openFaultById,
      filterByLayer,
    };

    // Hierarchy section interactive bindings (filter summary cards, layer chips, card drawer open)
    document.addEventListener("click", (ev) => {
      const layerTrigger = ev.target.closest("[data-filter-layer]");
      if (layerTrigger) {
        const layerKey = layerTrigger.getAttribute("data-filter-layer") || "";
        filterByLayer(layerKey);
        return;
      }

      const openTrigger = ev.target.closest("[data-open-fault]");
      if (openTrigger) {
        const fid = openTrigger.getAttribute("data-open-fault");
        if (fid) openFaultById(fid);
        return;
      }

      const card = ev.target.closest(".hierarchy-card[data-fault-id]");
      if (card && !ev.target.closest("a, button, input, select, textarea")) {
        const fid = card.getAttribute("data-fault-id");
        if (fid) openFaultById(fid);
      }
    });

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
    bindFilter(elLayer, "layer");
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
        state.layer = "";
        state.basis = "";
        state.act = "";
        state.severity = "";
        state.sortBy = "default";
        state.sortDir = "asc";
        state.page = 1;
        if (elSearch) elSearch.value = "";
        if (elFamily) elFamily.value = "";
        if (elKind) elKind.value = "";
        if (elLayer) elLayer.value = "";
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
        render();
      } else {
        state.expanded.add(id);
        render();
        if (appState.available) {
          loadThread(id, false);
        }
      }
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
    initModalEvents();
    initInteractiveEvents();
    initExplorer();
    initInteractive();
  });
})();
