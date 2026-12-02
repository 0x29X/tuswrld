// apply2.mjs — write the DUI into instinct.lua (idempotent, CRLF-safe)
// run: node dui/apply2.mjs
//
// Differs from apply.mjs: it also repairs the *write path*
//   - MachoSendDuiMessage is wrapped in pcall (a dead handle can no longer
//     throw out of a hotkey callback and kill the menu)
//   - payloads raised before the DUI exists are queued (max 32) and flushed
//     on the first successful write, instead of being dropped
//   - MachoCreateDui / MachoShowDui are pcall'd, with a data: URI fallback
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";

const here = path.dirname(fileURLToPath(import.meta.url));
const root = path.resolve(here, "..");
const target = path.join(root, "instinct.lua");

const payload = fs.readFileSync(path.join(here, "dui_uri.lua"), "utf8").trimEnd();
let src = fs.readFileSync(target, "utf8");
const crlf = src.includes("\r\n");
const N = crlf ? "\r\n" : "\n";
const toCrlf = (s) => (crlf ? s.replace(/\r?\n/g, "\r\n") : s);

if (src.includes("DUI_REMOTE")) {
  console.log("already patched — nothing to do");
  process.exit(0);
}

/* ── 1. write path: SendMessage + outbox ─────────────────────────────── */
const oldSend = [
  "function INSTINCT:SendMessage(data)",
  "    if not DUI or not data or type(data) ~= \"table\" then",
  "        return",
  "    end",
  "",
  "    MachoSendDuiMessage(DUI, json.encode(data))",
  "end"
].join(N);

const newSend = toCrlf([
  "-- Payloads raised before the DUI finishes booting are held here, not dropped.",
  "local DuiOutbox = {}",
  "local DuiOutboxLimit = 32",
  "",
  "---@param data table",
  "function INSTINCT:SendMessage(data)",
  "    if not data or type(data) ~= \"table\" then",
  "        return",
  "    end",
  "",
  "    if not DUI then",
  "        if #DuiOutbox >= DuiOutboxLimit then",
  "            table.remove(DuiOutbox, 1)",
  "        end",
  "        DuiOutbox[#DuiOutbox + 1] = data",
  "        return",
  "    end",
  "",
  "    if #DuiOutbox > 0 then",
  "        self:FlushOutbox()",
  "    end",
  "",
  "    local ok = pcall(MachoSendDuiMessage, DUI, json.encode(data))",
  "    if not ok then",
  "        -- handle went stale: drop it and keep this payload for the next boot",
  "        DUI = nil",
  "        if #DuiOutbox >= DuiOutboxLimit then",
  "            table.remove(DuiOutbox, 1)",
  "        end",
  "        DuiOutbox[#DuiOutbox + 1] = data",
  "    end",
  "end",
  "",
  "function INSTINCT:FlushOutbox()",
  "    if not DUI or #DuiOutbox == 0 then",
  "        return",
  "    end",
  "",
  "    local pending = DuiOutbox",
  "    DuiOutbox = {}",
  "",
  "    for i = 1, #pending do",
  "        if not DUI then",
  "            -- creation failed mid-flush: keep the rest for the next attempt",
  "            for j = i, #pending do",
  "                DuiOutbox[#DuiOutbox + 1] = pending[j]",
  "            end",
  "            return",
  "        end",
  "        if not pcall(MachoSendDuiMessage, DUI, json.encode(pending[i])) then",
  "            DUI = nil",
  "        end",
  "    end",
  "end"
].join("\n"));

if (!src.includes(oldSend)) throw new Error("SendMessage block not found verbatim");
src = src.replace(oldSend, newSend);

/* ── 2. Initialize: pcall'd create, remote first, inline fallback ────── */
const initStart = src.indexOf("function INSTINCT:Initialize()");
if (initStart < 0) throw new Error("Initialize not found");

const blockStart = initStart;
const endMarker = 'self:Debug("red", "Failed to Create DUI")';
const endAt = src.indexOf(endMarker, blockStart);
if (endAt < 0) throw new Error("Initialize tail not found");
const blockEnd = src.indexOf(N + "end" + N, endAt) + (N + "end").length;

const newInit = toCrlf(`-- ═══════════════════════════════════════════════════════════════════════════
-- INSTINCT DUI — host: https://tuswrld.xyz/dui/  (see dui/README.md)
-- The inline payload below is the fallback, so the menu works even if the
-- host is down, renamed, or blocked by the executor.
-- Rebuild after editing dui/index.html:  node dui/build.mjs && node dui/apply2.mjs
-- ═══════════════════════════════════════════════════════════════════════════
${payload}

-- Primary host. "" = use only the inline payload.
local DUI_REMOTE = "https://tuswrld.xyz/dui/"

function INSTINCT:Initialize()
    DUI = nil

    local url = (DUI_REMOTE ~= "" and DUI_REMOTE) or DUI_URI
    local ok, handle = pcall(MachoCreateDui, url)
    if ok and handle then
        DUI = handle
    elseif DUI_REMOTE ~= "" then
        local ok2, fallback = pcall(MachoCreateDui, DUI_URI)
        if ok2 and fallback then
            DUI = fallback
        end
    end

    if DUI then
        pcall(MachoShowDui, DUI)
        self:Debug("green", "DUI Created & Initialized Successfully!")
        self:FlushOutbox()
    else
        self:Debug("red", "Failed to Create DUI")
    end
end
`);

src = src.slice(0, blockStart).replace(/\s+$/, "\n") + newInit + src.slice(blockEnd);

fs.writeFileSync(target, src);
console.log(`patched instinct.lua -> ${src.length} chars`);
console.log("  · SendMessage: pcall + 32-slot outbox");
console.log("  · Initialize: pcall create, remote -> inline fallback, flush");
