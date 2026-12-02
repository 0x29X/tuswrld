# instinct-accordion.html

Single-file accordion menu — draggable window, cyan accents, mock FiveM scene,
logo inlined from `Instinctlogo.png`. 118 KB, zero external requests.

## Events it emits

Every interaction calls `sendEvent(action, data)`, which:

1. pushes to `window.__events` (readable from the console),
2. logs `[INSTINCT] MachoSendDuiMessage -> {json}`,
3. forwards to `window.MachoSendDuiMessage(handle, json)` if the executor exposes it,
4. raises a small toast so the wire is visible while testing.

| control | action | payload |
|---|---|---|
| Freecam | `ToggleFreecam` | `{ state: true|false }` |
| Freecam Speed | `INSTINCTFreecamSpeed` | `{ value: 0.25–5 }` |
| Bypass Anti-Cheat | `BypassAnticheat` | `{ state: bool }` |
| Silent Aim | `SilentAim` | `{ state: bool }` |
| Aim Key | `AimKey` | `{ value: "Aim"|"Shoot"|"Both" }` |
| FOV | `FOV` | `{ value: 1–200 }` |
| Speed Multiplier | `SpeedMultiplier` | `{ value: 1–5 }` |
| Vehicle God Mode | `VehicleGodMode` | `{ state: bool }` |
| Inject Script | `InjectScript` | `{ resource: "monitor" }` |
| Teleport / Settings / Player / Server | own key | `{ state }` or `{ value }` |

Lua side, that maps to one line per action:

```lua
MachoRegisterDuiCallback(function(m)
    local d = json.decode(m)
    if d.action == "ToggleFreecam" then MAX_FREECAM = d.state end
    if d.action == "INSTINCTFreecamSpeed" then FreecamSpeed = d.value end
end)
```

## Structure

- Window `400px`, `#0f0f0f`, `position:absolute`, `z-index:9999`, no radius.
- Header `84px` pure black, logo `74px` centred — it is the drag handle (`grab`/`grabbing`),
  drag is clamped to the viewport, window re-centres on load.
- 8 categories × `38px`, icons + chevron, `#1a1a1a`; open category gets `#2a2a2a`
  and a 2px `#00e5ff` left border. Only one open at a time; clicking the open one closes it.
- Rows: `#141414` panel, 1px hierarchy guide at `left:19px`, label 12px `#b9b9b9`.
- Toggles: 13px circles, on = `#00e5ff` + 7px glow.
- Sliders: 3px track, cyan fill, white knob, value readout turns cyan once moved.
- Footer: `Nuvia | AC: Reaper` / `2/8`.

Rebuild after editing `instinct-accordion.src.html`:

```bash
# logo is already inlined in the built file; edit the .src.html and re-inject if it changes
node -e "const fs=require('fs');const l='data:image/png;base64,'+fs.readFileSync('../../Instinctlogo.png').toString('base64');fs.writeFileSync('instinct-accordion.html',fs.readFileSync('instinct-accordion.src.html','utf8').replace(/src=\"data:image\/png;base64,[^\"]*\"/,'src=\"'+l+'\"'))"
```

---

# instinct-tabs.html

Horizontal-tab variant, built for `MachoCreateDui` — the page paints **nothing**
behind the window, so the game shows through.

```css
html, body { margin:0; padding:0; width:100vw; height:100vh; overflow:hidden; background:transparent; }
```

Verified computed: `html` and `body` are `rgba(0,0,0,0)`, `overflow:hidden`; the only
opaque surface is `.menu` itself (`#0f0f0f`, 450px, `z-index:9999`, absolute, 0 radius).

## Events

```js
sendLuaEvent("UpdateState",   { feature: "RageBot", value: true })
sendLuaEvent("ExecuteAction", { action:  "KillAll" })
sendLuaEvent("ToggleFreecam", { state:   true })
sendLuaEvent("INSTINCTFreecamSpeed", { value: 2.75 })
```

`event` and `action` are separate keys on purpose — `sendLuaEvent('ExecuteAction', {action:'KillAll'})`
would otherwise overwrite itself. Every call logs
`[INSTINCT] sendLuaEvent <name> -> {json}` and pushes to `window.__events`.

Lua side:

