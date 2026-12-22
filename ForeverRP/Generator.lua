local _, FRP = ...

-- Line generator (docs/conception.md 3.5): puts the pieces of Pieces.lua, PiecesGestures.lua and Voices.lua together
-- for one situation, which is a set of flags: what one knows of oneself, of the target, of the place and of the hour.
-- The player's own gestures keep their own lines.

local GREETINGS = { greet = true, present = true, npc = true } -- the tone's own lists; the other gestures: PiecesGestures.lua

-- Every flag a piece may ask for (checked by the tests).
FRP.SITUATION_FLAGS = [[
greet present friend toast battle victory thanks farewell pnj inconnu connu ami guilde jeune aguerri bienvu homme femme
noble rustre mysterious jovial nain gnome elfe humain orc troll tauren mort eolide petit grand memepeuple guerrier paladin chasseur voleur pretre chaman mage demoniste druide soigneur maille
aubergiste forgeron marchand garde ecurie maitre pecheur banquier comptoir
moinain moignome moielfe moihumain moiorc moitroll moitauren moimort moieolide moipetit trophaut moipaladin moihomme moifemme barbe forge mine peche herbes monte
auberge ville dehors froid chaud sombre foret matin jour soir nuit]]

---------------------------------------------------------------- What can be read

local RACES = { Dwarf = "nain", Gnome = "gnome", NightElf = "elfe", Human = "humain",
    Orc = "orc", Troll = "troll", Tauren = "tauren", Scourge = "mort", Skyborne = "eolide" }
local SMALL = { Dwarf = true, Gnome = true }
local CLASSES = { WARRIOR = "guerrier", PALADIN = "paladin", HUNTER = "chasseur", ROGUE = "voleur", PRIEST = "pretre",
    SHAMAN = "chaman", MAGE = "mage", WARLOCK = "demoniste", DRUID = "druide" }
local HEALERS = { PRIEST = true, PALADIN = true, DRUID = true, SHAMAN = true }
local PLATED = { WARRIOR = true, PALADIN = true } -- heavy armour at any level

-- What an NPC does, from the line under its name in the tooltip ("Aubergiste") or its name ("Garde de Forgefer"): the
-- language's list { role, pattern, ... }, lower case; the first match wins.
local COUNTER = { aubergiste = true, banquier = true, marchand = true }

function FRP.roleOf(...)
    local roles = FRP.ROLES[FRP.lang] or FRP.ROLES.en
    for i = 1, select("#", ...) do
        local text = select(i, ...)
        if type(text) == "string" and not FRP.isSecret(text) then
            text = " " .. FRP.lower(text)
            for _, role in ipairs(roles) do
                for k = 2, #role do -- at the start of a word, or anywhere in the languages that join their words
                    if text:find((roles.anywhere and "" or "[ '-]") .. role[k]) then return role[1] end
                end
            end
        end
    end
end

local function read(fn, ...) -- the results of a client function, nil for a missing one or a secret value
    if not fn then return nil end
    local a, b = fn(...)
    if FRP.isSecret(a) then a = nil end
    if FRP.isSecret(b) then b = nil end
    return a, b
end

local unknownTitles = {}

-- Completes a target (FRP.unitTarget) with what the client tells of the unit.
function FRP.describeTarget(unit, target)
    local _
    _, target.race = read(UnitRace, unit)
    target.level = read(UnitLevel, unit)
    if read(UnitIsPlayer, unit) then
        _, target.class = read(UnitClass, unit)
        target.guild = read(UnitIsInMyGuild, unit) == true
    else
        target.npc = true
        target.welcome = (read(UnitReaction, "player", unit) or 4) >= 6 -- honoured or better
        local data = C_TooltipInfo and C_TooltipInfo.GetUnit and C_TooltipInfo.GetUnit(unit)
        local lines = data and data.lines or {}
        local title = lines[2] and lines[2].leftText
        target.role = FRP.roleOf(title, target.full)
        target.guard = target.role == "garde" and FRP.roleOf(title) == nil -- "Ironforge Guard" is no name: "salutes the guard"
        if not target.role and type(title) == "string" and not FRP.isSecret(title) and not title:find("%d") and not unknownTitles[title] then
            unknownTitles[title] = true
            FRP.log("npc without a role: %s, %s", target.full, title) -- to complete ROLES
        end
    end
    return target
