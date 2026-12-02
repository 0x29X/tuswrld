"use strict";

/* ══════════════════════════════════════════════════════════════════════
   INSTINCT — script.js
   ══════════════════════════════════════════════════════════════════════ */

/* Flip to true only if your host composites no cursor even with the CSS
   image cursors in style.css. Draws a page-owned cursor instead. */
const USE_VIRTUAL_CURSOR = false;

const ICONS = {
  user:      "M12 12a4 4 0 1 0 0-8 4 4 0 0 0 0 8zm0 2c-4.4 0-8 2.3-8 5.2V21h16v-1.8c0-2.9-3.6-5.2-8-5.2z",
  server:    "M3 4h18v6H3V4zm0 10h18v6H3v-6zm3.5-8a1 1 0 1 0 0 2 1 1 0 0 0 0-2zm0 10a1 1 0 1 0 0 2 1 1 0 0 0 0-2z",
  crosshair: "M11 2h2v5.2A5 5 0 0 0 12 7a5 5 0 0 0-1 .2V2zM2 11h5.2A5 5 0 0 0 7 12c0 .3 0 .7.2 1H2v-2zm20 0h-5.2c.1.3.2.7.2 1 0 .3-.1.7-.2 1H22v-2zM11 22h2v-5.2c-.3.1-.7.2-1 .2s-.7-.1-1-.2V22zM12 9a3 3 0 1 0 0 6 3 3 0 0 0 0-6z",
  eye:       "M12 5C6.9 5 2.9 8.6 1.5 12c1.4 3.4 5.4 7 10.5 7s9.1-3.6 10.5-7C21.1 8.6 17.1 5 12 5zm0 11.5a4.5 4.5 0 1 1 0-9 4.5 4.5 0 0 1 0 9zm0-2.2a2.3 2.3 0 1 0 0-4.6 2.3 2.3 0 0 0 0 4.6z",
  car:       "M4.2 12.6 6 7.8A3 3 0 0 1 8.8 6h6.4A3 3 0 0 1 18 7.8l1.8 4.8V18a1 1 0 0 1-1 1h-1.4a1 1 0 0 1-1-1v-.8H7.6V18a1 1 0 0 1-1 1H5.2a1 1 0 0 1-1-1v-5.4zm2.4-.6h10.8l-1.2-3.2a1 1 0 0 0-.9-.6H8.7a1 1 0 0 0-.9.6L6.6 12zm.9 2.2a1.1 1.1 0 1 0 0 2.2 1.1 1.1 0 0 0 0-2.2zm9 0a1.1 1.1 0 1 0 0 2.2 1.1 1.1 0 0 0 0-2.2z",
  pin:       "M12 2a7 7 0 0 0-7 7c0 5 7 13 7 13s7-8 7-13a7 7 0 0 0-7-7zm0 9.5A2.5 2.5 0 1 1 12 6.5a2.5 2.5 0 0 1 0 5z",
  bolt:      "M13 2 4 14h6l-1 8 9-12h-6l1-8z",
  gear:      "M10.3 2h3.4l.5 2.4c.7.2 1.4.5 2 .9l2.2-1.1 2.4 2.4-1.1 2.2c.4.6.7 1.3.9 2l2.4.5v3.4l-2.4.5c-.2.7-.5 1.4-.9 2l1.1 2.2-2.4 2.4-2.2-1.1c-.6.4-1.3.7-2 .9l-.5 2.4h-3.4l-.5-2.4c-.7-.2-1.4-.5-2-.9l-2.2 1.1-2.4-2.4 1.1-2.2c-.4-.6-.7-1.3-.9-2L2 13.7v-3.4l2.4-.5c.2-.7.5-1.4.9-2L4.2 5.6 6.6 3.2l2.2 1.1c.6-.4 1.3-.7 2-.9L10.3 2zM12 8.6a3.4 3.4 0 1 0 0 6.8 3.4 3.4 0 0 0 0-6.8z"
};