```lua
MachoRegisterDuiCallback(function(m)
    local d = json.decode(m)
    if d.event == "UpdateState" then
        INSTINCT.SetFeature(d.feature, d.value)
    elseif d.event == "ExecuteAction" then
        INSTINCT[d.action]()
    elseif d.event == "ToggleFreecam" then
        INSTINCT:ToggleFreecam(d.state)
    elseif d.event == "INSTINCTFreecamSpeed" then
        INSTINCTFreecamSpeed = d.value
    end
end)
```

## Contents

| tab | rows |
|---|---|
| Player | Godmode · Invisibility · Health · Anti-VDM |
| Server | Ping · Anti-Kick · Session · Reconnect |
| Combat | Rage Bot · Silent Aim · Trigger Bot · Aim Key · FOV · Hitbox |
| Visuals | Freecam · Freecam Speed · Bypass Fiveguard · ESP Boxes · Skeleton |
| Vehicle | Speed Multiplier · God Mode · Repair Vehicle |
| Teleport | Waypoints · Teleport To Waypoint · Waypoint Markers |
| Exploit | Kill All · Explode Car · Drag All · Play Emote · Network Spoof · Fast Respawn |
| Settings | UI Scale · Menu Key · Show Keybinds |

34 features. Freecam and Freecam Speed raise their lua-named events *in addition to*
`UpdateState`, so both styles of handler work.

`instinct-tabs-preview.png` was captured with a temporary backdrop painted only inside
the headless session — the shipped file has none.

---

# index.html — deployment entry point

Drop-in DUI for hosting. 27 KB, no logo asset, no external requests, paints nothing
behind itself (`html`/`body` both compute to `rgba(0,0,0,0)`).

| spec | value |
|---|---|
| window | `400px` · `#121212` · 0 radius · border `#262626` · `z-index:9999` · absolute |
| header | `#0a0a0a`, 46px, text `INSTINCT` (uppercase, 800 weight, .34em tracking), `cursor:grab` |
| footer | `#0a0a0a`, `Instinct | AC: Reaper` left, `2/8` right |
| accordion | 8 × 38px rows, white SVG icon + label + chevron; open row = `#1a1a1a` + **4px `#00f0ff`** left rail + chevron rotated 90° |
| toggles | 13px circles, on = `#00f0ff` + 7px glow |
| sliders | 3px track, cyan fill, 9px white thumb, tabular readout |
| dropdowns | `#0b0b0b`, white text, cyan caret |

### Payloads

```json
{"type":"Toggle","feature":"Aimbot","state":true}
{"type":"Slider","feature":"FOV","value":120}
{"type":"Dropdown","feature":"AimKey","value":"Aim"}
{"type":"Action","feature":"KillAll"}
{"type":"Action","feature":"DragPlayer"}
{"type":"Action","feature":"ExplodeVehicle"}
{"type":"Detection","feature":"AntiCheat","value":"Fiveguard"}
```

### Bridge order

1. `window.chrome.webview.postMessage(json)` — WebView2 / CEF
2. `fetch("https://<GetParentResourceName()>/instinct", { POST })` — FiveM NUI
3. `window.MachoSendDuiMessage(window.DUI_HANDLE, json)` — Macho executor
4. otherwise console only

Each call logs `[INSTINCT] <Type> -> {json} (via webview|nui|macho|console)` and is
also appended to `window.__events`. Inside FiveM the NUI endpoint should be handled as:

```lua
RegisterNUICallback('instinct', function(data, cb)
    if data.type == 'Toggle' then INSTINCT:SetFeature(data.feature, data.state)
    elseif data.type == 'Slider' then INSTINCT:SetFeature(data.feature, data.value)
    elseif data.type == 'Action' then INSTINCT[data.feature]() end
    cb('ok')
end)
```

### Anti-cheat simulation

Server tab renders `Detected AC: [Checking...]` with an amber pulse; 2 seconds after
boot it resolves to `Detected AC: Fiveguard` or `Detected AC: Reaper` (random), the dot
turns cyan, and a `Detection` event is emitted. State lives in `state.ac`, so it survives
accordion re-renders.

`instinct-index-preview.png` was captured with a backdrop painted only in the headless
session — the file itself has none.
