// test-writepath.mjs — exercises the patched DUI write path in a real Lua VM
// run: npm i fengari && node dui/test-writepath.mjs
import fs from "node:fs";
import { lua, lauxlib, lualib, to_luastring, to_jsstring } from "fengari";

const src = fs.readFileSync(new URL("../instinct.lua", import.meta.url), "utf8").replace(/\r/g, "");

const a = src.indexOf("-- Payloads raised before");
const flushEnd = src.indexOf("\nend", src.indexOf("for i = 1, #pending do")) + 4;
const initStart = src.indexOf("function INSTINCT:Initialize()");
const initEnd = src.indexOf("\nend", src.indexOf("Failed to Create DUI", initStart)) + 4;
if (a < 0 || initStart < 0) throw new Error("patched blocks not found — run dui/apply2.mjs first");

const body = src.slice(a, flushEnd) + "\n\n" + src.slice(initStart, initEnd);

const prelude = `
json = {}
INSTINCT = { Debug = function() end }
local sent, sentCount, failSend, createMode = {}, 0, false, "ok"

function json.encode(t)
  local out = {}
  for k, v in pairs(t) do out[#out+1] = tostring(k) .. "=" .. tostring(v) end
  table.sort(out)
  return "{" .. table.concat(out, ",") .. "}"
end
function MachoSendDuiMessage(handle, payload)
  if failSend then error("stale handle") end
  sentCount = sentCount + 1
  sent[sentCount] = payload
end
function MachoShowDui() shown = true end
function MachoCreateDui(url)
  if createMode == "error" then error("boom") end
  if createMode == "nil" then return nil end
  return "HANDLE"
end
`;

const tests = `
local log = {}
local function qlen() return #DuiOutbox end

-- three writes before the DUI exists
INSTINCT:SendMessage({ action = "notify", n = 1 })
INSTINCT:SendMessage({ action = "notify", n = 2 })
INSTINCT:SendMessage({ action = "notify", n = 3 })
log[#log+1] = "queued_before_create=" .. qlen() .. " sent=" .. sentCount

-- creation fails: nothing flushed, queue survives
createMode = "nil"
INSTINCT:Initialize()
log[#log+1] = "after_failed_create dui=" .. tostring(DUI) .. " queued=" .. qlen()

-- creation succeeds: flush in order, then live writes go straight out
createMode = "ok"
INSTINCT:Initialize()
log[#log+1] = "after_ok_create queued=" .. qlen() .. " sent=" .. sentCount .. " first=" .. tostring(sent[1])
INSTINCT:SendMessage({ action = "fresh" })
log[#log+1] = "live_send sent=" .. sentCount .. " last=" .. tostring(sent[sentCount])

-- handle dies mid-write: DUI dropped, payload kept
failSend = true
INSTINCT:SendMessage({ action = "will_fail" })
log[#log+1] = "after_stale dui=" .. tostring(DUI) .. " queued=" .. qlen()

-- handle revived: the kept payload is delivered
failSend = false
INSTINCT:Initialize()
log[#log+1] = "after_revive queued=" .. qlen() .. " sent=" .. sentCount

-- backpressure: queue is capped
DUI = nil
for i = 1, 40 do INSTINCT:SendMessage({ action = "spam", n = i }) end
log[#log+1] = "cap_held=" .. qlen()

return table.concat(log, string.char(10))
`;

const L = lauxlib.luaL_newstate();
lualib.luaL_openlibs(L);
if (lauxlib.luaL_loadstring(L, to_luastring(prelude + body + tests)) !== 0) {
  console.error("LOAD:", to_jsstring(lua.lua_tostring(L, -1)));
  process.exit(1);
}
if (lua.lua_pcall(L, 0, 1, 0) !== 0) {
  console.error("RUN:", to_jsstring(lua.lua_tostring(L, -1)));
  process.exit(1);
}
console.log(to_jsstring(lua.lua_tostring(L, -1)));