const CATS = [
  { id: "player", label: "Player", icon: "user", items: [
    { t: "toggle", n: "Godmode",   f: "Godmode",   on: false },
    { t: "toggle", n: "Invisible", f: "Invisible", on: false },
    { t: "button", n: "Drag Player", f: "DragPlayer" }
  ]},
  { id: "server", label: "Server", icon: "server", items: [
    { t: "ac" },
    { t: "toggle", n: "Bypass Anti-Cheat", f: "BypassAnticheat", on: false }
  ]},
  { id: "combat", label: "Combat", icon: "crosshair", items: [
    { t: "toggle",   n: "Aimbot",      f: "Aimbot",      on: false },
    { t: "toggle",   n: "Silent Aim",  f: "SilentAim",   on: false },
    { t: "toggle",   n: "Rage Bot",    f: "RageBot",     on: false },
    { t: "toggle",   n: "Trigger Bot", f: "TriggerBot",  on: false },
    { t: "dropdown", n: "Aim Key",     f: "AimKey",  v: ["Shoot", "Aim"], i: 0 },
    { t: "slider",   n: "FOV",         f: "FOV",     min: 1, max: 200, step: 1, val: 90 },
    { t: "dropdown", n: "Hitbox",      f: "Hitbox",  v: ["Head", "Neck"], i: 0 }
  ]},
  { id: "visuals", label: "Visuals", icon: "eye", items: [
    { t: "toggle", n: "Player ESP",          f: "PlayerESP",   on: false },
    { t: "toggle", n: "ESP Bone / Skeleton", f: "Skeleton",    on: false },
    { t: "toggle", n: "Nametags",            f: "Nametags",    on: false },
    { t: "toggle", n: "Box ESP",             f: "BoxESP",      on: false },
    { t: "toggle", n: "Health Bar",          f: "HealthBar",   on: false },
    { t: "toggle", n: "Distance",            f: "Distance",    on: false },
    { t: "toggle", n: "Freecam",             f: "Freecam",     on: false },
    { t: "slider", n: "Freecam Speed",       f: "FreecamSpeed", min: 0.25, max: 5, step: 0.25, val: 1 }
  ]},
  { id: "vehicle", label: "Vehicle", icon: "car", items: [
    { t: "button", n: "Explode Vehicle",  f: "ExplodeVehicle" },
    { t: "slider", n: "Speed Multiplier", f: "SpeedMultiplier", min: 1, max: 5, step: 0.1, val: 1.5 }
  ]},
  { id: "teleport", label: "Teleport", icon: "pin", items: [
    { t: "button",   n: "Teleport to Waypoint", f: "TeleportWaypoint" },
    { t: "dropdown", n: "Teleport to Player",   f: "TeleportTarget", v: ["Nearest", "Tommy [24]", "Ray [31]", "Kez [12]"], i: 0 },
    { t: "button",   n: "Teleport",             f: "TeleportToPlayer" }
  ]},
  { id: "exploits", label: "Exploits", icon: "bolt", items: [
    { t: "button", n: "Kill All",  f: "KillAll" },
    { t: "toggle", n: "Spam Chat", f: "SpamChat", on: false }
  ]},
  { id: "settings", label: "Settings", icon: "gear", items: [
    { t: "slider",   n: "UI Scale",      f: "UIScale", min: 80, max: 130, step: 5, val: 100 },
    { t: "dropdown", n: "Menu Key",      f: "MenuKey", v: ["H", "F1", "Insert", "Delete"], i: 0 },
    { t: "toggle",   n: "Show Keybinds", f: "ShowKeybinds", on: false }
  ]}
];

const state = {
  open: "combat",
  sel: 0,
  visible: true,
  ac: { status: "checking", name: null }
};

const values = {};
CATS.forEach((c) => c.items.forEach((it) => {
  if (!it.n) return;
  values[c.id + "::" + it.n] = { on: !!it.on, i: it.i ?? 0, val: it.val };
}));

const $ = (id) => document.getElementById(id);
const esc = (s) => String(s ?? "").replace(/[&<>"']/g, (m) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" }[m]));
const decimals = (step) => { const s = String(step); return s.includes(".") ? (s.split(".")[1] || "").length : 0; };
const rowsOf = (cat) => cat.items.filter((i) => i.t !== "ac");
const curCat = () => CATS.find((c) => c.id === state.open) || null;

