local _, FRP = ...

-- Drafts of the journal (docs/design.md 14): what the addon saw happen, told by the character in their own tone
-- (FRP.DRAFTS and FRP.PLACES, from the language packs), on today's page, in pale ink until the player keeps or discards it.
-- None out of character. A draft one has not touched may still change during the day (one more death, one more name); once
-- kept, changed or discarded, it is the player's.
-- entry.draft = { kind, and what it is about, by id: names (of people), full (the whole name of a companion), count (of the deaths), map (region), spot, book, feast, place (of
-- an inn), fact (of the legend), item, notoriety (of the deed), n (of the chapter), skill (of a craft wished for), done (a wish that is
-- over), step, start and named (of a long story, Threads.lua),
-- way (Ways.lua) }. Those written up to 0.3.0 only have kind, names, count and notoriety.

local function texts() return FRP.DRAFTS[FRP.lang] end
-- One text of a list, not one already used this session as long as another is left.
local used = {}
local function any(list)
    local fresh = {}
    for _, text in ipairs(list) do if not used[text] then fresh[#fresh + 1] = text end end
    if #fresh == 0 then
        for _, text in ipairs(list) do used[text] = nil end
        fresh = list
    end
    local text = fresh[math.random(#fresh)]
    used[text] = true
    return text
end

local function write(source, vars)
    vars.me = FRP.filled(FRP.identity().name) or UnitName("player")
    if vars.deed then vars.Deed = FRP.sentence(vars.deed) end
    -- A name may end with a full stop of its own ("Mina Ventura y Cía."): never two.
    return (FRP.renderGesture(source, 2, vars):gsub("([^%.])%.%.%f[^%.]", "%1."))
end

-- A sentence drawn from the moment (FRP.MOMENTS: the rain, the hour, the inn, a feast, the company...), before or after most
-- drafts: the same story is not told twice the same way. Each subject once a day, and none that repeats a word of the draft.
local MOMENT_SHARE, BEFORE_SHARE, FULL_DAY = 0.7, 0.3, 3
local ORDINARY = { morning = true, day = true, evening = true, night = true, metal = true, cloak = true } -- nearly always true: less often
-- ForeverRPCharDB.mentioned[flag] = the day it was told.
-- known: the flags of that moment, when it is not now.
local function withMoment(text, known)
    local mentioned, source = FRP.charTable("mentioned"), FRP.MOMENTS[FRP.lang]
    if not source or math.random() > MOMENT_SHARE then return text end
    local flags, today, page = known or FRP.moment({}), FRP.today(), FRP.todaysPage()
    flags.hot, flags.woods = flags.hot and not flags.evening, flags.woods and flags.outdoors -- the sentences speak of sun and trees
    if not known then flags.group = IsInGroup() end
    flags.fullday = page and #page.entries >= FULL_DAY
    local subjects = {}
    local function add(flag, sentences, times)
        local list = {}
        for _, sentence in ipairs(mentioned[flag] ~= today and sentences or {}) do if not FRP.echoes(text, sentence) then list[#list + 1] = sentence end end
        for _ = 1, #list > 0 and times or 0 do subjects[#subjects + 1] = { flag = flag, list = list } end
    end
    for flag, tones in pairs(source) do
        if flags[flag] then add(flag, tones[FRP.tone()], (ORDINARY[flag] and 1 or 3) + (FRP.favours(flag) and 2 or 0)) end
    end
    for _, own in ipairs(not known and FRP.ownTexts("note") or {}) do add(own[1], own[2], 1) end -- one's way and traits (Traits.lua)
    if #subjects == 0 then return text end
    local subject = subjects[math.random(#subjects)]
    mentioned[subject.flag] = today
    local sentence, space = write(any(subject.list), {}), FRP.space()
    if math.random() < BEFORE_SHARE then return sentence .. space .. text end
    return text .. space .. sentence
end

-- The same with a frame (FRP.framed) half of the time: for what has few texts of its own.
local function varied(kind, text, known)
    if math.random(2) == 1 then return FRP.framed(kind, text) end
    return withMoment(text, known)
end

-- place: the texts that only suit where one has just arrived (FRP.PLACES), told twice as often as the general ones.
local function tell(kind, vars, place)
    local source = place and math.random(3) > 1 and place or texts()[kind]
    local text = write(any(source[FRP.tone()]), vars)
    if kind == "death" or kind == "deaths" then return text end -- told at the return, about another moment and place
    return withMoment(text)
end

local function listed(names)
    if #names == 1 then return names[1] end
    local comma = FRP.grammar().list or ", "
    -- "the skunks, driven out without blood, and the search...": a clause opened by a comma is closed before "and", where the language wants it.
    local close = FRP.grammar().closes and names[#names - 1]:find(",", 1, true) and "," or ""
    return table.concat(names, comma, 1, #names - 1) .. close .. (FRP.grammar()["and"] or comma) .. names[#names]
end

-- topic: the setting of what it tells (Options > Journal).
local TOPICS = { death = "Deaths", travel = "Regions", capital = "Regions", home = "Regions", enemy = "Regions", met = "People", companion = "People",
    chapter = "Chapters", dream_see = "Dreams", dream_learn = "Dreams", dream_land = "Dreams", dream_craft = "Dreams", hearth = "Regions", duel_won = "People", duel_lost = "People", duel_mortal = "People", mourning = "People" }
-- last: the last page of all; after it, in Hardcore, a ghost writes nothing more.
local function wanted(topic, last)
    if not last and UnitIsDeadOrGhost("player") and FRP.hardcore() then return false end
    return texts() and FRP.inCharacter() and FRP.setting("drafts") and FRP.setting("drafts" .. topic)
end

-- Today's draft of a kind that the player has not touched, nor a chapter counted (Chapters.lua).
local function todays(kind)
    local day, told = FRP.todaysPage(), FRP.charTable("chapters").at or 0
    for _, entry in ipairs(day and day.entries or {}) do if entry.draft and entry.draft.kind == kind and entry.at > told then return entry end end
end

-- The page of a deed that ends a long story recalls how it began (Threads.lua).
local function recalled(text, fact)
    local recall = fact and FRP.recallThread(fact)
    return recall and text .. FRP.space() .. recall or text
end

local function draft(kind, vars, moment, about, place)
    if not wanted(TOPICS[kind] or "Deeds") or not texts()[kind] then return end
    about = about or {}
    about.kind = kind
    FRP.addDraft(recalled(tell(kind, vars, place), about.fact), moment or FRP.journalMoment(), about)
end

-- For the turns of a life (Turns.lua). draftOnce: once a day for each kind.
FRP.draft = draft
FRP.drafting = { write = write, any = any, listed = listed, wanted = wanted, texts = texts, withMoment = withMoment } -- for Chapters.lua, Threads.lua, Ways.lua
function FRP.draftOnce(kind, vars, about) if not todays(kind) then draft(kind, vars, nil, about) end end

---------------------------------------------------------------- Deaths: one draft a day

-- What killed one, from the client's own recap of the death, read a moment after it: a cause of FRP.DEATHS and a name, or nothing
-- when it cannot be read. The blows come with the last one first.
local ACCIDENTS = { FALLING = "fall", DROWNING = "drowning", FIRE = "fire", LAVA = "fire", SLIME = "slime", FATIGUE = "fatigue" }
local RECENT = 15 -- seconds before the end
-- What kind of creature it was, as long as the client still sees it: Enum of the game, beast, dragonkin, demon...
local KINDS = { "beast", "dragon", "demon", "elemental", "giant", "undead", "humanoid", [9] = "machine" }
local function kindOf(guid)
    local unit = UnitTokenFromGUID(guid)
    if not unit or FRP.isSecret(unit) then return nil end
    local _, kind = UnitCreatureType(unit)
    return not FRP.isSecret(kind) and KINDS[kind or 0] or nil
end
local lastBlow -- when the last blow told fell: the same one again is the recap of an earlier death
local function causeOfDeath()
    local ok, blows = pcall(function() return C_DeathRecap.GetRecapEvents() end)
    local last = ok and type(blows) == "table" and blows[1]
    if not last then return nil end
    local function read(blow, key) return not FRP.isSecret(blow[key]) and blow[key] or nil end
    local ended = read(last, "timestamp")
    if ended and ended == lastBlow then return nil end
    lastBlow = ended
    local accident = read(last, "environmentalType")
    if accident then return ACCIDENTS[tostring(accident):upper()] end
    local guid, name = read(last, "sourceGUID"), read(last, "sourceName")
    if type(guid) ~= "string" or guid == UnitGUID("player") then return nil end
    if guid:find("^Player") or guid:find("^Pet") then return "player" end
    if not guid:find("^Creature") and not guid:find("^Vehicle") or not FRP.filled(name) then return nil end
    -- A totem, a guardian: "Creature" too, but in the hands of a player (0x100 in the client's flags).
    if math.floor((read(last, "sourceFlags") or 0) / 256) % 2 == 1 then return "player" end
    for i = 2, #blows do
        local other, when = read(blows[i], "sourceGUID"), read(blows[i], "timestamp")
        if type(other) == "string" and other ~= guid and other:find("^Creature") and ended and when and ended - when < RECENT then return "pack", name, kindOf(guid) end
    end
    return "creature", name, kindOf(guid)
end

local fell -- { moment, flags, cause, killer, kind }: when, where and how, until one is back
local function learnCause(death) if not death.cause then death.cause, death.killer, death.kind = causeOfDeath() end end
-- In Hardcore nobody comes back to tell it: another hand writes the last page, at once. A few sentences drawn one by one: the book is
-- found, how its owner died, it is closed.
local function lastPage(death)
    if fell ~= death then return end
    fell = nil
    local source = texts() and texts().last
    if not source or not wanted("Deaths", true) then return end
    local text = FRP.unsaid("last", function(richer)
        local how = write(any(source[death.cause or "unknown"]), { killer = death.killer })
        local parts = { write(any(source.opening), {}), how, write(any(source.closing), {}) }
        local more = richer > 0 and write(any(source.closing), {})
        if more and not FRP.echoes(parts[3], more) then parts[4] = more end -- told already: closed in two sentences
        return table.concat(parts, FRP.space())
    end)
    FRP.addDraft(text, death.moment, { kind = "last" })
end
FRP.on("PLAYER_LOGOUT", function() -- gone before the second had passed
    if not fell or not FRP.hardcore() then return end
    learnCause(fell)
    lastPage(fell)
end)
FRP.on("PLAYER_DEAD", function()
    local flags = FRP.moment({}) -- the rain, the night, the company at that very moment; not the fight nor the mount, which would explain
    flags.afterfight, flags.returned, flags.mounted, flags.group = nil, nil, nil, IsInGroup()
    local death = { moment = FRP.journalMoment(), flags = flags }
    fell = death
    FRP.after(1, function()
        learnCause(death)
        if FRP.hardcore() then lastPage(death) end
    end)
end)
-- One time in two by its kind, when it is known and no other was at it.
local function tellCause(death)
    local source = death.cause and FRP.DEATHS[FRP.lang]
    if not source then return nil end
    local list = source[death.cause == "creature" and death.kind and math.random(2) == 1 and death.kind or death.cause]
    return write(any(list[FRP.tone()]), { killer = death.killer })
end
FRP.onReturn(function()
    if not fell then return end
    local death, before = fell, todays("death")
    fell = nil
    learnCause(death) -- raised at once
    if not wanted("Deaths") then return end
    local moment, how = death.moment, tellCause(death)
    if not before then
        return FRP.addDraft(varied("death", how or tell("death", { place = moment.place }), death.flags), moment, { kind = "death", count = 1 })
    end
    before.draft.count = before.draft.count + 1
    before.at, before.hour, before.place = moment.at, moment.hour, moment.place
    local again = tell("deaths", { place = moment.place })
    FRP.rewriteDraft(before, how and again .. FRP.space() .. FRP.framed("death", how) or again)
end)

---------------------------------------------------------------- Books, plaques, tombs

-- Once each: ForeverRPCharDB.books[id] = the day it was read. Three a day at most: the others may be read again.
local BOOKS_A_DAY = 3
FRP.on("ITEM_TEXT_READY", function()
    local title, page, guid = ItemTextGetItem(), ItemTextGetPage(), UnitGUID("npc")
    if FRP.isSecret(title) or FRP.isSecret(page) or page ~= 1 or not wanted("Books") then return end
    local id, text = FRP.bookFor(not FRP.isSecret(guid) and guid or nil, title, FRP.tone())
    local read, today, n = FRP.charTable("books"), FRP.today(), 0
    if not id or read[id] then return end
    for _, day in pairs(read) do if day == today then n = n + 1 end end
    if n >= BOOKS_A_DAY then return end
    read[id] = today
    FRP.addDraft(varied("book", write(text, { title = title })), FRP.journalMoment(), { kind = "book", book = id })
end)

---------------------------------------------------------------- Regions

-- ForeverRPCharDB.regions[map id] = true: entered with the addon. Those walked through before it are known too, but the
-- client only tells some time after the login.
-- Where one stands after a login or a reload is no news: the first map the client gives, at PLAYER_ENTERING_WORLD or, when
-- it knows none yet, at the ZONE_CHANGED_NEW_AREA that follows. A boat or a portal goes through a loading screen too.
local placed = false
local regionAt = 0 -- when one last entered a new region
local HOMES = { Human = 1453, Dwarf = 1455, Gnome = 1455, NightElf = 1457, Orc = 1454, Troll = 1454, Tauren = 1456, Scourge = 1458 }
local function arrived()
    local map, regions = FRP.currentMap(), FRP.charTable("regions")
    if not map or IsInInstance() then return end
    if not placed then
        placed = true
        if not UnitOnTaxi("player") then -- in flight, one is not there yet
            local info = not regions[map] and C_Map.GetMapInfo(map)
            if info then FRP.dreamOfLand(map, info.name) end -- a wish comes true, even so
            regions[map] = true
        end
    end
    local info = C_Map.GetMapInfo(map)
    if not info or info.mapType ~= Enum.UIMapType.Zone or UnitOnTaxi("player") or regions[map] then return end
    regions[map] = true
    if FRP.dreamOfLand(map, info.name) then
        regionAt = time()
        return
    end
    if FRP.walkedZones()[map] then return end
    local side, mine = FRP.CAPITALS[map], UnitFactionGroup("player")
    local _, race = UnitRace("player")
    local kind = not side and "travel" or HOMES[race] == map and "home" or side ~= mine and FRP.ENEMY.en[mine] and "enemy" or "capital"
    local places = FRP.PLACES[FRP.lang]
    places = places and side and places[kind] or places
    regionAt = time()
    draft(kind, { place = info.name }, nil, { map = map }, places and places[map])
end
FRP.on("PLAYER_ENTERING_WORLD", arrived)
FRP.on("ZONE_CHANGED_NEW_AREA", arrived)

-- A place that has a name (World.lua): twice a day at most, not right after the region itself, nor before one has stayed a
-- moment: one rides through many. ForeverRPCharDB.spots[area id] = the day it was told, or true where one stands after a login.
local SPOTS_A_DAY, STAY, AFTER_REGION = 2, 20, 120
local entered, spotSeen
local stay, ripe = 0, false -- ripe: one has stayed long enough where one is
local function tellSpot()
    local id, spot = FRP.spot()
    if not ripe or not id or InCombatLockdown() then return end -- after the fight, if one is still there
    ripe = false
    local told, today, n = FRP.charTable("spots"), FRP.today(), 0
    for _, day in pairs(told) do if day == today then n = n + 1 end end
    if told[id] or n >= SPOTS_A_DAY or IsInInstance() or UnitOnTaxi("player") or not wanted("Regions") then return end
    told[id] = today
    FRP.addDraft(withMoment(write(FRP.spotText(spot, FRP.tone()), { place = FRP.plain(GetSubZoneText()) })), FRP.journalMoment(), { kind = "spot", spot = id })
end
FRP.on("PLAYER_REGEN_ENABLED", tellSpot)
local function atSpot()
    if not FRP.filled(FRP.plain(GetZoneText())) then return end -- just logged in: the client does not know where yet
    local id = FRP.spot()
    if id == entered and spotSeen then return end
    entered, ripe, stay = id, false, stay + 1
    if not spotSeen then -- where one stands after a login is no news
        spotSeen = true
        if id then FRP.charTable("spots")[id] = FRP.charTable("spots")[id] or true end
    elseif id then
        local this = stay
        FRP.after(math.max(STAY, regionAt + AFTER_REGION - time()), function()
            if stay == this then ripe = true tellSpot() end
        end)
    end
end
-- Nothing is told from the back of a griffon: one looks again once landed, when no zone changes any more.
FRP.on("PLAYER_CONTROL_GAINED", function()
    FRP.after(1, function() -- the client still says one is flying
        if UnitOnTaxi("player") then return end
        arrived()
        entered = nil
        atSpot()
    end)
end)
-- A feast of the calendar, once a year, where people are: in a city or at an inn. ForeverRPCharDB.feasts[flag] = when it was told.
local SEASON = 20 * 86400 -- longer than any feast
local function feast()
    local source = FRP.FEAST_DRAFTS[FRP.lang]
    if not source or not IsResting() or IsInInstance() or not wanted("Regions") then return end
    local told, today = FRP.charTable("feasts"), time()
    for flag in pairs(FRP.feasts()) do
        if source[flag] and today - (told[flag] or 0) > SEASON then
            told[flag] = today
            return FRP.addDraft(write(any(source[flag][FRP.tone()]), { place = FRP.placeName(FRP.plain(GetZoneText())) }), FRP.journalMoment(), { kind = "feast", feast = flag })
        end
    end
end
FRP.on("PLAYER_UPDATE_RESTING", feast)
FRP.on("PLAYER_ENTERING_WORLD", function() FRP.after(10, feast) end)
for _, event in ipairs({ "PLAYER_ENTERING_WORLD", "ZONE_CHANGED", "ZONE_CHANGED_INDOORS", "ZONE_CHANGED_NEW_AREA" }) do FRP.on(event, atSpot) end

---------------------------------------------------------------- People: when gestures went both ways

local gave, got, told = {}, {}, {} -- guid -> true, this session
-- Is there a page already of the day they became a companion? One may have forgotten them since (Encounters.lua): no news a second time.
-- full: with the surname, two may have the same first name; the pages of before 0.6.0 do not tell it.
local function toldCompanion(name, full)
    for _, day in ipairs(FRP.journal()) do
        for _, entry in ipairs(day.entries) do
            local about = entry.draft or entry.about
            if about and about.kind == "companion" and (about.full or (about.names or {})[1]) == (about.full and full or name) then return true end
        end
    end
    return false
end
local function exchanged(guid, name)
    if not (gave[guid] and got[guid]) or told[guid] then return end
    told[guid] = true
    local e = FRP.encounter(guid)
    if not e then return end
    e.close = true
    local full = name
    name = name:match("^(%S+)") or name
    if e.days >= FRP.COMPANION_DAYS then
        if not e.companion and not toldCompanion(name, full) then draft("companion", { names = name }, nil, { names = { name }, full = full }) end
        e.companion = true
        return
    end
    local before = todays("met")
    if not before then return draft("met", { names = name }, nil, { names = { name } }) end
    local names = before.draft.names
    for _, other in ipairs(names) do if other == name then return end end
    names[#names + 1] = name
    FRP.rewriteDraft(before, tell("met_many", { names = listed(names) }))
end
-- token: the game emote, nil for an /e line. A glare or an insult is no acquaintance, nor what is done out of character.
local UNKIND = { hostility = true, rudeness = true, mockery = true }
local function counts(token) return wanted("People") and not UNKIND[FRP.EMOTE_KIND[token] or ""] end
function FRP.gestureGiven(guid, name, token)
    if guid and guid:find("^Player%-") and counts(token) then gave[guid] = true exchanged(guid, name) end
end
function FRP.gestureReceived(guid, name, token)
    if counts(token) then got[guid] = true exchanged(guid, name) end
end

---------------------------------------------------------------- Deeds of the legend, as they happen (Engine.lua)

local TEXTS = { deed = "deed", calling = "deed", craft = "craft", faction = "faction", war = "war" } -- the others are told otherwise, or not at all
-- Small deeds of a day: three at most, kept or not; a greater one takes the place of the least, if one has not touched it.
-- The great ones are always told. ForeverRPCharDB.smallDeeds = { date, n }.
local DEEDS_A_DAY, GREAT = 3, 3
local function leastDeed()
    local day, least = FRP.todaysPage(), nil
    for _, entry in ipairs(day and day.entries or {}) do
        local about = entry.draft
        if about and about.kind == "deed" and (about.notoriety or 1) < GREAT
            and (not least or (about.notoriety or 1) < (least.draft.notoriety or 1)) then least = entry end
    end
    return least
end
-- about: { fact } or { item }. write_: the text, made only if it is told. Returns whether it was.
local function tellDeed(notoriety, about, write_)
    if not wanted("Deeds") then return false end
    about.kind, about.notoriety = "deed", notoriety
    if notoriety < GREAT then
        local count, today = FRP.charTable("smallDeeds"), FRP.today()
        if count.date ~= today then count.date, count.n = today, 0 end
        if count.n >= DEEDS_A_DAY then
            local least, moment = leastDeed(), FRP.journalMoment()
            if not least or notoriety <= (least.draft.notoriety or 1) then return false end
            -- In place: the book may be open on it.
            least.draft, least.at, least.hour, least.place = about, moment.at, moment.hour, moment.place
            FRP.rewriteDraft(least, write_())
            return true
        end
        count.n = count.n + 1
    end
    FRP.addDraft(write_(), FRP.journalMoment(), about)
    return true
end
function FRP.onDeed(fact)
    if fact.cond.max or fact.cond.dishonorable then return end -- hatred earned, innocents killed: not what these texts tell
    local kind = TEXTS[fact.kind]
    if not kind or kind == "deed" and not fact.matter then return end
    if kind == "craft" and FRP.dreamOfCraft(fact) then return end
    -- The summit of a craft, a high rank of war: the texts above are those of one who learns.
    if fact.like then
        local craft = C_SkillInfo.GetSkillLineInfoByID(fact.cond.skill)
        return craft and FRP.filled(craft.name) and draft("summit", { craft = craft.name }, nil, { fact = fact.id }) -- each: it comes but once
    end
    if fact.cond.rank and fact.notoriety >= GREAT then return FRP.draftOnce("command", {}, { fact = fact.id }) end
    if kind ~= "deed" then
        if not todays(kind) then draft(kind, { deed = fact.matter }, nil, { fact = fact.id }) end -- once a day is enough
        return
    end
    tellDeed(fact.notoriety, { fact = fact.id }, function() return recalled(tell(kind, { deed = fact.matter }), fact.id) end)
end
-- A fine or a famous piece worn for the first time (Gear.lua).
function FRP.onGear(texts, item, notoriety)
    return tellDeed(notoriety, { item = item.id }, function() return varied("gear", write(any(texts), { item = item.name })) end)
end

---------------------------------------------------------------- The first page

-- Written once, when the legend is known and as long as the player has written nothing: who one is, what one has done.
-- It opens the first page, before what the addon may already have noted.
function FRP.prologue()
    local char, legend = ForeverRPCharDB, FRP.legend
    if char.prologue or not legend or not FRP.lastSnapshot.complete or FRP.lastSnapshot.answered.stat == false or not wanted("Prologue") then return end
    local moment = FRP.journalMoment()
    if not FRP.filled(moment.place) then return end -- just logged in: the client does not know where yet
    char.prologue = true
    for _, day in ipairs(FRP.journal()) do
        for _, entry in ipairs(day.entries) do if not entry.draft then return end end
    end
    local T, tone = texts(), FRP.tone()
    local parts = { any(T.opening[tone]) }
    local _, race = UnitRace("player")
    if T.people[race] then parts[#parts + 1] = any(T.people[race]) end
    local best, rank -- the craft one knows best
    for skill in pairs(T.trade) do
        local known = FRP.lastSnapshot.skills[skill] or 0
        if known >= FRP.CRAFT_FIRST and known > (rank or 0) then best, rank = skill, known end
    end
    if best then parts[#parts + 1] = any(T.trade[best]) end
    local matters = {}
    for _, entry in ipairs(legend.tellable) do
        if entry.fact.matter and #matters < 3 then matters[#matters + 1] = entry.fact.matter end
    end
    if #matters > 0 then parts[#parts + 1] = any(T.done[tone]) end
    parts[#parts + 1] = any(T.closing[tone])
    FRP.addDraft(write(table.concat(parts, FRP.space()), { deeds = #matters > 0 and listed(matters) or "" }), moment, { kind = "prologue" }, true)
end
FRP.on("ZONE_CHANGED_NEW_AREA", function() FRP.prologue() end)