end

-- Zones by area id: the client gives their name in its own language.
local CITIES = { 1537, 1519, 1657, 1637, 1638, 1497 }         -- Ironforge, Stormwind, Darnassus, Orgrimmar, Thunder Bluff, Undercity
local COLD = { 1, 618, 36, 2597 }                              -- Dun Morogh, Winterspring, Alterac Mountains and Valley
local HOT = { 440, 1377, 14, 17, 3, 405, 46, 51 }              -- Tanaris, Silithus, Durotar, Barrens, Badlands, Desolace, Burning Steppes, Searing Gorge
local GRIM = { 10, 85, 28, 139, 4, 8 }                         -- Duskwood, Tirisfal, both Plaguelands, Blasted Lands, Swamp of Sorrows
local ELVEN_WOODS = { 141, 148, 331, 493, 357 }                -- Teldrassil, Darkshore, Ashenvale, Moonglade, Feralas
local function isIn(list, name)
    for _, id in ipairs(list) do if C_Map.GetAreaInfo(id) == name then return true end end
    return false
end
local function isInn(place)
    for _, word in ipairs(FRP.grammar().inn) do if place:find(word) then return true end end
    return false
end

-- The flags of a gesture toward a target, here and now.
function FRP.situation(gesture, target)
    local f = { [gesture == "npc" and "pnj" or gesture] = true }
    if target.npc then f.pnj = true end
    f[FRP.tone()] = true
    -- Oneself
    local skills = FRP.lastSnapshot and FRP.lastSnapshot.skills or {}
    local function knows(skill) return (skills[skill] or 0) >= FRP.CRAFT_FIRST end
    f.forge, f.mine, f.herbes, f.peche = knows(164), knows(186), knows(182), knows(356)
    local _, myRace = UnitRace("player")
    local _, myClass = UnitClass("player")
    local woman = UnitSex("player") == 3
    if RACES[myRace] then f["moi" .. RACES[myRace]] = true end
    f.moipetit, f.moipaladin, f.moihomme, f.moifemme = SMALL[myRace], myClass == "PALADIN", not woman, woman
    f.barbe, f.monte = myRace == "Dwarf" and not woman, IsMounted()
    -- The target
    f.homme, f.femme = target.sex == 2, target.sex == 3
    if RACES[target.race] then f[RACES[target.race]] = true end
    if target.race then f.petit, f.grand = SMALL[target.race], not SMALL[target.race] and not target.npc end
    f.trophaut = f.moipetit and f.grand -- out of arm's reach
    f.memepeuple = target.race ~= nil and target.race == myRace
    if CLASSES[target.class] then f[CLASSES[target.class]] = true end
    f.soigneur, f.maille, f.guilde = HEALERS[target.class], PLATED[target.class], target.guild
    local gap = (target.level or 0) > 0 and target.level - UnitLevel("player") or 0
    f.aguerri, f.jeune = gap >= 10, gap <= -10
    if target.npc then
        if target.role then f[target.role] = true end
        f.comptoir, f.bienvu = COUNTER[target.role], target.welcome
    else
        -- Someone met a moment ago is neither a stranger nor an old acquaintance.
        local e = FRP.encounter(target.guid)
        f.inconnu = not e
        f.connu = e ~= nil and (e.days >= 2 or time() - e.first > 3600)
        f.ami = e ~= nil and e.days >= FRP.COMPANION_DAYS
    end
    -- Place and hour
    local zone, place = read(GetZoneText) or "", FRP.lower(read(GetSubZoneText) or "")
    local resting = IsResting()
    f.ville = isIn(CITIES, zone)
    f.auberge = resting and (not f.ville or isInn(place))
    if f.auberge then f.ville = false end
    f.dehors = not resting and not IsIndoors()
    local hour = GetGameTime()
    local day = hour >= 5 and hour < 22
    f.froid, f.chaud, f.sombre = f.dehors and isIn(COLD, zone), f.dehors and day and isIn(HOT, zone), f.dehors and isIn(GRIM, zone)
    f.foret = isIn(ELVEN_WOODS, zone)
    f[hour >= 5 and hour < 9 and "matin" or hour >= 9 and hour < 18 and "jour" or hour >= 18 and hour < 22 and "soir" or "nuit"] = true
    return f
end

---------------------------------------------------------------- Putting a line together

