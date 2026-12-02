/*
 * panel.js — Instinct DUI.
 *
 * Renders the crimson panel and speaks instinct.lua's DUI protocol:
 *   showUI / updateElements / keydown / showNotification / updateKeyboard / loadingText
 * delivered through MachoSendDuiMessage (events) or MachoGetDuiMessage (mailbox).
 */
(() => {
    "use strict";

    const IN_GAME = /CitizenFX|FiveM|Macho/i.test(navigator.userAgent);
    const FORCE_DEMO = /[?&]demo/.test(location.search);
    const NO_DEMO = /[?&]nodemo/.test(location.search) || IN_GAME;

    /* ── icons: line-weight SVGs, one per legacy "ph ph-*" name ─────────── */
    const ICONS = {
        user: '<path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/>',
        users: '<path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M22 21v-2a4 4 0 0 0-3-3.9"/>',
        globe: '<circle cx="12" cy="12" r="9"/><path d="M3 12h18"/><path d="M12 3a15 15 0 0 1 0 18a15 15 0 0 1 0-18"/>',
        crosshair: '<circle cx="12" cy="12" r="8"/><path d="M12 2v4M12 18v4M2 12h4M18 12h4"/>',
        car: '<path d="M5 17H3v-5l2-5h14l2 5v5h-2"/><path d="M3 12h18"/><circle cx="7" cy="17" r="2"/><circle cx="17" cy="17" r="2"/><path d="M9 17h6"/>',
        zap: '<path d="M13 2 4 14h7l-1 8 9-12h-7l1-8Z"/>',
        grid: '<rect x="3" y="3" width="7" height="7" rx="1.5"/><rect x="14" y="3" width="7" height="7" rx="1.5"/><rect x="3" y="14" width="7" height="7" rx="1.5"/><rect x="14" y="14" width="7" height="7" rx="1.5"/>',
        settings: '<circle cx="12" cy="12" r="3"/><path d="M19.4 15a1.7 1.7 0 0 0 .34 1.87l.06.06a2 2 0 1 1-2.83 2.83l-.06-.06a1.7 1.7 0 0 0-1.87-.34 1.7 1.7 0 0 0-1 1.56V21a2 2 0 1 1-4 0v-.09a1.7 1.7 0 0 0-1.11-1.56 1.7 1.7 0 0 0-1.87.34l-.06.06a2 2 0 1 1-2.83-2.83l.06-.06A1.7 1.7 0 0 0 4.6 15a1.7 1.7 0 0 0-1.56-1H3a2 2 0 1 1 0-4h.09A1.7 1.7 0 0 0 4.6 8.87a1.7 1.7 0 0 0-.34-1.87l-.06-.06a2 2 0 1 1 2.83-2.83l.06.06A1.7 1.7 0 0 0 9 4.6a1.7 1.7 0 0 0 1-1.56V3a2 2 0 1 1 4 0v.09a1.7 1.7 0 0 0 1 1.56 1.7 1.7 0 0 0 1.87-.34l.06-.06a2 2 0 1 1 2.83 2.83l-.06.06A1.7 1.7 0 0 0 19.4 9v.09a1.7 1.7 0 0 0 1.56 1H21a2 2 0 1 1 0 4h-.09a1.7 1.7 0 0 0-1.51.91Z"/>',
        shield: '<path d="M12 3 5 5.5v6c0 4.2 2.9 7.6 7 9.5 4.1-1.9 7-5.3 7-9.5v-6L12 3Z"/>',
        key: '<circle cx="7.5" cy="15.5" r="4.5"/><path d="m11 12 8-8"/><path d="m16 4 4 4"/>',
        wrench: '<path d="M14.7 6.3a4.5 4.5 0 1 0 5.6 5.6l-4.3-4.3 4.3-1.3-1.3-4.3-4.3 4.3Z" transform="translate(-2 2)"/>',
        eye: '<path d="M2 12s3.6-6.5 10-6.5S22 12 22 12s-3.6 6.5-10 6.5S2 12 2 12Z"/><circle cx="12" cy="12" r="3"/>',
        clock: '<circle cx="12" cy="12" r="9"/><path d="M12 7v5l3.5 2"/>',
        server: '<rect x="3" y="4" width="18" height="7" rx="2"/><rect x="3" y="13" width="18" height="7" rx="2"/><path d="M7 7.5h.01M7 16.5h.01"/>',
        folder: '<path d="M3 7a2 2 0 0 1 2-2h4l2 2h8a2 2 0 0 1 2 2v8a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V7Z"/>',
        calendar: '<rect x="3" y="5" width="18" height="16" rx="2"/><path d="M8 3v4M16 3v4M3 11h18"/>',
        swords: '<path d="m4 20 6-6"/><path d="M14 4l6 6"/><path d="m20 4-9 9"/><path d="m4 4 6 6"/>',
        activity: '<path d="M22 12h-4l-3 8-4-16-3 8H2"/>',
        dot: '<circle cx="12" cy="12" r="4"/>',
        chevron: '<path d="m9 6 6 6-6 6"/>'
    };

    const ALIASES = {
        person: "user", user: "user", users: "users", "users-three": "users",
        car: "car", jeep: "car", globe: "globe", crosshair: "crosshair",
        gear: "settings", "gear-six": "settings", shield: "shield",
        "shield-check": "shield", key: "key", wrench: "wrench", eye: "eye",
        clock: "clock", server: "server", folder: "folder", calendar: "calendar",
        swords: "swords", zap: "zap", lightning: "zap", activity: "activity",
        grid: "grid", dots: "grid", "caret-right": "chevron", "arrow-right": "chevron"
    };

    function iconFor(name) {
        const key = String(name || "")
            .trim()
            .replace(/^ph-/, "")
            .replace(/^ph\s+/, "")
            .toLowerCase();
        return ICONS[ALIASES[key] || key] || ICONS.dot;
    }

    function svg(paths) {
        return '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" ' +
            'stroke-linecap="round" stroke-linejoin="round">' + paths + "</svg>";
    }

    /* ── DOM ─────────────────────────────────────────────────────────────── */
    const panel = document.getElementById("panel");
    const menuEl = document.getElementById("menu");
    const sectionEl = document.getElementById("section-label");
    const brandEl = document.getElementById("brand");
    const countEl = document.getElementById("count");
    const loadingEl = document.getElementById("loading-screen");
    const loadingTextEl = document.getElementById("loading-text");
    const keyboardEl = document.getElementById("keyboard");
    const kbTitleEl = document.getElementById("kb-title");
    const kbValueEl = document.getElementById("kb-value");
    const toastsEl = document.getElementById("toasts");
    const dotEl = document.getElementById("ac-dot");
    const providerEl = document.getElementById("ac-provider");
    const heartbeatEl = document.getElementById("ac-heartbeat");
    const detectionsEl = document.getElementById("ac-detections");

    /* ── state ───────────────────────────────────────────────────────────── */
    const state = {
        rows: [],
        index: 0,
        title: "Main Menu",
        brand: "Instinct",
        demo: false,
        live: false
    };

    const number = (value, fallback) =>
        typeof value === "number" && isFinite(value) ? value : fallback;

    const clamp = (value, min, max) => Math.min(max, Math.max(min, value));

    function valueText(el) {
        if (!el) return "";

        switch (el.type) {
            case "checkbox":
                return el.checked ? "On" : "Off";
            case "slider":
            case "slider-checkbox": {
                const step = number(el.step, 1);
                const digits = String(step).includes(".") ? String(step).split(".")[1].length : 0;
                return Number(number(el.value, number(el.min, 0))).toFixed(digits);
            }
            case "scrollable":
            case "scrollable-checkbox": {
                const values = Array.isArray(el.values) ? el.values : [];
                const index = clamp(number(el.value, 1), 1, Math.max(1, values.length));
                return values[index - 1] === undefined ? "" : String(values[index - 1]);
            }
            case "subMenu":
                return "›";
            case "button":
                return "";
            default:
                return el.locked ? "Locked" : "";
        }
    }

    function toRow(el) {
        const type = String((el && el.type) || "");

        if (type === "divider") {
            return { divider: true, label: (el && el.label) || "", value: "" };
        }

        return {
            divider: false,
            label: (el && el.label) || "Untitled",
            icon: iconFor(el && el.icon),
            value: valueText(el),
            locked: !!(el && el.locked)
        };
    }

    function titleFor(payload) {
        const categories = Array.isArray(payload.categories) ? payload.categories : null;

        if (categories && categories.length) {
            const cat = categories[clamp(number(payload.categoryIndex, 0), 0, categories.length - 1)];
            if (cat && cat.label) return String(cat.label);
        }

        const path = Array.isArray(payload.path) ? payload.path : [];
        if (path.length) return String(path[path.length - 1]);

        return "Main Menu";
    }

    /* ── rendering ───────────────────────────────────────────────────────── */
    function render() {
        menuEl.innerHTML = "";

        state.rows.forEach((row, index) => {
            const el = document.createElement("div");
            el.className = "row" + (row.divider ? " divider" : "") + (row.locked ? " locked" : "");
            el.dataset.index = String(index);
            el.setAttribute("role", "option");

            if (!row.divider) {
                el.innerHTML =
                    '<span class="icon" aria-hidden="true">' + svg(row.icon) + "</span>" +
                    '<span class="label"></span>' +
                    (row.value ? '<span class="value"></span>' : "");

                el.querySelector(".label").textContent = row.label;
                if (row.value) el.querySelector(".value").textContent = row.value;
            } else {
                el.innerHTML = '<span class="label"></span>';
                el.querySelector(".label").textContent = row.label;
            }

            menuEl.appendChild(el);
        });

        sectionEl.textContent = state.title;
        brandEl.textContent = state.brand;
        applyActive(state.index, false);
    }

    function selectable() {
        return state.rows.map((row, index) => (row.divider ? -1 : index)).filter((i) => i >= 0);
    }

    function applyActive(index, pulse) {
        const rows = menuEl.children;
        if (!rows.length) return;

        const all = selectable();
        if (!all.length) return;

        let target = clamp(index, 0, state.rows.length - 1);
        if (state.rows[target] && state.rows[target].divider) {
            target = all.find((i) => i >= target);
            if (target === undefined) target = all[all.length - 1];
        }

        state.index = target;

        for (let i = 0; i < rows.length; i++) {
            const on = i === target;
            rows[i].classList.toggle("active", on);
            rows[i].setAttribute("aria-selected", on ? "true" : "false");
            rows[i].tabIndex = on ? 0 : -1;
        }

        const position = all.indexOf(target) + 1;
        countEl.textContent = position + "/" + all.length;

        const active = rows[target];
        if (active) active.scrollIntoView({ block: "nearest" });

        if (pulse && active) {
            active.classList.remove("pulse");
            void active.offsetWidth;
            active.classList.add("pulse");
        }
    }

    function showPanel(visible) {
        panel.classList.toggle("visible", !!visible);
        panel.setAttribute("aria-hidden", visible ? "false" : "true");
    }

    /* ── loading ─────────────────────────────────────────────────────────── */
    const shownAt = performance.now();
    let loadingDone = false;

    function hideLoading() {
        if (loadingDone) return;
        loadingDone = true;

        const delay = Math.max(0, 650 - (performance.now() - shownAt));

        window.setTimeout(() => {
            loadingEl.classList.add("hidden");
            window.setTimeout(() => loadingEl.classList.add("done"), 400);
        }, delay);
    }

    window.setLoadingText = function (text) {
        if (text) loadingTextEl.textContent = String(text);
    };

    window.hideLoading = hideLoading;

    /* in game the page is injected into a running session: the overlay only
       covers the injection moment, the panel waits for the first showUI */
    window.setTimeout(hideLoading, IN_GAME ? 1200 : 12000);

    /* ── toasts ──────────────────────────────────────────────────────────── */
    function notify(type, title, desc, duration) {
        if (!desc && !title) return;

        const toast = document.createElement("div");
        const kind = String(type || "info").toLowerCase();
        toast.className = "toast" + (kind === "success" || kind === "error" ? " " + kind : "");

        const t = document.createElement("div");
        t.className = "t";
        t.textContent = title || "INSTINCT";

        const d = document.createElement("div");
        d.className = "d";
        d.textContent = desc || "";

        toast.appendChild(t);
        if (desc) toast.appendChild(d);
        toastsEl.appendChild(toast);

        while (toastsEl.children.length > 4) toastsEl.firstElementChild.remove();

        window.requestAnimationFrame(() => toast.classList.add("in"));

        window.setTimeout(() => {
            toast.classList.remove("in");
            window.setTimeout(() => toast.remove(), 250);
        }, clamp(number(duration, 3000), 1200, 12000));
    }

    /* ── protocol ────────────────────────────────────────────────────────── */
    function applyElements(payload, isShow) {
        const elements = Array.isArray(payload.elements) ? payload.elements : [];

        state.rows = elements.map(toRow);
        state.title = titleFor(payload);
        state.live = true;
        state.demo = false;

        document.body.classList.remove("demo");

        if (payload.username) {
            state.brand = "Instinct (" + String(payload.username) + ")";
        }

        render();
        hideLoading();
        showPanel(true);

        applyActive(number(payload.index, 0), !!isShow);
    }

    function setKeyboard(payload) {
        if (payload.visible === false) {
            keyboardEl.classList.remove("open");
            return;
        }

        kbTitleEl.textContent = payload.title || "Input";
        kbValueEl.textContent = String(payload.value || "");
        keyboardEl.classList.add("open");
    }

    function handle(payload) {
        if (!payload || typeof payload !== "object") return;

        switch (payload.action) {
            case "showUI":
                if (payload.visible === false) {
                    showPanel(false);
                    keyboardEl.classList.remove("open");
                    return;
                }
                applyElements(payload, true);
                break;

            case "updateElements":
                applyElements(payload, false);
                break;

            case "keydown":
                if (state.rows.length) applyActive(number(payload.index, 0), false);
                break;

            case "showNotification":
                notify(payload.type, payload.title, payload.desc, payload.duration);
                break;

            case "updateKeyboard":
                setKeyboard(payload);
                break;

            case "loadingText":
                window.setLoadingText(payload.text);
                break;

            /* scroll / updateWeapon / updateVehicle / updateMap / updateObject /
               displayFreecam belong to the old freecam widget */
            default:
                break;
        }
    }

    /* ── bridge: every channel a Macho/CEF DUI might deliver on ──────────── */
    function ingest(raw) {
        let data = raw;

        if (typeof data === "string") {
            try { data = JSON.parse(data); } catch (e) { return; }
        }

        if (data && typeof data === "object" && typeof data.data === "string") {
            try { data = JSON.parse(data.data); } catch (e) { return; }
        }

        handle(data);
    }

    window.addEventListener("message", (e) => ingest(e.data));
    document.addEventListener("message", (e) => ingest(e.data));
    window.addEventListener("duiMessage", (e) => ingest(e.detail));
    window.addEventListener("dui-message", (e) => ingest(e.detail));
    window.addEventListener("machoMessage", (e) => ingest(e.detail));

    window.onDuiMessage = ingest;
    window.HandleDuiMessage = ingest;
    window.duiMessage = ingest;
    window.__duiMessage = ingest;

    if (typeof window.MachoGetDuiMessage === "function") {
        window.setInterval(() => {
            let message = null;
            try { message = window.MachoGetDuiMessage(); } catch (e) { return; }
            if (message) ingest(message);
        }, 16);
    }

    /* ── anticheat readout ───────────────────────────────────────────────── */
    let anticheatOverride = null;

    function getAnticheatStatus() {
        if (anticheatOverride) return anticheatOverride;
        return { provider: "FiveGuard", status: "clean", heartbeat: 3, detections: 0 };
    }

    function renderAnticheat() {
        const data = getAnticheatStatus() || {};
        const status = String(data.status || "clean").toLowerCase();

        dotEl.className = "dot" +
            (status === "scanning" || status === "warn" ? " warn" : "") +
            (status === "flagged" || status === "bad" ? " bad" : "");

        providerEl.textContent = data.provider || "—";
        heartbeatEl.textContent = data.heartbeat === undefined ? "—" : data.heartbeat + "s";
        detectionsEl.textContent = data.detections === undefined ? "—" : String(data.detections);
    }

    window.addEventListener("message", (event) => {
        let data = event.data;

        if (typeof data === "string") {
            try { data = JSON.parse(data); } catch (e) { return; }
        }

        if (data && data.type === "anticheat" && data.payload) {
            anticheatOverride = Object.assign({}, getAnticheatStatus(), data.payload);
            renderAnticheat();
        }
    });

    window.setInterval(renderAnticheat, 1000);

    /* ── interaction ─────────────────────────────────────────────────────── */
    menuEl.addEventListener("click", (event) => {
        if (state.live && IN_GAME) return; // Lua owns the selection in game

        const row = event.target.closest(".row");
        if (!row || row.classList.contains("divider")) return;

        applyActive(Number(row.dataset.index), true);
    });

    if (!IN_GAME) {
        document.addEventListener("keydown", (event) => {
            const all = selectable();
            if (!all.length) return;

            const current = all.indexOf(state.index);
            const move = (delta) => applyActive(all[(current + delta + all.length) % all.length], false);

            if (event.key === "ArrowDown") { event.preventDefault(); move(1); }
            else if (event.key === "ArrowUp") { event.preventDefault(); move(-1); }
            else if (event.key === "Home") { event.preventDefault(); applyActive(all[0], false); }
            else if (event.key === "End") { event.preventDefault(); applyActive(all[all.length - 1], false); }
        });

        /* optional idle cursor hide (browser preview only) */
        let idleTimer = 0;
        const wake = () => {
            document.body.classList.remove("idle");
            window.clearTimeout(idleTimer);
            idleTimer = window.setTimeout(() => document.body.classList.add("idle"), 2500);
        };

        window.addEventListener("mousemove", wake, { passive: true });
        window.addEventListener("mousedown", wake, { passive: true });
        window.addEventListener("keydown", wake);
        wake();
    }

    /* ── demo fallback so the hosted page is never blank ─────────────────── */
    function startDemo() {
        if (state.live || state.demo) return;
        if (NO_DEMO && !FORCE_DEMO) return;

        state.demo = true;
        state.rows = [
            { divider: false, label: "Self", icon: iconFor("ph ph-person"), value: "" },
            { divider: false, label: "Online", icon: iconFor("ph ph-globe"), value: "" },
            { divider: false, label: "Weapon", icon: iconFor("ph ph-crosshair"), value: "" },
            { divider: false, label: "Vehicle", icon: iconFor("ph ph-car"), value: "" },
            { divider: false, label: "Exploits", icon: iconFor("ph ph-lightning"), value: "" },
            { divider: false, label: "Miscellaneous", icon: iconFor("ph ph-grid"), value: "" },
            { divider: false, label: "Settings", icon: iconFor("ph ph-gear"), value: "" }
        ];
        state.title = "Main Menu";
        state.brand = "Instinct (Prodigy)";
        state.index = 0;

        document.body.classList.add("demo");
        render();
        hideLoading();
        showPanel(true);
        applyActive(0, false);
    }

    renderAnticheat();

    if (FORCE_DEMO) startDemo();
    else if (!NO_DEMO) window.setTimeout(startDemo, 1000);
})();
