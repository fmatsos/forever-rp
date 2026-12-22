-- The line generator: the pieces one by one, then thousands of lines in random situations.
local FRP = FRP_NS
fire("ADDON_LOADED", "ForeverRP")
fire("PLAYER_LOGIN")
local FORBIDDEN = { "niveau", "exalté", "révéré", "quête", "donjon", "réputation :", "points", "pnj", "joueur" }

-- Every piece: known flags, a manner that belongs to the character, no markup left in the four gender pairs.
local flags = {}
for flag in FRP.SITUATION_FLAGS:gmatch("%S+") do flags[flag] = true end
local vars = { cible = "Aldric", salutation = "Bonsoir", moi = "Borin" }
local seen = {}
for tone, source in pairs(FRP.PIECES.fr) do
    for kind, pieces in pairs(source) do
        for _, piece in ipairs(pieces) do
            local text, where = piece[1], tone .. " " .. kind .. ": " .. piece[1]
            assert(not seen[tone .. text], "twice: " .. where)
            seen[tone .. text] = true
            for _, list in ipairs({ piece.needs, piece.no }) do
                for _, flag in ipairs(list) do assert(flags[flag], "unknown flag " .. flag .. " in " .. where) end
            end
            for _, need in ipairs(piece.needs) do for _, no in ipairs(piece.no) do assert(need ~= no, "never fits: " .. where) end end
            -- No comma in an act: "..., half serious" and "et lâche : ..." would read as one description.
            if kind == "acts" then assert(not text:find(",") and text:find("{cible}", 1, true) and (text:find("^%l") or text:find("^\195")), where) end
            if kind == "manners" then
                local first = text:match("^[^%s']+")
                assert(({ en = 1, sans = 1, d = 1, avec = 1, comme = 1, du = 1, et = piece.voiced })[first] and (first == "et") == (piece.voiced == true), "whose? " .. where)
            end
            if kind == "speech" then assert(text:find("[%.!%?]$"), where) end
            for _, pair in ipairs({ { 2, 2 }, { 2, 3 }, { 3, 2 }, { 3, 3 } }) do
                playerSex = pair[2]
                assert(not FRP.renderGesture(text, pair[1], vars):find("[{}%[%]|]"), where)
            end
        end
    end
end
playerSex = 2

