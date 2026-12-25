local addonName, FRP = ...
local L = FRP.L

FRP.version = C_AddOns.GetAddOnMetadata(addonName, "Version") or "?"

local LOG_SIZE = 200

-- Resolves "C_ChatInfo.SendAddonMessage" in _G; nil when any part is missing.
function FRP.resolve(path)
    local value = _G
    for part in path:gmatch("[^.]+") do
        if type(value) ~= "table" then return nil end
        value = value[part]
    end
    return value
end

function FRP.print(message, ...)
    print("|cffd8b26aForever RP|r " .. message:format(...))
end

function FRP.isSecret(value)
    return issecretvalue ~= nil and issecretvalue(value) == true
end

-- A secret must never reach the SavedVariables: it is replaced by a marker.
function FRP.plain(value)
    if FRP.isSecret(value) then return "<secret>" end
    return value
end

-- "Name Surname" of a unit (Forever: no realm, optional surname after a space).
function FRP.fullName(unit)
    local name, surname = UnitNameUnmodified(unit)
    if FRP.isSecret(name) or FRP.isSecret(surname) or not name then return nil end
    if surname and surname ~= "" then return name .. " " .. surname end
    return name
end

function FRP.now() return date("%Y-%m-%d %H:%M:%S") end

-- Bounded list of records in ForeverRPDB, written by the game on /reload or logout.
function FRP.keep(listName, record, size)
    local list = ForeverRPDB[listName]
    list[#list + 1] = record
    if #list > size then table.remove(list, 1) end
end
function FRP.log(message, ...) FRP.keep("log", FRP.now() .. " " .. message:format(...), LOG_SIZE) end

-- A table of the character's SavedVariables, created when first needed.
function FRP.charTable(name)
    ForeverRPCharDB[name] = ForeverRPCharDB[name] or {}
    return ForeverRPCharDB[name]
end

local loggedErrors = {}
FRP.errors = {}
function FRP.logError(where, err)
    local key = where .. ": " .. tostring(err)
    if loggedErrors[key] then return end
    loggedErrors[key] = true
    FRP.errors[#FRP.errors + 1] = key
    FRP.log("%s", key)
end

---------------------------------------------------------------- Events

-- FRP.on(event, fn): fn(event, ...) in a protected call, in registration order.
local handlers, dispatcher = {}, CreateFrame("Frame")
dispatcher:SetScript("OnEvent", function(_, event, ...)
    for _, fn in ipairs(handlers[event]) do
        local ok, err = pcall(fn, event, ...)
        if not ok then FRP.logError(event, err) end
    end
end)
function FRP.on(event, fn)
    if not handlers[event] then
        handlers[event] = {}
        dispatcher:RegisterEvent(event)
    end
    table.insert(handlers[event], fn)
end

-- fn() in so many seconds, in a protected call: an error in a bare C_Timer.After would never reach the log.
function FRP.after(seconds, fn)
    C_Timer.After(seconds, function()
        local ok, err = pcall(fn)
        if not ok then FRP.logError("timer", err) end
    end)
end

-- A function to call as often as one wants: fn() once, so many seconds after the first call.
function FRP.gathered(seconds, fn)
    local asked = false
    return function()
        if asked then return end
        asked = true
        FRP.after(seconds, function() asked = false fn() end)
    end
end

-- fn() once the character lives again. PLAYER_ALIVE also comes when the spirit is released.
function FRP.onReturn(fn)
    for _, event in ipairs({ "PLAYER_ALIVE", "PLAYER_UNGHOST" }) do
        FRP.on(event, function() if not UnitIsDeadOrGhost("player") then fn() end end)
    end
end

---------------------------------------------------------------- Commands

FRP.commands = {}
FRP.commands.log = function()
    local log = ForeverRPDB.log
    for i = math.max(1, #log - 9), #log do FRP.print("%s", log[i]) end
end

SLASH_FOREVERRP1 = "/frp"
SLASH_FOREVERRP2 = "/foreverrp"
SlashCmdList.FOREVERRP = function(message)
    local command, rest = (message or ""):match("^%s*(%S*)%s*(.-)%s*$")
    command = command:lower()
    local fn = FRP.commands[command]
    if fn then return fn(rest) end
    if command == "" then return FRP.toggleSheet() end
    FRP.print("%s", L.HELP)
end

-- Up to 0.3.0 the tones, the feasts and the marks of the lines had French names: what the character has saved with them.
local FEASTS = { voiledhiver = "winterveil", solstice = "midsummer", sanssaint = "hallowsend", amour = "love", enfants = "children",
    artifices = "fireworks", jardin = "noblegarden", lunaire = "lunar", moissons = "harvest", sombrelune = "darkmoon" }
local MARKS = { cible = "target", moi = "me", lieu = "place", objet = "item" }
local function rename(db)
    if db.identity and db.identity.tone == "rustre" then db.identity.tone = "rough" end
    for old, new in pairs(FEASTS) do
        if db.feasts and db.feasts[old] then db.feasts[new], db.feasts[old] = db.feasts[old], nil end
    end
    for _, lines in pairs(db.lines or {}) do
        for i, line in ipairs(lines) do
            lines[i] = line:gsub("{(%a+)(:?%d?)}", function(mark, case) return MARKS[mark] and "{" .. MARKS[mark] .. case .. "}" end)
        end
    end
end

FRP.on("ADDON_LOADED", function(_, name)
    if name ~= addonName then return end
    ForeverRPDB = ForeverRPDB or {}
    ForeverRPCharDB = ForeverRPCharDB or {}
    ForeverRPCharDB.encounters = ForeverRPCharDB.encounters or {}
    ForeverRPDB.encounters = nil -- up to 0.5.2, those of the whole account: nothing told who had met whom
    rename(ForeverRPCharDB)
    for _, key in ipairs({ "log", "restrictions", "targets", "emotes", "received", "positions", "world", "stillness", "handed", "arrivals" }) do
        ForeverRPDB[key] = ForeverRPDB[key] or {}
    end
    FRP.log("loaded %s", FRP.version)
    FRP.onLoaded()
end)
