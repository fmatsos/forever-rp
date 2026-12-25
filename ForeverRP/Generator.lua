local _, FRP = ...

-- Line generator (docs/design.md 3.5): puts the pieces of the language packs (pieces, voices) together
-- for one situation, which is a set of flags: what one knows of oneself, of the target, of the place and of the hour.
-- The player's own gestures keep their own lines.

local GREETINGS = { greet = true, present = true, npc = true } -- the tone's own lists; the others have theirs, in tone.gestures

-- Every flag a piece may ask for (checked by the tests).
FRP.SITUATION_FLAGS = [[
greet present friend toast battle victory thanks farewell npc stranger known companion guild younger seasoned liked man woman
noble rough mysterious jovial dwarf gnome elf human orc troll tauren undead skyborne short tall samepeople warrior paladin hunter rogue priest shaman mage warlock druid healer armored
innkeeper smith merchant guard stables trainer fisher banker counter
selfdwarf selfgnome selfelf selfhuman selforc selftroll selftauren selfundead selfskyborne selfshort outofreach selfpaladin selfman selfwoman beard smithing mining fishing herbs mounted
inn city outdoors cold hot grim woods morning day evening night rain snow sand
afterfight returned
cloak hood helmet headgear gloves belt boots metal weapon sword axe mace dagger staff shield
winterveil midsummer hallowsend love children fireworks noblegarden lunar harvest darkmoon
alone regular longgone]]

---------------------------------------------------------------- What can be read

local RACES = { Dwarf = "dwarf", Gnome = "gnome", NightElf = "elf", Human = "human",
    Orc = "orc", Troll = "troll", Tauren = "tauren", Scourge = "undead", Skyborne = "skyborne" }
local SMALL = { Dwarf = true, Gnome = true }
local CLASSES = { WARRIOR = "warrior", PALADIN = "paladin", HUNTER = "hunter", ROGUE = "rogue", PRIEST = "priest",
    SHAMAN = "shaman", MAGE = "mage", WARLOCK = "warlock", DRUID = "druid" }
local HEALERS = { PRIEST = true, PALADIN = true, DRUID = true, SHAMAN = true }
local PLATED = { WARRIOR = true, PALADIN = true } -- heavy armour at any level

local COUNTER = { innkeeper = true, banker = true, merchant = true } -- who stands behind one

-- What an NPC does, from the line under its name in the tooltip ("Aubergiste") or its name ("Garde de Forgefer"): the
-- language's list { role, pattern, ... }, lower case; the first match wins.
function FRP.roleOf(...)
    local roles = FRP.tr(FRP.ROLES)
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
        target.guard = target.role == "guard" and FRP.roleOf(title) == nil -- "Ironforge Guard" is no name: "salutes the guard"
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

-- Gear worn, by item class and subclass. What the client says of a hidden helm or cloak is wrong on Forever: not asked.
local WEAPONS = { [0] = "axe", "axe", nil, nil, "mace", "mace", nil, "sword", "sword", nil, "staff", [15] = "dagger" }
local ARMOR, WEAPON, SHIELD, FISHING_POLE = 4, 2, 6, 20
local function worn(slot)
    local item = read(GetInventoryItemID, "player", slot)
    if not item then return nil end
    return select(6, C_Item.GetItemInfoInstant(item))
end
local function gearFlags(f)
    local headClass, head = worn(1)
    f.headgear = headClass ~= nil
    f.hood, f.helmet = f.headgear and (head == 1 or head == 2), f.headgear and (head == 3 or head == 4)
    f.cloak, f.gloves, f.belt, f.boots = worn(15) ~= nil, worn(10) ~= nil, worn(6) ~= nil, worn(8) ~= nil
    local chest = select(2, worn(5))
    f.metal = chest == 3 or chest == 4
    local class, weapon = worn(16)
    f.weapon = class == WEAPON and weapon ~= FISHING_POLE
    if f.weapon and WEAPONS[weapon] then f[WEAPONS[weapon]] = true end
    local offClass, off = worn(17)
    f.shield = offClass == ARMOR and off == SHIELD