local function words(text)
    local list = {}
    for word in (text or ""):gmatch("%S+") do list[#list + 1] = word end
    return list
end
-- The flag lists are written as text in the pieces: split once.
local function split(source)
    for _, kind in ipairs({ "acts", "manners", "speech" }) do
        for _, piece in ipairs(source[kind]) do piece.needs, piece.no, piece.uses = words(piece[2]), words(piece[3]), words(piece[4]) end
    end
end
for _, tones in pairs(FRP.PIECES) do
    for _, tone in pairs(tones) do
        split(tone)
        for gesture, source in pairs(tone.gestures) do
            split(source)
            for _, manner in ipairs(tone.manners) do -- the tone's manners of speaking go with any gesture
                if manner.voiced then source.manners[#source.manners + 1] = manner end
            end
            if gesture == "friend" then -- so do the greetings kept for a friend
                for _, piece in ipairs(tone.speech) do if piece.needs[1] == "ami" then source.speech[#source.speech + 1] = piece end end
            end
        end
    end
end
local NO_VOICE = { speech = {}, manners = {} }
for _, voices in pairs(FRP.VOICES) do
    for _, voice in pairs(voices) do
        split({ acts = {}, manners = voice.manners, speech = {} })
        for _, pieces in pairs(voice.speech) do split({ acts = {}, manners = {}, speech = pieces }) end
    end
end
local VOICE_SHARE = 0.5 -- of the speeches are those of one's own people

local function fits(piece, flags, used)
    for _, flag in ipairs(piece.needs) do if not flags[flag] then return false end end
    for _, flag in ipairs(piece.no) do if flags[flag] then return false end end
    for _, thing in ipairs(piece.uses) do if used[thing] then return false end end
    return true
end

local CHAR = "[%z\1-\127\194-\244][\128-\191]*" -- one UTF-8 character
-- Do two pieces share a word that one would notice ("tend une main..., en frottant ses mains")? Two words are the same
-- to the ear when they begin alike (salue, saluer; long, longue).
local function echoes(a, b)
    local grammar = FRP.grammar()
    if grammar.pairs then -- no spaces between the words: two signs in a row found in both
        local function pairsOf(text, fn)
            local last
            for char in text:gsub("{.-}", " "):gmatch(CHAR) do
                local signs = #char > 2 and not char:find("^\227\128") and not char:find("^\239\188") and not char:find("^\226\128") -- 。，！“
                if signs and last and not grammar.common[last .. char] and fn(last .. char) then return true end
                last = signs and char or nil
            end
            return false
        end
        local seen = {}
        pairsOf(a, function(pair) seen[pair] = true end)
        return pairsOf(b, function(pair) return seen[pair] end)
    end
    if not grammar.echo then return false end
    local seen = {}
    local function each(text, fn)
        text = FRP.fold(FRP.lower(text):gsub("\194[\128-\191]", " "):gsub("\226\128[\128-\191]", " ")) -- without signs
        for word in text:gmatch("[%a\128-\255]+") do
            word = word:gsub("s$", "")
            local start, n = "", 0
            for char in word:gmatch(CHAR) do
                n = n + 1
                if n <= grammar.echo then start = start .. char end
            end
            if n >= grammar.echo and not grammar.common[word] and fn(start) then return true end
        end
        return false
    end
    each(a, function(word) seen[word] = true end)
    return each(b, function(word) return seen[word] end)
end

-- "en voyant..., en mâchant", "d'un signe..., d'un air": the manner must not open like something in the act.
local function stutters(act, manner)
    local opening = manner:match("^d'un[e]? ") or manner:match("^%S+ ")
    return opening ~= nil and (" " .. act):find(" " .. opening, 1, true) ~= nil
end

local function takes(piece, thing)
    for _, used in ipairs(piece.uses) do if used == thing then return true end end
    return false
end

-- Pieces already said are left out until half of those that fit have been used.
local clock, said = 0, {}
function FRP.markPieces(pieces)
    clock = clock + 1
    for _, piece in ipairs(pieces) do said[piece] = clock end
end

local function draw(pieces, flags, used, accept, more)
    local fitting = {}
    for _, list in ipairs({ pieces, more }) do
        for _, piece in ipairs(list) do
            if fits(piece, flags, used) and (not accept or accept(piece)) then fitting[#fitting + 1] = piece end
        end
    end
    table.sort(fitting, function(a, b) return (said[a] or 0) < (said[b] or 0) end)
    local pool, keep = {}, math.ceil(#fitting / 2)
    for i, piece in ipairs(fitting) do
        if i <= keep or not said[piece] then for _ = 1, piece.w or 1 do pool[#pool + 1] = piece end end
    end
    if #pool == 0 then return nil end
    local piece = pool[math.random(#pool)]
    for _, thing in ipairs(piece.uses) do used[thing] = true end
    return piece
end

-- Pieces for a gesture in this tone and language, or nil for a gesture of the player's own.
function FRP.generatorPieces(gesture)
    local tone = FRP.tr(FRP.PIECES)[FRP.tone()]
    if not FRP.GESTURES[gesture] or GREETINGS[gesture] then return FRP.GESTURES[gesture] and tone end
    return tone.gestures[gesture]
end

-- A speech that is one question and nothing else.
local function asks(speech)
    speech = speech:gsub("[%.!]", "."):gsub("！", "."):gsub("。", "."):gsub("？", "?")
    return speech:find("^[^%.%?]+%?$") ~= nil
end

-- What one's people does to a speech: the rules { pattern, replacement, limit } of its accent, in the tones it bears on.
function FRP.accent(race, tone, speech)
    local accents, voice = FRP.tr(FRP.ACCENTS), FRP.tr(FRP.VOICES)[race]
    local kind = voice and voice.accent
    local bears = kind and accents.tones[kind][tone]
    if not bears then return speech end
    speech = " " .. speech
    for _, rule in ipairs(accents.rules[bears == true and kind or bears]) do speech = speech:gsub(rule[1], rule[2], rule[3]) end
    return speech:sub(2)
end

-- A line (markup still in it) and the pieces it is made of.
function FRP.generate(gesture, flags)
    local source, used = FRP.generatorPieces(gesture), {}
    local _, race = UnitRace("player")
    local voice = FRP.tr(FRP.VOICES)[race] or NO_VOICE
    local introducing = flags.present == true
    local roll = math.random()
    -- Restraint: act alone, act and manner, act and speech, seldom all three. An introduction gives a name.
    -- An NPC is mostly approached to talk.
    local quiet, silent = flags.pnj and 0.2 or 0.3, flags.pnj and 0.4 or 0.58
    local wantsSpeech = introducing or roll > silent
    local wantsManner = introducing and roll > 0.7 or not introducing and (roll > quiet and roll <= silent or roll > 0.93)
    local act = draw(source.acts, flags, used, function(piece) return not (introducing and piece.mute) end)
    if act.weak then wantsSpeech = true end
    if act.mute then wantsSpeech = false end
    local function suits(piece)
        local introduction = piece[1]:find("{moi}", 1, true) ~= nil
        return introduction == introducing and not echoes(act[1], piece[1])
    end
    local own = voice.speech[gesture == "npc" and "greet" or gesture]
    local speech = wantsSpeech and (own and math.random() < VOICE_SHARE and draw(own, flags, used, suits)
        or draw(source.speech, flags, used, suits)) or nil
    local said = speech and FRP.accent(race, FRP.tone(), speech[1])
    local manner = wantsManner and draw(source.manners, flags, used, function(piece)
        if stutters(act[1], piece[1]) or piece.after and not takes(act, piece.after) then return false end
        local exclaims = said and (said:find("!") or said:find("！", 1, true))
        if piece.loud and not exclaims or piece.quiet and exclaims then return false end
        return not (speech and piece.mute) and not (piece.voiced and not speech) and not (piece.asks and not asks(speech[1])) and not echoes(act[1], piece[1]) and not (speech and echoes(speech[1], piece[1]))
    end, voice.manners) or nil
    local grammar, pieces = FRP.grammar(), { act }
    local line = act[1]
    if manner then
        pieces[#pieces + 1] = manner
        if manner.voiced then line = line .. grammar.voiced .. manner[1]
        elseif grammar.mannerFirst then line = manner[1] .. grammar.comma .. line
        else line = line .. grammar.comma .. manner[1] end
    end
    if speech then
        line = line .. (manner and manner.voiced and grammar.openVoiced or grammar.open) .. said .. grammar.close
        pieces[#pieces + 1] = speech
    else
        line = line .. grammar.stop
    end
    return line, pieces
end
