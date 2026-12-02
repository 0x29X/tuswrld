# INSTINCT DUI

Self-contained menu panel for `instinct.lua`. No remote host needed — the whole
UI (HTML + CSS + JS, zero external requests) is now inlined into the script as a
`data:` URI.

## Files

| file | what |
|---|---|
| `index.html` | the panel itself. open in a browser with `?demo` to test without the game |
| `build.mjs` | base64s `index.html` → `dui_uri.lua` |
| `apply.mjs` | splices `dui_uri.lua` into `instinct.lua` (writes `instinct.lua.bak` first) |
| `dui_uri.lua` | generated payload — never hand-edit |
| `shot/demo.png` | headless render of `index.html?demo` |

## Rebuild after editing index.html

```bash
node dui/build.mjs && node dui/apply.mjs
```

## What the panel speaks

Display only — all input stays on the Lua side (`MachoOnKeyDown`).

**Lua → DUI**

| action | fields |
|---|---|
| `showUI` | `visible, elements, index, path, categories?, categoryIndex?, username, expiration` |
| `updateElements` | `elements, index, path, categories?, categoryIndex?` |
| `keydown` | `index` |
| `showNotification` | `type, title, desc, duration` |
| `updateKeyboard` | `visible, title, value` |
| `scroll` | `direction` |
| `updateWeapon` / `updateVehicle` / `updateMap` / `updateObject` | `index` |
| `displayFreecam` | `visible, weaponIndex, vehicleIndex, mapIndex, objectIndex` |

`index` and `categoryIndex` arrive **0-based** (Lua sends `HoveredIndex - 1`).
`scrollable.value` stays **1-based** into `values`, exactly like the Lua.

**Inbound bridge** — the page listens on every channel a CEF/Macho DUI might
deliver on, so it survives executor differences:

```
window 'message' event        ·  document 'message' event
window 'duiMessage' event     ·  window 'dui-message' event  ·  window 'machoMessage'
window.onDuiMessage           ·  window.HandleDuiMessage
window.duiMessage             ·  window.__duiMessage
window.MachoGetDuiMessage()   ·  polled mailbox fallback
```

Payloads may be a JSON string, an object, or `{ data: "<json>" }`.

## Rendering rules

- `subMenu` → chevron, `button` → `run ↵`, `checkbox` → switch
- `scrollable[-checkbox]` → `‹ value ›` pill (+ switch)
- `slider[-checkbox]` → track, fill, numeric readout (+ switch)
- `divider` → labelled rule
- `locked` → struck-through label
- `categories` → numbered chips, `categoryIndex` highlighted
- `path` → breadcrumb

## If the executor refuses `data:` URIs

Set `DUI_REMOTE` in `instinct.lua` (right above `INSTINCT:Initialize`) to an
http(s) URL and serve this folder:

```bash
cd dui && python -m http.server 5173
# DUI_REMOTE = "http://localhost:5173/index.html"
```

Anything that serves `dui/index.html` works — Cloudflare Pages, a static host, a
VPS. The page makes no outbound requests, so it also runs from `file:///`.

## Deploy to https://tuswrld.xyz/dui/

`instinct.lua` is already wired to `https://tuswrld.xyz/dui/` and keeps the
inline payload as an automatic fallback, so the menu works even before you upload.

```bash
node dui/deploy.mjs          # stages dui/deploy/{index.html,_headers,.htaccess}
```

Then upload the **contents** of `dui/deploy/` so the host ends up with:

```
https://tuswrld.xyz/dui/index.html
```

Folder name must be exactly `dui` (lowercase) to match `DUI_REMOTE`.

Verify after upload:

```bash
curl -sI https://tuswrld.xyz/dui/ | head -1        # expect HTTP/2 200
curl -s https://tuswrld.xyz/dui/ | grep -c onDuiMessage   # expect > 0
```

The page issues **zero** external requests (no CDN fonts, no JS imports), so it
renders the same from Cloudflare, nginx, a VPS, or `file:///`.

Want it at the domain root instead? Set in `instinct.lua`:

```lua
local DUI_REMOTE = "https://tuswrld.xyz/"
```

…and upload `index.html` to the web root (it will replace the current landing page).

## Write path (what `apply2.mjs` fixes)

`apply.mjs` only swapped the URL. `apply2.mjs` repairs the write itself:

| before | after |
|---|---|
| `if not DUI then return end` — every notify raised before the DUI boots vanished | payloads queue (max 32) and flush in order on first successful write |
| `MachoSendDuiMessage(...)` unprotected — one dead handle threw out of the hotkey callback and killed the menu | wrapped in `pcall`; a stale handle drops `DUI`, keeps the payload, and the next `Initialize` delivers it |
| `MachoCreateDui(...)` unprotected, one host only | `pcall`'d, `https://tuswrld.xyz/dui/` first, inline `data:` payload as fallback |

Apply / rebuild:

```bash
node dui/build.mjs && node dui/apply2.mjs    # idempotent — safe to re-run
```

Prove the behaviour in a real Lua VM (Lua 5.3 via fengari):

```bash
npm i fengari && node dui/test-writepath.mjs
```

Expected:

```
queued_before_create=3 sent=0
after_failed_create dui=nil queued=3
after_ok_create queued=0 sent=3 first={action=notify,n=1}
live_send sent=4 last={action=fresh}
after_stale dui=nil queued=1
after_revive queued=0 sent=5
cap_held=32
```

## Panel v2 (current `index.html`)

Rewritten renderer, same wire protocol. What changed:

| before | now |
|---|---|
| every `updateElements` rebuilt `#list` via `innerHTML` — hover with the arrow keys re-rendered all rows, resetting scroll and killing transitions | rows are keyed by a structure signature; a hover move patches only classes/values. Measured **1.67 ms per update, same DOM node, scroll intact** |
| slider / scrollable / checkbox values re-rendered from scratch each frame | patched in place (`[data-v]`, `[data-f]`, `[data-n]`, `.sw`) |
| purple accent, 780px, rounded | crimson `#ff1a1a`/`#5a0000`, 820px, sharp corners, striped rows `#141417`/`#191920` |
| description strip static | tag adapts to the hovered type (`OPEN`/`ACTION`/`TOGGLE`/`CYCLE`/`ADJUST`) |
| toasts stacked without limit | capped at 4 with a draining progress bar |
| scroll-into-view on every update | only when the selection actually changes |
| freecam card, keyboard modal | kept, restyled, keyboard now gets a dimming scrim |

Rebuild + reinject after editing `index.html`:

```bash
node dui/dui/build.mjs      # index.html -> dui_uri.lua (base64)
node dui/dui/reinline.mjs   # swap the payload inside instinct.lua
```

`index.prev.html` is the previous renderer. `deploy/index.html` mirrors the current one.