end

-- Weather, out of doors.
local WEATHER = { "rain", "snow", "sand" } -- Enum.WeatherType: Rain, Snow, Sandstorm
local function weatherFlag()
    local weather = C_Weather and read(C_Weather.GetCurrentWeather)
    return weather and (weather.intensity or 0) > 0 and WEATHER[weather.type] or nil
end

-- A fight just over, a return from the dead.
local AFTER_FIGHT, AFTER_DEATH = 60, 10 * 60
local foughtAt, returnedAt, wasDead = nil, nil, false
FRP.on("PLAYER_REGEN_ENABLED", function() if not wasDead then foughtAt = GetTime() end end)
FRP.on("PLAYER_DEAD", function() wasDead, foughtAt = true, nil end)
FRP.onReturn(function() if wasDead then wasDead, returnedAt = false, GetTime() end end)
local function since(moment, limit) return moment ~= nil and GetTime() - moment <= limit end

-- Also what the journal says of the hour.
function FRP.partOfDay(hour)
    return (hour < 5 or hour >= 22) and "night" or hour < 9 and "morning" or hour < 18 and "day" or "evening"
end
-- The hour of the realm, unless the sky says otherwise (Forever tells day from night by itself): then midnight, or noon.
function FRP.hourNow()
    local hour, daylight = GetGameTime(), C_DateAndTime and read(C_DateAndTime.IsDayTime)
    local part = FRP.partOfDay(hour)
    if daylight == false and part ~= "night" and part ~= "evening" then return 0 end -- an evening may be light or dark
    return daylight and part == "night" and 12 or hour
end

-- The flags of the moment, whoever one is with: place, hour, weather, gear, feasts. Also what the journal draws on (Drafts.lua).
function FRP.moment(f)
    -- Place and hour
    local zone, place = read(GetZoneText) or "", FRP.lower(read(GetSubZoneText) or "")
    local resting = IsResting()
    f.mounted = IsMounted()
    f.city = isIn(CITIES, zone)
    f.inn = resting and (not f.city or isInn(place))
    if f.inn then f.city = false end
    f.outdoors = not resting and not IsIndoors()
    local part = FRP.partOfDay(FRP.hourNow())
    f[part] = true
    f.cold, f.hot, f.grim = f.outdoors and isIn(COLD, zone), f.outdoors and part ~= "night" and isIn(HOT, zone), f.outdoors and isIn(GRIM, zone)
    f.woods = isIn(ELVEN_WOODS, zone)
    local weather = f.outdoors and weatherFlag()
    if weather then f[weather], f.hot = true, f.hot and weather == "sand" end
    f.afterfight, f.returned = not InCombatLockdown() and since(foughtAt, AFTER_FIGHT), since(returnedAt, AFTER_DEATH)
    gearFlags(f)
    for feast in pairs(FRP.feasts()) do f[feast] = true end
    return f
end

