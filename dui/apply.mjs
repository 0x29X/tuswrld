// apply.mjs — splice the inline DUI payload into instinct.lua
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";

const here = path.dirname(fileURLToPath(import.meta.url));
const root = path.resolve(here, "..");
const target = path.join(root, "instinct.lua");
const payload = fs.readFileSync(path.join(here, "dui_uri.lua"), "utf8").trimEnd();

let src = fs.readFileSync(target, "utf8");

const marker = "function INSTINCT:Initialize()";
if (!src.includes(marker)) throw new Error("Initialize not found");
const nl = src.includes("\r\n") ? "\r\n" : "\n";
const nlEnd = nl + "end" + nl;

const start = src.indexOf(marker);
const oldBlockStart = src.lastIndexOf("-- DUI = MachoCreateDui", start) >= 0
  ? src.lastIndexOf("-- DUI = MachoCreateDui", start)
  : start;
const endIdx = src.indexOf(nlEnd, src.indexOf('Failed to Create DUI"', start));
if (endIdx < 0) throw new Error("Initialize end not found");
const oldBlockEnd = endIdx + nlEnd.length;

const newBlock = `-- ═══════════════════════════════════════════════════════════════════════════
-- INSTINCT DUI — self-contained panel (generated from dui/index.html)
-- Macho gets a data: URI so the menu no longer depends on a remote host.
-- Rebuild with: node dui/build.mjs && node dui/apply.mjs
-- ═══════════════════════════════════════════════════════════════════════════
${payload}

-- Optional http(s) override (e.g. "http://localhost:5173/index.html").
-- Empty string = use the inline payload above.
local DUI_REMOTE = ""

function INSTINCT:Initialize()
    local url = (DUI_REMOTE ~= "" and DUI_REMOTE) or DUI_URI
    DUI = MachoCreateDui(url)
    if DUI then
        self:Debug("yellow", "Creating & Initializing DUI...")
        MachoShowDui(DUI)
        self:Debug("green", "DUI Created & Initialized Successfully!")
    else
        self:Debug("red", "Failed to Create DUI")
    end
end
`;

const out = src.slice(0, oldBlockStart) + newBlock.replace(/\n/g, nl) + src.slice(oldBlockEnd);

fs.copyFileSync(target, path.join(root, "instinct.lua.bak"));
fs.writeFileSync(target, out);
console.log("patched instinct.lua  ", src.length, "->", out.length, "bytes");
console.log("backup: instinct.lua.bak");