/* ══════════════════════════════════════════════════════════════════════
   BRIDGE — one payload shape for every host
   ══════════════════════════════════════════════════════════════════════ */
window.__events = [];

function postToHost(payload) {
  const json = JSON.stringify(payload);

  try {
    if (window.chrome && window.chrome.webview && typeof window.chrome.webview.postMessage === "function") {
      window.chrome.webview.postMessage(json);
      return "webview";
    }
  } catch (_) {}

  try {
    if (typeof window.GetParentResourceName === "function") {
      fetch(`https://${window.GetParentResourceName()}/instinct`, {
        method: "POST",
        headers: { "Content-Type": "application/json; charset=UTF-8" },
        body: json
      }).catch(() => {});
      return "nui";
    }
  } catch (_) {}

  try {
    if (typeof window.MachoSendDuiMessage === "function" && window.DUI_HANDLE) {
      window.MachoSendDuiMessage(window.DUI_HANDLE, json);
      return "macho";
    }
  } catch (_) {}

  return "console";
}

function sendLuaEvent(type, data) {
  const payload = Object.assign({ type }, data || {});
  window.__events.push(payload);
  if (window.__events.length > 200) window.__events.shift();

  const via = postToHost(payload);
  console.log(`[INSTINCT] ${type} -> ${JSON.stringify(payload)} (via ${via})`);

  const detail = payload.state !== undefined && typeof payload.state !== "boolean" ? String(payload.state)
               : payload.state === true ? "on"
               : payload.state === false ? "off"
               : payload.value !== undefined ? String(payload.value)
               : "";
  toast(`${payload.feature || payload.type}${detail ? " " + detail : ""}`);
  return payload;
}

/* the focus handshake: the host must focus the DUI surface or no cursor exists */
function postFocus(on) {
  const payload = { type: "Focus", state: !!on };
  window.__events.push(payload);
  const via = postToHost(payload);
  console.log(`[INSTINCT] Focus -> ${JSON.stringify(payload)} (via ${via})`);
}

/* ══════════════════════════════════════════════════════════════════════
   CURSOR
   ══════════════════════════════════════════════════════════════════════ */
/* Runtime cursor enable. Order matters: the DUI host owns the OS cursor,
   the page can only ask for it. */
function enableRuntimeCursor() {
  const msg = JSON.stringify({ type: "ShowCursor" });

  try {
    if (typeof window.MachoSendDuiMessage === "function") window.MachoSendDuiMessage(msg);
  } catch (_) {}

  try {
    if (window.chrome && window.chrome.webview && typeof window.chrome.webview.postMessage === "function") {
      window.chrome.webview.postMessage(msg);
    }
  } catch (_) {}

  try {
    const res = typeof window.GetParentResourceName === "function" ? window.GetParentResourceName() : null;
    if (res) {
      fetch(`https://${res}/duiCallback`, {
        method: "POST",
        headers: { "Content-Type": "application/json; charset=UTF-8" },
        body: msg
      }).catch(() => {});
    }
  } catch (_) {}

  document.body.style.cursor = "default";
  if (USE_VIRTUAL_CURSOR) enableVirtualCursor();
}

function focusMenu() {
  const el = $("menu");
  if (!el) return;
  if (!el.hasAttribute("tabindex")) el.setAttribute("tabindex", "-1");
  try { el.focus({ preventScroll: true }); } catch (_) { try { el.focus(); } catch (__) {} }
}

/* kept as an alias so existing call sites stay valid */
const armCursor = enableRuntimeCursor;

/* optional page-drawn cursor, only when the host composites nothing */
let vcurOn = false;

function paintVirtualCursor(x, y) {
  const el = $("vcur");
  if (!el) return;
  el.style.left = x + "px";
  el.style.top = y + "px";
}

function enableVirtualCursor() {
  if (vcurOn) return;
  vcurOn = true;
  document.documentElement.classList.add("vcursor");
  const el = $("vcur"), menuEl = $("menu");
  if (el && menuEl) {
    const r = menuEl.getBoundingClientRect();
    paintVirtualCursor(Math.round(r.left + r.width / 2), Math.round(r.top + r.height / 2));
  }
}