-- The flags of a gesture toward a target, here and now. target.alone: toward nobody, and no flag tells of anybody.
function FRP.situation(gesture, target)
    local f = { [gesture] = true }
    if target.npc then f.npc = true end
    f[FRP.tone()] = true
    -- Oneself
    local skills = FRP.lastSnapshot and FRP.lastSnapshot.skills or {}
    local function knows(skill) return (skills[skill] or 0) >= FRP.CRAFT_FIRST end
    f.smithing, f.mining, f.herbs, f.fishing = knows(164), knows(186), knows(182), knows(356)
    local _, myRace = UnitRace("player")
    local _, myClass = UnitClass("player")
    local woman = UnitSex("player") == 3
    if RACES[myRace] then f["self" .. RACES[myRace]] = true end
    f.selfshort, f.selfpaladin, f.selfman, f.selfwoman = SMALL[myRace], myClass == "PALADIN", not woman, woman
    f.beard = myRace == "Dwarf" and not woman
    f.alone = target.alone
    if target.alone then return FRP.moment(f) end
    -- The target
    f.man, f.woman = target.sex == 2, target.sex == 3
    if RACES[target.race] then f[RACES[target.race]] = true end
    if target.race then f.short, f.tall = SMALL[target.race], not SMALL[target.race] and not target.npc end
    f.outofreach = f.selfshort and f.tall -- out of arm's reach
    f.samepeople = target.race ~= nil and target.race == myRace
    if CLASSES[target.class] then f[CLASSES[target.class]] = true end
    f.healer, f.armored, f.guild = HEALERS[target.class], PLATED[target.class], target.guild
    local gap = (target.level or 0) > 0 and target.level - UnitLevel("player") or 0
    f.seasoned, f.younger = gap >= 10, gap <= -10
    if target.npc then
        if target.role then f[target.role] = true end
        f.counter, f.liked = COUNTER[target.role], target.welcome
        -- Somebody in particular: hundreds of guards, bruisers or workers are one creature, which often has no trade one can read.
        if target.role and target.role ~= "guard" or FRP.wordsFor(FRP.creatureId(target.guid), FRP.tone()) then
            f.regular, f.longgone = FRP.regular(target.guid)
        end
    else
        -- Someone spoken to a moment ago is neither a stranger nor an old acquaintance.
        local e = FRP.encounter(target.guid)
        f.stranger = FRP.isStranger(target.guid)
        f.known = e ~= nil and not f.stranger and (e.days >= 2 or time() - (e.met or e.first) > 3600)
        f.companion = e ~= nil and e.days >= FRP.COMPANION_DAYS
    end
    FRP.moment(f)
    f.gear = target.gear -- something worth a word, that they wear (Gear.lua)
    f.creature = target.npc and FRP.creatureId(target.guid) or nil -- who it is, for FRP.wordsFor
    return f
end

---------------------------------------------------------------- Putting a line together