-- Random situations: well formed, short enough for the chat, no game terms, no mute act followed by a speech.
FRP.lastSnapshot = { skills = { [164] = 60, [186] = 86 } }
local function any(list) return list[math.random(#list)] end
math.randomseed(1)
local count = 0
for _ = 1, 2500 do
    FRP.identity().tone = any(FRP.TONES)
    zoneName, gameHour = any({ "Loch Modan", "Dun Morogh", "Forgefer", "Tanaris", "Bois de la Pénombre" }), math.random(0, 23)
    resting, mounted, playerSex = math.random() < 0.3, math.random() < 0.2, any({ 2, 3 })
    local npc = math.random() < 0.4
    local target = { name = any({ "Aldric", "Brenna", "Élise" }), sex = any({ 2, 3 }), guid = "x" .. math.random(3), npc = npc }
    if npc then target.role, target.welcome = any({ "aubergiste", "garde", "forgeron", "marchand", "maitre", "none" }), math.random() < 0.5
    else
        target.race, target.class, target.level = any({ "Dwarf", "Gnome", "Human", "NightElf" }), any({ "ROGUE", "MAGE", "PALADIN", "DRUID" }), math.random(1, 60)
    end
    local gesture = npc and "npc" or any({ "greet", "present" })
    local line, pieces = FRP.chooseLine(gesture, target)
    FRP.markPieces(pieces)
    count = count + 1
    assert(not line:find("[{}%[%]|]") and not line:find("  ") and not line:find(" ,") and not line:find("de [AEIOU]"), line)
    assert((line:find("^%l") or line:find("^\195")) and line:find("[%.»]$") and #line <= 200, line)
    for _, word in ipairs(FORBIDDEN) do assert(not line:lower():find(word, 1, true), line) end
    assert(not (line:find("lève") and line:find("levant")), "echo: " .. line)
    if pieces[1].weak then assert(line:find("«"), "no greeting: " .. line) end
    if pieces[1].mute then assert(not line:find("«"), line) end
    if gesture == "present" then assert(line:find("Borin", 1, true), "an introduction gives the name: " .. line) end
    if gesture ~= "present" then assert(not line:find("Borin", 1, true), line) end
end
playerSex, resting, mounted, zoneName, gameHour = 2, false, false, "Loch Modan", 14

-- What is read about the target shows: speeches only fit whom they are about.
local function facts(gesture, target)
    local f = FRP.situation(gesture, target)
    return f
end
local f = facts("greet", { name = "Pim", sex = 2, race = "Gnome", class = "MAGE", level = 5, guid = "new" })
assert(f.gnome and f.mage and f.petit and f.jeune and f.inconnu and f.dehors and f.jour and f.forge and not f.connu and not f.auberge)
-- Just met: no longer a stranger, not an old acquaintance yet ("Tiens, encore toi" right after an introduction).
FRP.meet("Player-1-0009", "Pim")
f = facts("greet", { name = "Pim", sex = 2, guid = "Player-1-0009" })
assert(not f.inconnu and not f.connu)
ForeverRPDB.encounters["Player-1-0009"].first = time() - 7200
assert(facts("greet", { name = "Pim", sex = 2, guid = "Player-1-0009" }).connu)
-- An inn outside the cities, or named so inside one.
resting = true
assert(facts("greet", { name = "Pim", sex = 2, guid = "new" }).auberge)
zoneName = "Forgefer"
f = facts("greet", { name = "Pim", sex = 2, guid = "new" })
assert(f.ville and not f.auberge)
resting, zoneName = false, "Loch Modan"

-- NPC: role from the line under the name, else from the name; a city's name is not a trade.
assert(FRP.roleOf("Aubergiste") == "aubergiste" and FRP.roleOf("Maître des griffons") == "ecurie" and FRP.roleOf("Fournitures de pêche") == "pecheur")
assert(FRP.roleOf("Niveau 30", "Garde de Forgefer") == "garde" and FRP.roleOf("Fournitures de forge") == "forgeron" and FRP.roleOf("Marchande de pain") == "marchand")
assert(FRP.roleOf("Écuries") == "ecurie" and FRP.roleOf("Citoyen de Forgefer") == nil and FRP.roleOf(secretwrap("Aubergiste")) == nil and FRP.roleOf(nil) == nil)
UnitIsPlayer = function() return false end
unitName, npcTitle, targetReaction = "Yanni", "Aubergiste", 6
local yanni = FRP.unitTarget("target")
assert(yanni.npc and yanni.role == "aubergiste" and yanni.welcome)
UnitIsPlayer = function() return true end

-- Clicks in a row: never the same act twice running, nor the same line.
FRP.identity().tone = "rustre"
local lines, last = {}, nil
for _ = 1, 25 do
    local brenna = { name = "Brenna", sex = 3, race = "Dwarf", class = "PALADIN", guid = "new", full = "Brenna Ventegris" }
    local line, pieces = FRP.chooseLine("greet", brenna)
    FRP.sendGesture(brenna, line, pieces)
    assert(pieces[1] ~= last and not lines[line], line)
    lines[line], last = true, pieces[1]
end

-- The player's own lines come first; without pieces for the language, the library's whole lines.
ForeverRPCharDB.lines = { greet = { "tape du pied devant {cible}." } }
assert(FRP.chooseLine("greet", { name = "Brenna", sex = 3 }) == "tape du pied devant Brenna.")
ForeverRPCharDB.lines, FRP.lang = nil, "en"
local english, raw = FRP.chooseLine("greet", { name = "Brenna", sex = 3 })
assert(type(raw) == "string" and english:find("Brenna"))
FRP.lang = "fr"
assert(#FRP.errors == 0, table.concat(FRP.errors, "\n"))