function disableVirtualCursor() {
  vcurOn = false;
  document.documentElement.classList.remove("vcursor");
}

["mousemove", "pointermove"].forEach((ev) => window.addEventListener(ev, (e) => {
  if (!vcurOn) return;
  paintVirtualCursor(e.clientX, e.clientY);
}, { passive: true }));

window.addEventListener("mousedown", () => {
  const el = $("vcur");
  if (!el) return;
  el.classList.add("click");
  setTimeout(() => el.classList.remove("click"), 90);
});

window.InstinctCursor = { arm: enableRuntimeCursor, focus: focusMenu, enableVirtual: enableVirtualCursor, disableVirtual: disableVirtualCursor };

window.addEventListener("focus", () => { enableRuntimeCursor(); focusMenu(); });
document.addEventListener("DOMContentLoaded", () => { enableRuntimeCursor(); focusMenu(); });
document.addEventListener("visibilitychange", () => { if (!document.hidden) { enableRuntimeCursor(); focusMenu(); } });

/* ══════════════════════════════════════════════════════════════════════
   RENDER
   ══════════════════════════════════════════════════════════════════════ */
function toast(msg) {
  const el = document.createElement("div");
  el.className = "toast";
  el.textContent = msg;
  $("toasts").appendChild(el);
  setTimeout(() => { el.classList.add("out"); setTimeout(() => el.remove(), 150); }, 950);
}

function controlHtml(cat, item) {
  const st = values[cat.id + "::" + item.n];

  if (item.t === "toggle") {
    return `<button class="tgl${st.on ? " on" : ""}" data-act="toggle" data-cat="${cat.id}" data-name="${esc(item.n)}"
      aria-pressed="${st.on}" aria-label="${esc(item.n)}"></button>`;
  }

  if (item.t === "slider") {
    const dec = decimals(item.step);
    const pct = ((st.val - item.min) / (item.max - item.min)) * 100;
    return `<span class="sl" data-act="slider" data-cat="${cat.id}" data-name="${esc(item.n)}"
        data-min="${item.min}" data-max="${item.max}" data-step="${item.step}" data-dec="${dec}">
      <span class="track"><span class="fill" style="width:${pct}%"></span><span class="knob" style="left:${pct}%"></span></span>
      <span class="val">${Number(st.val).toFixed(dec)}</span>
    </span>`;
  }

  if (item.t === "dropdown") {
    return `<span class="dd" data-act="dd" data-cat="${cat.id}" data-name="${esc(item.n)}">
      <button class="dd-btn" type="button"><span class="t">${esc(item.v[st.i])}</span><span class="car">&#9660;</span></button>
      <span class="dd-list">${item.v.map((v, i) =>
        `<span class="dd-opt${i === st.i ? " sel" : ""}" data-i="${i}">${esc(v)}</span>`).join("")}</span>
    </span>`;
  }

  if (item.t === "button") {
    return `<button class="btn" data-act="button" data-cat="${cat.id}" data-name="${esc(item.n)}">run</button>`;
  }

  return "";
}

function acRowHtml() {
  const ready = state.ac.status === "ready";
  return `<div class="ac-row${ready ? " ready" : ""}" id="acRow">
    <span class="dot"></span>
    <span>Detected AC: <b>${ready ? esc(state.ac.name) : "[Checking...]"}</b></span>
  </div>`;
}

function render() {
  $("cats").innerHTML = CATS.map((cat) => {
    const open = cat.id === state.open;
    let idx = 0;                                  /* per-category index */

    const body = cat.items.map((item) => {
      if (item.t === "ac") return acRowHtml();
      const i = idx++;
      const sel = open && i === state.sel ? " sel" : "";
      return `<div class="row${sel}" data-row="${i}" data-cat="${cat.id}">
        <span class="n">${esc(item.n)}</span><span class="c">${controlHtml(cat, item)}</span></div>`;
    }).join("");

    return `<div class="cat${open ? " open" : ""}" data-cat="${cat.id}">
      <div class="cat-hd" data-head="${cat.id}" role="button" aria-expanded="${open}" tabindex="0">
        <span class="ico"><svg viewBox="0 0 24 24"><path d="${ICONS[cat.icon]}"/></svg></span>
        <span class="lbl">${esc(cat.label)}</span>
        <span class="chev">&#10095;</span>
      </div>
      <div class="panel">${body}</div>
    </div>`;
  }).join("");

  bind();
}

