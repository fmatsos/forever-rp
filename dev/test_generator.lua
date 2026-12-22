-- The line generator: the pieces one by one, then thousands of lines in random situations.
local FRP = FRP_NS
fire("ADDON_LOADED", "ForeverRP")
fire("PLAYER_LOGIN")
local FORBIDDEN = { "niveau", "exalté", "révéré", "quête", "donjon", "réputation :", "points", "pnj", "joueur" }

-- Every piece: known flags, a manner that belongs to the character, no markup left in the four gender pairs.
local flags = {}
for flag in FRP.SITUATION_FLAGS:gmatch("%S+") do flags[flag] = true end
local vars = { cible = "Aldric", salutation = "Bonsoir", moi = "Borin" }
local sources = {}
for tone, source in pairs(FRP.PIECES.fr) do
    sources[tone] = source
    for gesture, own in pairs(source.gestures) do sources[tone .. " " .. gesture] = own end
end
for race, voice in pairs(FRP.VOICES.fr) do -- the voices: same rules, no act
    for gesture, speech in pairs(voice.speech) do sources[race .. " " .. gesture] = { acts = {}, manners = {}, speech = speech } end
    sources[race] = { acts = {}, manners = voice.manners, speech = {} }
end
for cell, source in pairs(sources) do
    local seen = {}
    for _, kind in ipairs({ "acts", "manners", "speech" }) do
        for _, piece in ipairs(source[kind]) do
            local text, where = piece[1], cell .. " " .. kind .. ": " .. piece[1]
            assert(not seen[text], "twice: " .. where)
            seen[text] = true
            for _, list in ipairs({ piece.needs, piece.no }) do
                for _, flag in ipairs(list) do assert(flags[flag], "unknown flag " .. flag .. " in " .. where) end
            end
            for _, need in ipairs(piece.needs) do for _, no in ipairs(piece.no) do assert(need ~= no, "never fits: " .. where) end end
            -- No comma in an act: "..., half serious" and "et lâche : ..." would read as one description.
            if kind == "acts" then
                assert(not text:find(",") and text:find("{cible}", 1, true) and (text:find("^%l") or text:find("^\195")), where)
                for _, thing in ipairs(piece.uses) do assert(thing ~= "depart" or piece.mute, "speaks once gone: " .. where) end
            end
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