local function words(text)
    local list = {}
    for word in (text or ""):gmatch("%S+") do list[#list + 1] = word end
    return list
end
-- The flag lists are written as text in the pieces: split once.
local function split(...)
    for _, list in ipairs({ ... }) do
        for _, piece in ipairs(list) do piece.needs, piece.no, piece.uses = words(piece[2]), words(piece[3]), words(piece[4]) end
    end
end
for _, tones in pairs(FRP.PIECES) do
    for _, tone in pairs(tones) do
        split(tone.acts, tone.manners, tone.speech)
        for gesture, source in pairs(tone.gestures) do
            split(source.acts, source.manners, source.speech)
            for _, manner in ipairs(tone.manners) do -- the tone's manners of speaking go with any gesture
                if manner.voiced then source.manners[#source.manners + 1] = manner end
            end
            if gesture == "friend" then -- so do the greetings kept for a friend
                for _, piece in ipairs(tone.speech) do if piece.needs[1] == "companion" then source.speech[#source.speech + 1] = piece end end
            end
        end
    end
end
for lang, tones in pairs(FRP.SOLO) do
    for tone, gestures in pairs(tones) do
        for _, source in pairs(gestures) do
            split(source.acts, source.manners, source.speech)
            for _, manner in ipairs(FRP.PIECES[lang][tone].manners) do if manner.voiced then source.manners[#source.manners + 1] = manner end end
        end
    end
end
for _, scenes in pairs(FRP.SCENES) do
    for _, tones in pairs(scenes) do for _, steps in pairs(tones) do split(unpack(steps)) end end
end
local OWN_WEIGHT = 2 -- what one's way or a trait makes one do, alone or toward somebody (Ways.lua, Traits.lua), against the acts of everyone
for _, packs in ipairs({ FRP.WAY_TEXTS, FRP.TRAIT_TEXTS }) do
    for _, texts in pairs(packs) do
        for _, own in pairs(texts) do
            for _, kinds in ipairs({ own.alone or {}, own.toward or {} }) do
                for _, acts in pairs(kinds) do
                    split(acts)
                    for _, act in ipairs(acts) do act.w = OWN_WEIGHT end
                end
            end
        end
    end
end
for _, voices in pairs(FRP.VOICES) do
    for _, voice in pairs(voices) do
        split(voice.manners)
        for _, speech in pairs(voice.speech) do split(speech) end
    end
end
for _, tones in pairs(FRP.SHARED) do for _, list in pairs(tones) do split(list) end end
local NO_VOICE = { speech = {}, manners = {} }
local VOICE_SHARE = 0.5 -- of the speeches are those of one's own people

-- A deed of one's own legend, slipped into a greeting, a reunion or a toast: one of those the legend may tell (neither
-- hidden nor too great for the character), in a turn of phrase of the tone (FRP.ALLUSIONS).
local ALLUSION_SHARE = { none = 0, few = 0.1, many = 0.3 } -- setting "allusions"
local ALLUDES = { greet = "greet", friend = "greet", npc = "greet", toast = "toast" } -- gesture -> list of FRP.ALLUSIONS, and of one's own acts and words
local PERSONAL_SHARE = 0.6 -- of the speeches to someone everyone knows are for them alone
local OWN_SHARE, OWN_LEAST = 0.08, 0.04 -- of those said in greeting speak of one's way or of a trait (Traits.lua): so much for each
local NOTICED_SHARE = 0.35 -- of those to someone who wears a famous or an epic piece speak of it
local allusions = {} -- text -> piece: the same table each time, so that draw() leaves out those already said
local function recall(gesture, tone) -- the turns of phrase for one deed
    local source = FRP.ALLUSIONS[FRP.lang]
    local frames = source and source[ALLUDES[gesture]]
    local pieces, total = {}, 0
    if not frames or not FRP.legend then return pieces end
    local function weight(entry) return entry.fact.matter and entry.notoriety ^ 2 or 0 end -- the greater, the more often
    for _, entry in ipairs(FRP.legend.tellable) do total = total + weight(entry) end
    if total == 0 then return pieces end
    local roll, matter = math.random() * total, nil
    for _, entry in ipairs(FRP.legend.tellable) do
        if weight(entry) > 0 then
            matter, roll = entry.fact.matter, roll - weight(entry)
            if roll < 0 then break end
        end
    end
    for i, frame in ipairs(frames[tone]) do
        local text = frame:gsub("{deed}", matter):gsub("{Deed}", (FRP.sentence(matter)))
        allusions[text] = allusions[text] or { text, needs = {}, no = {}, uses = {} }
        pieces[i] = allusions[text]
    end
    return pieces
end

local function fits(piece, flags, used)
    for _, flag in ipairs(piece.needs) do if not flags[flag] then return false end end
    for _, flag in ipairs(piece.no) do if flags[flag] then return false end end
    for _, thing in ipairs(piece.uses) do if used[thing] then return false end end
    return true
end

local CHAR = "[%z\1-\127\194-\244][\128-\191]*" -- one UTF-8 character
-- What the ear keeps of a text: the beginnings of its words (salue, saluer; long, longue), or its pairs of signs in a
-- language without spaces.
local heardIn = {} -- text -> its sounds: the same pieces are weighed again and again
local function sounds(text, grammar)
    if heardIn[text] then return heardIn[text] end
    local set = {}
    heardIn[text] = set
    if grammar.pairs then
        local last
        for char in text:gsub("{.-}", " "):gmatch(CHAR) do
            local sign = #char > 2 and not char:find("^\227\128") and not char:find("^\239\188") and not char:find("^\226\128") -- 。，！“
            if sign and last and not grammar.common[last .. char] then set[last .. char] = true end
            last = sign and char or nil
        end
        return set
    end
    for name in text:gmatch("{(%a+):?%d?}") do -- a name said twice is heard too, unless the language lets it be
        if name ~= "me" and not grammar.common[name] then set["{" .. name:lower() .. "}"] = true end
    end
    text = text:gsub("{%a+:?%d?}", " ")
    text = FRP.fold(FRP.lower(text):gsub("\194[\128-\191]", " "):gsub("\226\128[\128-\191]", " ")) -- without signs
    for word in text:gmatch("[%a\128-\255]+") do
        word = word:gsub("s$", "")
        local start, n = "", 0
        for char in word:gmatch(CHAR) do
            n = n + 1
            if n <= grammar.echo then start = start .. char end
        end
        if n >= grammar.echo and not grammar.common[word] then set[start] = true end
    end
    return set
end
-- Do two pieces share a word that one would notice ("tend une main..., en frottant ses mains")?
function FRP.echoes(a, b)
    local grammar = FRP.grammar()
    if not grammar.pairs and not grammar.echo then return false end
    local heard = sounds(a, grammar)
    for sound in pairs(sounds(b, grammar)) do if heard[sound] then return true end end
    return false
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
    for _, piece in ipairs(pieces) do
        for _, part in ipairs(piece.parts or { piece }) do said[part] = clock end -- several manners made one
    end
end

-- A piece that a trait likes comes twice as often.
local function weight(piece)
    for _, flag in ipairs(piece.needs) do if FRP.favours(flag) then return (piece.w or 1) * 2 end end
    return piece.w or 1
end

local function draw(pieces, flags, used, accept, ...)
    local fitting = {}
    for _, list in ipairs({ pieces, ... }) do
        for _, piece in ipairs(list) do
            if fits(piece, flags, used) and (not accept or accept(piece)) then fitting[#fitting + 1] = piece end
        end
    end
    table.sort(fitting, function(a, b) return (said[a] or 0) < (said[b] or 0) end)
    local pool, keep = {}, math.ceil(#fitting / 2)
    for i, piece in ipairs(fitting) do
        if i <= keep or not said[piece] then for _ = 1, weight(piece) do pool[#pool + 1] = piece end end
    end
    if #pool == 0 then return nil end
    local piece = pool[math.random(#pool)]
    for _, thing in ipairs(piece.uses) do used[thing] = true end
    return piece
end

-- Pieces for a gesture of the library, in the character's tone and language.
function FRP.generatorPieces(gesture)
    local solo = FRP.SOLO[FRP.lang] and FRP.SOLO[FRP.lang][FRP.tone()][gesture]
    if solo then return solo end
    local tone = FRP.tr(FRP.PIECES)[FRP.tone()]
    return GREETINGS[gesture] and tone or tone.gestures[gesture]
end

-- The three texts in the order and between the signs of the language.
local function assemble(act, manner, speech)
    local grammar, line = FRP.grammar(), act[1]
    if manner then
        if manner.voiced then line = line .. grammar.voiced .. manner[1]
        elseif grammar.mannerFirst then line = manner[1] .. grammar.comma .. line
        else line = line .. grammar.comma .. manner[1] end
    end
    return speech and line .. grammar.open .. speech .. grammar.close or line .. grammar.stop
end

-- A manner that suits an act, whatever is said.
local function goesWith(act, manner)
    return not stutters(act[1], manner[1]) and not FRP.echoes(act[1], manner[1]) and (not manner.after or takes(act, manner.after))
end

-- Up to n manners as one, among these, those of one's people and those that suit any gesture (FRP.SHARED): none takes up, nor repeats, what another does.
local function manners(own, race, flags, used, n, accept)
    local whole
    local last = FRP.grammar().last -- a form that can only stand right before the act
    local shared = FRP.SHARED[FRP.lang] and FRP.SHARED[FRP.lang][FRP.tone()]
    for _ = 1, n do
        local one = draw(own, flags, used, function(piece)
            return accept(piece) and not (whole and (piece.voiced or not goesWith(whole, piece) or last and last(whole[1]) and last(piece[1])))
        end, race or {}, shared)
        if not one then break end
        if not whole and one.voiced then return one end
        local before, after = whole and whole[1], one[1]
        if before and last and last(before) then before, after = after, before end
        local parts = whole and whole.parts or {}
        parts[#parts + 1] = one
        whole = { before and before .. FRP.grammar().comma .. after or after, uses = {}, parts = parts }
    end
    return whole
end

-- A step of a scene: one of its lines, whole, that is true here and now. The pieces it is made of: itself. Any of them but
-- the one of the last time: what must not come back is the whole scene (FRP.chooseLine). richer: with as many manners, or one
-- before what is said at its end.
function FRP.drawStep(scene, step, flags, richer)
    local fitting, latest, pool = {}, nil, {}
    for _, piece in ipairs(FRP.SCENES[FRP.lang][scene][FRP.tone()][step]) do
        if fits(piece, flags, {}) then
            fitting[#fitting + 1] = piece
            if said[piece] and (not latest or said[piece] > said[latest]) then latest = piece end
        end
    end
    for _, piece in ipairs(fitting) do
        if piece ~= latest or #fitting == 1 then for _ = 1, weight(piece) do pool[#pool + 1] = piece end end
    end
    local piece = pool[1] and pool[math.random(#pool)]
    if not piece then return nil end
    local line, grammar = piece[1], FRP.grammar()
    local function ends(mark) return line:sub(-#mark) == mark end
    local opens, spoken = line:find(grammar.open, 1, true)
    local act, speech
    local after = opens and ends(grammar.close .. grammar.stop) and grammar.stop or "" -- «...». in Russian
    if after ~= "" then line = line:sub(1, -#after - 1) end
    if opens and ends(grammar.close) then act, speech = { line:sub(1, opens - 1) }, line:sub(spoken + 1, -#grammar.close - 1)
    elseif ends(grammar.stop) and not line:find(grammar.close:match("%S+"), 1, true) then act = { line:sub(1, -#grammar.stop - 1) } end
    if richer == 0 or not act then return piece[1], { piece } end
    local manner = manners({}, nil, flags, { voice = true }, speech and 1 or richer, function(one) -- its line may be silent, or not
        return goesWith(act, one) and not (speech and (one.mute or FRP.echoes(speech, one[1])))
    end)
    return assemble(act, manner, speech) .. after, { piece }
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

-- What one's way and one's traits make one say, or do, alone or toward somebody.
local function ownSpeech(own)
    local list = {}
    for _, source in ipairs(own) do
        for _, texts in ipairs(source[2]) do list[#list + 1] = FRP.spokenPiece(FRP.byTone(texts, FRP.tone())) end
    end
    return list
end
-- kind: alone, or toward: one greets a friend and an NPC as anybody.
local function ownActs(kind, gesture)
    local list = {}
    for _, source in ipairs(FRP.ownTexts(kind)) do
        for _, act in ipairs(source[2][ALLUDES[gesture] or gesture] or {}) do list[#list + 1] = act end
    end
    return list
end

-- A line (markup still in it) and the pieces it is made of.
-- aloud: words are needed, unless the player wants none. richer: a manner in any case, of those shared too; one (1) or two (2), and one more
-- when nothing is said; when only the words count (aloud), a sentence before or after them.
-- roll: how much is said, when it is drawn beforehand.
function FRP.generate(gesture, flags, aloud, richer, roll)
    local source, used = FRP.generatorPieces(gesture), {}
    local _, race = UnitRace("player")
    local voice = FRP.tr(FRP.VOICES)[race] or NO_VOICE
    local introducing = flags.present == true
    roll = roll or math.random()
    -- Restraint: act alone, act and manner, act and speech, seldom all three. An introduction gives a name.
    -- An NPC is mostly approached to talk.
    local quiet, silent = flags.npc and 0.2 or 0.3, flags.npc and 0.4 or 0.58
    local talk = FRP.setting("speech") -- how much one talks, as the player chose
    if talk == "few" then silent = 0.85 elseif talk == "many" then quiet, silent = 0.1, 0.2 elseif talk == "none" then silent = 1 end
    if flags.alone then quiet, silent = 0.45, math.max(silent, talk == "many" and 0.6 or 0.8) end -- one seldom talks to oneself
    local onlyWords = aloud
    aloud = aloud and talk ~= "none"
    local personal = gesture == "npc" and FRP.wordsFor(flags.creature, FRP.tone()) -- someone everyone knows: one talks more
    local noticed = (gesture == "greet" or gesture == "friend") and flags.gear and FRP.gearTexts(flags.gear, "say")
    for i, text in ipairs(noticed or {}) do noticed[i] = FRP.spokenPiece(text) end
    if personal and talk ~= "none" then quiet, silent = quiet / 2, silent / 2 end
    local wantsSpeech = introducing or aloud or roll > silent
    local wantsManner = (richer or 0) > 0 or introducing and roll > 0.7 or not introducing and (roll > quiet and roll <= silent or roll > 0.93)

    local function opens(piece) return not ((introducing or aloud) and piece.mute) end
    -- Without words, an act that is no greeting by itself will not do, unless there is no other.
    local acts = ownActs(flags.alone and "alone" or "toward", gesture)
    local act = (talk == "none" or (richer or 0) > 0 and not wantsSpeech) and not introducing and draw(source.acts, flags, used, function(piece) return not piece.weak end, acts)
        or draw(source.acts, flags, used, opens, acts)
    if not act then return nil end -- a pack that has none for this moment
    if act.weak then wantsSpeech = true end
    if act.mute then wantsSpeech = false end

    local function answers(piece) -- a speech that suits the act
        local introduction = piece[1]:find("{me}", 1, true) ~= nil
        return introduction == introducing and not FRP.echoes(act[1], piece[1])
    end
    local own = voice.speech[gesture == "npc" and "greet" or gesture]
    local recalled = wantsSpeech and not introducing and math.random() < ALLUSION_SHARE[FRP.setting("allusions")] and draw(recall(gesture, FRP.tone()), flags, used, answers)
    local named = wantsSpeech and personal and math.random() < PERSONAL_SHARE and draw(personal, flags, used, answers)
    local remark = wantsSpeech and not introducing and noticed and math.random() < NOTICED_SHARE and draw(noticed, flags, used, answers)
    local mine = wantsSpeech and not introducing and ALLUDES[gesture] == "greet" and FRP.ownTexts("say") or {}
    local calling = #mine > 0 and math.random() < OWN_LEAST + OWN_SHARE * #mine and draw(ownSpeech(mine), flags, used, answers)
    local speech = wantsSpeech and (named or remark or recalled or calling or own and math.random() < VOICE_SHARE and draw(own, flags, used, answers)
        or draw(source.speech, flags, used, answers)) or nil
    local spoken = speech and FRP.accent(race, FRP.tone(), speech == remark and FRP.framed("say", speech[1])
        or onlyWords and (richer or 0) > 0 and FRP.framed("words", speech[1], richer) or speech[1])

    local function follows(piece) -- a manner that suits the act and the speech
        if not goesWith(act, piece) then return false end
        if not speech then return not (piece.voiced or piece.loud or piece.asks) end
        local exclaims = spoken:find("!") or spoken:find("！", 1, true)
        return not (piece.mute or piece.loud and not exclaims or piece.quiet and exclaims
            or piece.asks and not asks(speech[1]) or FRP.echoes(speech[1], piece[1]))
    end
    local manner = nil
    if flags.alone and (richer or 0) > 0 then used.voice = true end -- some acts done alone are silent ones, or sung
    if wantsManner and (richer or 0) > 0 then manner = manners(source.manners, voice.manners, flags, used, speech and richer or richer + 1, follows)
    elseif wantsManner then manner = draw(source.manners, flags, used, follows, voice.manners) end

    local pieces = { act }
    pieces[#pieces + 1] = manner
    pieces[#pieces + 1] = speech
    return assemble(act, manner, spoken), pieces
end