/* ══════════════════════════════════════════════════════════════════════
   BINDINGS
   ══════════════════════════════════════════════════════════════════════ */
function bind() {
  $("cats").querySelectorAll(".cat-hd").forEach((head) => {
    const run = () => {
      const id = head.dataset.head;
      state.open = state.open === id ? null : id;
      state.sel = 0;
      render();
    };
    head.addEventListener("click", run);
    head.addEventListener("keydown", (e) => { if (e.key === "Enter" || e.key === " ") { e.preventDefault(); run(); } });
  });

  $("cats").querySelectorAll(".row").forEach((row) => {
    row.addEventListener("click", () => {
      if (row.dataset.cat !== state.open) return;
      state.sel = Number(row.dataset.row);
      paintSelection();
    });
  });

  $("cats").querySelectorAll('[data-act="toggle"]').forEach((btn) => {
    btn.addEventListener("click", (e) => {
      e.stopPropagation();
      const cat = CATS.find((c) => c.id === btn.dataset.cat);
      const item = cat.items.find((i) => i.n === btn.dataset.name);
      const st = values[cat.id + "::" + item.n];
      st.on = !st.on;
      btn.classList.toggle("on", st.on);
      btn.setAttribute("aria-pressed", String(st.on));
      sendLuaEvent("Toggle", { feature: item.f, state: st.on });
    });
  });

  $("cats").querySelectorAll('[data-act="slider"]').forEach((sl) => {
    const cat = CATS.find((c) => c.id === sl.dataset.cat);
    const item = cat.items.find((i) => i.n === sl.dataset.name);
    const st = values[cat.id + "::" + item.n];
    const min = Number(sl.dataset.min), max = Number(sl.dataset.max), step = Number(sl.dataset.step), dec = Number(sl.dataset.dec);
    const track = sl.querySelector(".track"), fill = sl.querySelector(".fill"), knob = sl.querySelector(".knob"), out = sl.querySelector(".val");

    const paint = (v) => {
      const pct = ((v - min) / (max - min)) * 100;
      fill.style.width = pct + "%";
      knob.style.left = pct + "%";
      out.textContent = Number(v).toFixed(dec);
      sl.classList.toggle("changed", Math.abs(v - item.val) > 1e-9);
    };

    const valueAt = (ev) => {
      const r = track.getBoundingClientRect();
      const p = Math.min(Math.max((ev.clientX - r.left) / r.width, 0), 1);
      const raw = min + p * (max - min);
      const snapped = Math.round(raw / step) * step;
      return Math.min(Math.max(Number(snapped.toFixed(dec)), min), max);
    };

    const move = (ev) => { st.val = valueAt(ev); paint(st.val); };
    const up = () => {
      window.removeEventListener("pointermove", move);
      window.removeEventListener("pointerup", up);
      sl.classList.remove("drag");
      sendLuaEvent("Slider", { feature: item.f, value: Number(st.val.toFixed(dec)) });
    };

    sl.addEventListener("pointerdown", (ev) => {
      ev.preventDefault();
      sl.classList.add("drag");
      move(ev);
      window.addEventListener("pointermove", move);
      window.addEventListener("pointerup", up);
    });

    paint(Number(st.val));
  });

  $("cats").querySelectorAll('[data-act="dd"]').forEach((dd) => {
    const cat = CATS.find((c) => c.id === dd.dataset.cat);
    const item = cat.items.find((i) => i.n === dd.dataset.name);
    const st = values[cat.id + "::" + item.n];
    const label = dd.querySelector(".t");

    dd.querySelector(".dd-btn").addEventListener("click", (e) => {
      e.stopPropagation();
      const open = dd.classList.contains("open");
      document.querySelectorAll(".dd.open").forEach((d) => d.classList.remove("open"));
      dd.classList.toggle("open", !open);
    });

    dd.querySelectorAll(".dd-opt").forEach((opt) => {
      opt.addEventListener("click", (e) => {
        e.stopPropagation();
        st.i = Number(opt.dataset.i);
        label.textContent = item.v[st.i];
        dd.querySelectorAll(".dd-opt").forEach((o) => o.classList.remove("sel"));
        opt.classList.add("sel");
        dd.classList.remove("open");
        sendLuaEvent("Dropdown", { feature: item.f, value: item.v[st.i] });
      });
    });
  });

  $("cats").querySelectorAll('[data-act="button"]').forEach((btn) => {
    btn.addEventListener("click", () => {
      const cat = CATS.find((c) => c.id === btn.dataset.cat);
      const item = cat.items.find((i) => i.n === btn.dataset.name);
      sendLuaEvent("Action", { feature: item.f });
    });
  });
}