-- Every speech in every accent: none is broken by a rule, and a people that speaks in full never drops a "ne".
for race, voice in pairs(FRP.VOICES.fr) do
    for _, tone in ipairs(FRP.TONES) do
        local lists = { FRP.PIECES.fr[tone].speech }
        for _, source in pairs(FRP.PIECES.fr[tone].gestures) do lists[#lists + 1] = source.speech end
        for _, speech in pairs(voice.speech) do lists[#lists + 1] = speech end
        for _, list in ipairs(lists) do
            for _, piece in ipairs(list) do
                local said = FRP.accent(race, tone, piece[1])
                local where = race .. " " .. tone .. ": " .. said
                assert(#said > 3 and not said:find("^%s") and not said:find("  ") and not said:find("[%.!%?] %l"), where)
                if voice.accent == "calm" then assert(not said:find("!"), where) end
                assert(not said:find("ne n'") and not said:find(" ne ne ") and not said:find("[Ii]l ne il") and not said:find("[Jj]e tu ") and not said:find(" ne tu "), where)
                if voice.accent == "unworn" and tone == "rustre" then
                    for sentence in said:gsub("[nmtls]os? pas%f[%A]", ""):gsub("[tmsl]es pas%f[%A]", ""):gmatch("[^%.!%?]+") do
                        local denies = sentence:find("[%l'] pas%f[%A]") or sentence:find("[%l'] rien%f[%A]")
                        assert(not denies or sentence:find("[Nn]e ") or sentence:find("[Nn]'"), where)
                    end
                    assert(not (" " .. said):find(" [Tt]'[ae]s ") and not said:find("Y a "), where)
                end
            end
        end
    end
end
assert(FRP.accent("Dwarf", "rustre", "Je ne vous connais pas.") == "J'vous connais pas.")
assert(FRP.accent("Dwarf", "noble", "Je ne vous connais pas.") == "Je ne vous connais pas.")
assert(FRP.accent("Troll", "jovial", "Puis-je vous aider ? Je suis là !") == "Puis-je vous aider ? J'suis là !")
assert(FRP.accent("Dwarf", "rustre", "Voilà. Je creuse, je cogne.") == "Voilà. J'creuse, je cogne.")
assert(FRP.accent("NightElf", "rustre", "Je t'avais pas vu, là en bas.") == "Je ne t'avais pas vu, là en bas.")
assert(FRP.accent("NightElf", "rustre", "T'es pas du coin, toi.") == "Tu n'es pas du coin, toi.")
assert(FRP.accent("Tauren", "jovial", "Mille mercis !") == "Mille mercis.")

-- The barest situations (nothing known of the target, on horseback or not, at the inn or not) leave a choice of acts,
-- and a speech for each of them.
local function fitting(pieces, f)
    local n = 0
    for _, piece in ipairs(pieces) do
        local ok = true
        for _, flag in ipairs(piece.needs) do ok = ok and f[flag] end
        for _, flag in ipairs(piece.no) do ok = ok and not f[flag] end
        if ok then n = n + 1 end
    end
    return n
end
for _, tone in ipairs(FRP.TONES) do
    FRP.identity().tone = tone
    for gesture in ("friend toast battle victory thanks farewell"):gmatch("%a+") do
        for n = 0, 31 do
            local function bit(i) return math.floor(n / 2 ^ i) % 2 == 1 end
            local target = { name = "Pim", npc = bit(0) or nil, role = bit(0) and "marchand" or nil }
            if bit(1) and not bit(0) then target.race, target.class, target.level = "Human", "WARRIOR", 60 end
            mounted, resting, gameHour = bit(2), bit(3), bit(4) and 23 or 7
            if not (target.npc and (gesture == "friend" or gesture == "toast" or gesture == "battle" or gesture == "victory")) then
                local f, source = FRP.situation(gesture, target), FRP.generatorPieces(gesture)
                assert(fitting(source.acts, f) >= 3 and fitting(source.speech, f) >= 5, ("too few: %s %s %d"):format(tone, gesture, n))
            end
        end
    end
end
mounted, resting, gameHour = false, false, 14

-- Random situations: well formed, short enough for the chat, no game terms, no mute act followed by a speech.
FRP.lastSnapshot = { skills = { [164] = 60, [186] = 86 } }
local function any(list) return list[math.random(#list)] end
math.randomseed(1)
local count = 0
for _ = 1, 4000 do
    FRP.identity().tone = any(FRP.TONES)
    zoneName, gameHour = any({ "Loch Modan", "Dun Morogh", "Forgefer", "Tanaris", "Bois de la Pénombre" }), math.random(0, 23)
    playerRace = any({ "Dwarf", "Gnome", "Human", "NightElf", "Orc", "Troll", "Tauren", "Scourge", "Skyborne", "Unknown" })
    resting, mounted, playerSex = math.random() < 0.3, math.random() < 0.2, any({ 2, 3 })
    local npc = math.random() < 0.4
    local target = { name = any({ "Aldric", "Brenna", "Élise" }), sex = any({ 2, 3 }), guid = "x" .. math.random(3), npc = npc }
    if npc then target.role, target.welcome = any({ "aubergiste", "garde", "forgeron", "marchand", "maitre", "none" }), math.random() < 0.5
    else
        target.race, target.class, target.level = any({ "Dwarf", "Gnome", "Human", "NightElf", "Orc", "Troll", "Tauren", "Scourge", "Skyborne" }), any({ "ROGUE", "MAGE", "PALADIN", "DRUID" }), math.random(1, 60)
    end
    local gesture = npc and any({ "npc", "thanks", "farewell" }) or any({ "greet", "present", "friend", "toast", "battle", "victory", "thanks", "farewell" })
    local line, pieces = FRP.chooseLine(gesture, target)
    FRP.markPieces(pieces)
    count = count + 1
    assert(not line:find("[{}%[%]|]") and not line:find("  ") and not line:find(" ,") and not line:find("%f[%a]de [AEIOU]"), line)
    assert((line:find("^%l") or line:find("^\195")) and line:find("[%.»]$") and #line <= 200, line)
    for _, word in ipairs(FORBIDDEN) do assert(not line:lower():find(word, 1, true), line) end
    assert(not (line:find("lève") and line:find("levant")), "echo: " .. line)
    if pieces[1].weak then assert(line:find("«"), "no greeting: " .. line) end
    if pieces[1].mute then assert(not line:find("«"), line) end
    if gesture == "present" then assert(line:find("Borin", 1, true), "an introduction gives the name: " .. line) end
    if gesture ~= "present" then assert(not line:find("Borin", 1, true), line) end
end
playerSex, playerRace, resting, mounted, zoneName, gameHour = 2, "Dwarf", false, false, "Loch Modan", 14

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
