# INSTINCT DUI (from puta.lua)

This folder now holds the real menu panel that `puta.lua` renders: the extracted
`index.html` / `style.css` / JS of the Macho DUI, rebuilt as **one self-contained
file**. No remote host, no external requests, no fonts, no CDN.

The previous custom panel is archived in `legacy/`.

| file | what |
|---|---|
| `index.html` | **generated**, single-file panel. open with `?demo` in a browser |
| `src/style.css` | DUI styles (extracted, `var(--main-color)` driven) |
| `src/menu.js` | DUI behaviour (`window.buildMenu`, tooltips, notifications, …) |
| `src/markup.html` | the `#menu-root` DOM the JS expects |
| `src/demo.js` | sample menu data + mouse/keyboard wiring, only runs with `?demo` |
| `src/shell.html` | page shell: transparent in game, demo chrome with `?demo` |
| `assets/banner.jpg`, `assets/icon.png` | inlined into `index.html` as data URIs |
| `assemble.mjs` | `src/*` + `assets/*` → `index.html` |
| `build.mjs` | `index.html` → `dui_uri.lua` (base64 `data:` URI for Macho) |
| `deploy.mjs` | `index.html` → `deploy/` (upload that folder to the host) |
| `dui_uri.lua` | generated Lua payload |
| `legacy/` | the old hand-written panel + its protocol notes |

## Rebuild

```bash
node dui/assemble.mjs   # sources  -> dui/index.html
node dui/build.mjs      # index.html -> dui/dui_uri.lua
node dui/deploy.mjs     # index.html -> dui/deploy/
```

## Loading screen

`index.html` opens on a loading screen (logo + INSTINCT wordmark + animated bar
with `Injecting menu…`) and fades out as soon as the Lua side sends the menu —
`window.buildMenu()` — never sooner than 700 ms, with a 12 s safety net.

The loading caption also accepts a hotkey hint — `instinct.lua` sends
`{ action = "loadingText", text = "Press H to open / hide" }` right after the DUI
is created (change `MenuKey` to change it).

From Lua you can drive it:

```lua
MachoExecuteDuiScript(dui, 'window.setLoadingText("Loading vehicles…")')
MachoExecuteDuiScript(dui, 'window.hideLoading()')
```

Appearance lives in `src/shell.html` (`#loading-screen`). Captures:
`shot/loading.png` and `shot/demo.png`.

## Preview

```bash
cd dui && python -m http.server 5173
# http://localhost:5173/index.html?demo
```

Behaviour by environment:

| where | what you see |
|---|---|
| normal browser (hosted site) | loading screen → sample menu after 1 s, so the page is never blank |
| inside FiveM/Macho (`CitizenFX` user-agent) | loading screen → **only the real DUI**, never the demo |
| `?demo` | sample menu immediately |
| `?nodemo` | no sample menu at all (use for a DUI url) |

The moment the Lua side sends real data (`window.buildMenu`), any demo is
replaced and its chrome + input handlers switch off.

`?demo` fills the panel with sample tabs, enables click / mouse-wheel / arrow
keys and the Notify · Progress · Input · Watermark · Theme buttons. Without
`?demo` the page is transparent and empty until Lua sends data — that is what
Macho loads.

## Size

`body { zoom: 1.12 }` in `src/shell.html`. Raise it for a bigger in-game overlay
(everything is `vh`-based, so it scales cleanly).

## instinct.lua bridge (`src/adapter.js`)

`instinct.lua` does not call the panel directly — it sends
`{ action = "showUI" | "updateElements" | "keydown" | "showNotification" |
"updateKeyboard" }` through `MachoSendDuiMessage`. `src/adapter.js` receives those
(on every channel plus the `MachoGetDuiMessage()` mailbox) and translates them:

| instinct.lua | panel |
|---|---|
| `showUI` / `updateElements` (`elements`, `categories`, `categoryIndex`, `index`, `username`, `path`) | `buildMenu` / `updateMenuData` + `updateTab` + `updateSelection` |
| `keydown.index` | `updateSelection` + tooltip |
| `showNotification` (`type,title,desc,duration`) | toast |
| `updateKeyboard` | `showInput` / `hideInput` |
| `showUI.visible = false` | `hideMenu` |
| `loadingText.text` | loading caption / hotkey hint |
| `scroll`, `updateWeapon/Vehicle/Map/Object`, `displayFreecam` | ignored (old freecam widget) |

Element types map to panel rows: `divider`, `subMenu`, `button`, `checkbox`,
`slider`, `slider-checkbox`, `scrollable`, `scrollable-checkbox`; `desc` becomes
the side tooltip, `ph ph-*` icons map to the panel's icon set.

So `DUI_REMOTE = "https://tuswrld.xyz/dui/"` works unchanged.

## What the page speaks (puta.lua style)

```lua
MachoExecuteDuiScript(dui, 'window.buildMenu(' .. json.encode(menu) .. ')')
MachoExecuteDuiScript(dui, 'window.updateTab(' .. (tab - 1) .. ')')
MachoExecuteDuiScript(dui, 'window.updateSelection(' .. (index - 1) .. ')')
```

Also available: `updateMenuData`, `updateTooltip`, `updateHelpMessage`,
`updateRange`, `updateSlider`, `updateCheckbox`, `updateFooterInfo`,
`showMenu` / `hideMenu`, `showNotification`, `showProgressBar` /
`updateProgressBar` / `hideProgressBar`, `showInput` / `hideInput` /
`updateInput`, `updateMenuColors`, `updateMenuBanner`, `setWatermark` /
`showWatermark` / `hideWatermark`, `createLiveList` / `updateLiveList` /
`showLiveList` / `hideLiveList` / `removeLiveList`, plus the `hoveringText`,
`crosshair` and `ctxAimbot` helpers.

Option shape: `{ name, navIcon, icon, separator, range{min,max,value,step},
slider{value,options[{label,value}]}, checkbox{checked,locked}, button{label} }`.

Tabs arrive 0-based for `updateTab` / `updateSelection`, exactly like `puta.lua`.

## Port fixes kept in `src/menu.js`

* `watermarkTicker` was read but never declared (ReferenceError on watermark).
* `watermarkDynamicValue()` and `tickWatermark` were called but never defined.