/* ══════════════════════════════════════════════════════════════════════
   KEYBOARD — arrows drive the menu (works with or without mouse cursor)
   ══════════════════════════════════════════════════════════════════════ */
function visibleRows() {
  /* rebuilt on every keypress — never cached, never includes hidden panels */
  const panel = document.querySelector("#cats .cat.open");
  if (!panel) return [];
  return [...panel.querySelectorAll(".row")].filter((r) => r.getBoundingClientRect().width > 0);
}

function paintSelection() {
  const rows = visibleRows();
  rows.forEach((r, i) => r.classList.toggle("sel", i === state.sel));
  const row = rows[state.sel];
  if (!row) return;
  row.scrollIntoView({ block: "nearest" });
  const ctrl = row.querySelector(".tgl,.btn,.dd-btn");
  if (ctrl) { try { ctrl.focus({ preventScroll: true }); } catch (_) {} }
}

function selectedItem() {
  const row = visibleRows()[state.sel];
  const cat = curCat();
  if (!row || !cat) return null;
  const item = rowsOf(cat)[Number(row.dataset.row)];
  return item ? { cat, item, st: values[cat.id + "::" + item.n], row } : null;
}

function nudge(direction) {
  const sel = selectedItem();
  if (!sel) return;
  const { item, st } = sel;

  if (item.t === "slider") {
    const step = Number(item.step) || 1;
    const dec = decimals(step);
    const next = Math.min(Math.max(st.val + direction * step, item.min), item.max);
    st.val = Number(next.toFixed(dec));
    render();
    paintSelection();
    sendLuaEvent("Slider", { feature: item.f, value: st.val });
  } else if (item.t === "dropdown") {
    st.i = (st.i + direction + item.v.length) % item.v.length;
    render();
    paintSelection();
    sendLuaEvent("Dropdown", { feature: item.f, value: item.v[st.i] });
  }
}

function activate() {
  const sel = selectedItem();
  if (!sel) return;
  const { item, st } = sel;

  if (item.t === "toggle") {
    st.on = !st.on;
    render();
    paintSelection();
    sendLuaEvent("Toggle", { feature: item.f, state: st.on });
  } else if (item.t === "button") {
    sendLuaEvent("Action", { feature: item.f });
  } else if (item.t === "dropdown") {
    nudge(1);
  }
}

/* one handler, capture phase, on document — nothing at window level that
   CEF can swallow first */
function onKeyDown(e) {
  if (!state.visible) return;

  const nav = ["ArrowUp", "ArrowDown", "ArrowLeft", "ArrowRight", "Enter", " ", "Spacebar"];
  if (!nav.includes(e.key)) return;

  e.preventDefault();
  e.stopPropagation();

  if (e.key === "ArrowUp" || e.key === "ArrowDown") {
    const rows = visibleRows();
    const n = rows.length;
    if (!n) return;
    state.sel = e.key === "ArrowDown" ? (state.sel + 1) % n : (state.sel - 1 + n) % n;
    paintSelection();
    return;
  }

  if (e.key === "ArrowLeft")  { nudge(-1); return; }
  if (e.key === "ArrowRight") { nudge(1);  return; }

  activate();
}

document.addEventListener("keydown", onKeyDown, true);

