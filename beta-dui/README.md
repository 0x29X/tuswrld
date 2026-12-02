# INSTINCT DUI

The crimson Instinct panel, served as **one self-contained HTML file** and wired
to `instinct.lua` (`showUI` / `updateElements` / `keydown` / …). No remote assets,
the logo is inlined.

## Files

| file | what |
|---|---|
| `index.html` | **generated** single-file DUI (host this / point `DUI_REMOTE` at it) |
| `src/style.css` | panel styles, whole palette in `:root` |
| `src/shell.html` | page shell: loading screen, panel markup, toasts |
| `src/panel.js` | rendering, instinct.lua protocol, loading, anticheat readout |
| `assets/icon.png` | logo, inlined into `index.html` |
| `assemble.mjs` | `src/*` + `assets/*` → `index.html` |
| `build.mjs` | `index.html` → `dui_uri.lua` (base64 `data:` URI) |
| `deploy.mjs` | `index.html` → `deploy/` (upload that folder) |
| `deploy/` | ready-to-upload copy |
| `dui_uri.lua` | generated Lua payload |
| `shot/` | headless captures (`demo.png`, `panel.png`, `loading.png`) |
| `legacy/` | earlier panels (old custom panel, extracted puta.lua menu) |

## Rebuild

```bash
node dui/assemble.mjs   # src -> dui/index.html
node dui/build.mjs      # index.html -> dui/dui_uri.lua
node dui/deploy.mjs     # index.html -> dui/deploy/
```

## Behaviour

| where | what you see |
|---|---|
| inside FiveM (`CitizenFX` user-agent) | loading screen for ~1.2 s, then a transparent page until Lua sends `showUI` |
| normal browser | loading → sample menu after 1 s (page is never blank) |
| `?demo` | sample menu immediately |
| `?nodemo` | no sample menu |

Layout: 420×680 panel, 34 px section bar, 44 px rows, 30 px anticheat strip,
36 px footer, crimson `--accent: #b3121a` active row with a left edge highlight.
Rows scroll; logo and footer stay pinned. Arrow keys move the selection, click
selects (browser only — in game Lua owns the selection), `120–160 ms` transitions.

## protocol (instinct.lua → DUI)

`MachoSendDuiMessage(DUI, json)` is received on every channel plus the
`MachoGetDuiMessage()` mailbox:

| action | fields | effect |
|---|---|---|
| `showUI` | `visible, elements, index, path, categories, categoryIndex, username` | show/hide the panel, build rows |
| `updateElements` | `elements, index, path, categories, categoryIndex` | repaint rows/values |
| `keydown` | `index` | move the highlight |
| `showNotification` | `type, title, desc, duration` | toast |
| `updateKeyboard` | `visible, title, value` | input strip |
| `loadingText` | `text` | loading caption / hotkey hint |

Element types map to rows: `divider`, `subMenu`, `button`, `checkbox`,
`slider`, `slider-checkbox`, `scrollable`, `scrollable-checkbox`; `desc` is
available for wiring, `ph ph-*` icons map to the built-in line icons.

## Anticheat readout

Muted strip above the footer: provider, status dot (green/clean, yellow/scanning,
red/flagged), heartbeat and detections. Data comes from `getAnticheatStatus()`
in `src/panel.js`; it also accepts
`window.postMessage({ type: 'anticheat', payload: { provider, status, heartbeat, detections } })`.

## Cursor

`instinct.lua` shows the cursor with `SetNuiFocus(true, true)` +
`SetNuiFocusKeepInput(true)` while `IsVisible`, so keys keep flowing to the menu.