/* Escape is not a nav key: close the menu, or a dropdown first */
document.addEventListener("keydown", (e) => {
  if (!state.visible || e.key !== "Escape") return;
  const openDd = document.querySelector(".dd.open");
  if (openDd) { openDd.classList.remove("open"); return; }
  setVisible(false);
}, true);

/* ══════════════════════════════════════════════════════════════════════
   VISIBILITY + FOCUS
   ══════════════════════════════════════════════════════════════════════ */
function setVisible(on) {
  state.visible = !!on;
  $("menu").style.display = on ? "" : "none";
  postFocus(on);
  if (on) { enableRuntimeCursor(); focusMenu(); }
}

/* ══════════════════════════════════════════════════════════════════════
   DRAG
   ══════════════════════════════════════════════════════════════════════ */
const menu = $("menu"), hd = $("hd");

function place(x, y) {
  const w = menu.offsetWidth, h = menu.offsetHeight;
  menu.style.left = Math.min(Math.max(0, x), Math.max(0, window.innerWidth - w)) + "px";
  menu.style.top = Math.min(Math.max(0, y), Math.max(0, window.innerHeight - h)) + "px";
}

function center() {
  place((window.innerWidth - menu.offsetWidth) / 2, (window.innerHeight - menu.offsetHeight) / 2);
}

let drag = null;

hd.addEventListener("pointerdown", (e) => {
  if (e.button !== 0) return;
  const r = menu.getBoundingClientRect();
  drag = { dx: e.clientX - r.left, dy: e.clientY - r.top };
  menu.classList.add("dragging");
  try { hd.setPointerCapture(e.pointerId); } catch (_) {}
  e.preventDefault();
});

hd.addEventListener("pointermove", (e) => {
  if (!drag) return;
  place(e.clientX - drag.dx, e.clientY - drag.dy);
});

const endDrag = (e) => {
  if (!drag) return;
  drag = null;
  menu.classList.remove("dragging");
  try { hd.releasePointerCapture(e.pointerId); } catch (_) {}
};
hd.addEventListener("pointerup", endDrag);
hd.addEventListener("pointercancel", endDrag);

window.addEventListener("resize", () => {
  const r = menu.getBoundingClientRect();
  place(r.left, r.top);
});

/* ══════════════════════════════════════════════════════════════════════
   ANTI-CHEAT SIMULATION
   ══════════════════════════════════════════════════════════════════════ */
setTimeout(() => {
  state.ac = { status: "ready", name: Math.random() < 0.5 ? "Fiveguard" : "Reaper" };
  const row = $("acRow");
  if (row) {
    row.classList.add("ready");
    row.innerHTML = `<span class="dot"></span><span>Detected AC: <b>${esc(state.ac.name)}</b></span>`;
  }
  sendLuaEvent("Detection", { feature: "AntiCheat", value: state.ac.name });
}, 2000);

/* ══════════════════════════════════════════════════════════════════════
   INBOUND — the host telling us the menu opened / closed
   ══════════════════════════════════════════════════════════════════════ */
function onHostMessage(raw) {
  let d = raw;
  if (typeof d === "string") { try { d = JSON.parse(d); } catch { return; } }
  if (d && typeof d.data === "string") { try { d = JSON.parse(d.data); } catch { return; } }
  if (!d || typeof d !== "object") return;

  if (d.action === "showUI" || d.type === "showUI") {
    setVisible(d.visible !== false);
  } else if (d.action === "showNotification") {
    toast(d.title || "INSTINCT");
  } else if (d.type === "Focus") {
    armCursor();
  }
}

window.addEventListener("message", (e) => onHostMessage(e.data));
window.addEventListener("duiMessage", (e) => onHostMessage(e.detail));
window.onDuiMessage = onHostMessage;
window.HandleDuiMessage = onHostMessage;
window.duiMessage = onHostMessage;

/* ══════════════════════════════════════════════════════════════════════
   BOOT
   ══════════════════════════════════════════════════════════════════════ */
render();
center();
focusMenu();              /* keyboard target exists before any key is pressed */
enableRuntimeCursor();    /* ask the DUI host to composite the OS cursor */
postFocus(true);          /* ask the host for surface focus right now */
requestAnimationFrame(() => paintSelection());
