local _, FRP = ...

-- Drafts of the journal (docs/conception.md 14): what the addon saw happen, told by the character in their own tone
-- (FRP.DRAFTS and FRP.PLACES, from the language packs), on today's page, in pale ink until the player keeps or discards it.
-- None out of character. A draft one has not touched may still change during the day (one more death, one more name); once
-- kept, changed or discarded, it is the player's.
-- entry.draft = { kind, names (of the people met), count (of the deaths), notoriety (of the deed) }

local function texts() return FRP.DRAFTS and FRP.DRAFTS[FRP.lang] end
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
    vars.moi = FRP.filled(FRP.identity().name) or UnitName("player")
    if vars.affaire then vars.Affaire = FRP.sentence(vars.affaire) end
    return FRP.renderGesture(source, 2, vars)
end

-- place: the texts that only suit where one has just arrived (FRP.PLACES), told twice as often as the general ones.
local function tell(kind, vars, place)
    local source = place and math.random(3) > 1 and place or texts()[kind]
    return write(any(source[FRP.tone()]), vars)
end

local function listed(names)
    if #names == 1 then return names[1] end
    local comma = FRP.grammar().list or ", "
    return table.concat(names, comma, 1, #names - 1) .. (FRP.grammar()["and"] or comma) .. names[#names]
end

-- topic: the setting of what it tells (Options > Journal).
local TOPICS = { death = "Deaths", travel = "Regions", capital = "Regions", home = "Regions", enemy = "Regions", spot = "Regions", feast = "Regions", met = "People", companion = "People" }
local function wanted(topic) return texts() and FRP.inCharacter() and FRP.setting("drafts") and FRP.setting("drafts" .. topic) end

-- Today's draft of a kind that the player has not touched.
local function todays(kind)
    local day = FRP.todaysPage()
    for _, entry in ipairs(day and day.entries or {}) do if entry.draft and entry.draft.kind == kind then return entry end end
end

local function draft(kind, vars, moment, about, place)
    if not wanted(TOPICS[kind] or "Deeds") then return end
    about = about or {}
    about.kind = kind
    FRP.addDraft(tell(kind, vars, place), moment or FRP.journalMoment(), about)
end

---------------------------------------------------------------- Deaths: one draft a day

local fell -- when and where, until one is back
FRP.on("PLAYER_DEAD", function() fell = FRP.journalMoment() end)
FRP.onReturn(function()
    if not fell then return end
    local moment, before = fell, todays("death")
    fell = nil
    if not before then return draft("death", { lieu = moment.place }, moment, { count = 1 }) end
    if not wanted("Deaths") then return end
    before.draft.count = before.draft.count + 1
    before.at, before.hour, before.place = moment.at, moment.hour, moment.place
    FRP.rewriteDraft(before, tell("deaths", { lieu = moment.place }))
end)

---------------------------------------------------------------- Regions

-- ForeverRPCharDB.regions[map id] = true: entered with the addon. Those walked through before it are known too, but the
-- client only tells some time after the login.
-- Where one stands after a login or a reload is no news: the first map the client gives, at PLAYER_ENTERING_WORLD or, when
-- it knows none yet, at the ZONE_CHANGED_NEW_AREA that follows. A boat or a portal goes through a loading screen too.
local placed = false
local HOMES = { Human = 1453, Dwarf = 1455, Gnome = 1455, NightElf = 1457, Orc = 1454, Troll = 1454, Tauren = 1456, Scourge = 1458 }
local function arrived()
    local map, regions = FRP.currentMap(), FRP.charTable("regions")
    if not map or IsInInstance() then return end
    if not placed then placed, regions[map] = true, true end
    local info = C_Map.GetMapInfo(map)
    if not info or info.mapType ~= Enum.UIMapType.Zone or UnitOnTaxi("player") or regions[map] then return end
    regions[map] = true
    if FRP.walkedZones()[map] then return end
    local side, mine = FRP.CAPITALS[map], UnitFactionGroup("player")
    local _, race = UnitRace("player")
    local kind = not side and "travel" or HOMES[race] == map and "home" or side ~= mine and FRP.ENEMY.en[mine] and "enemy" or "capital"
    local places = FRP.PLACES[FRP.lang]
    places = places and side and places[kind] or places
    draft(kind, { lieu = info.name }, nil, nil, places and places[map])
end
FRP.on("PLAYER_ENTERING_WORLD", arrived)
FRP.on("ZONE_CHANGED_NEW_AREA", arrived)

-- A place that has a name (World.lua): twice a day at most, not right after the region itself, nor before one has stayed a
-- moment: one rides through many. ForeverRPCharDB.spots[area id] = true once told, or where one stands after a login.
local SPOTS_A_DAY, STAY, AFTER_REGION = 2, 20, 120
local entered, spotSeen
local function toldLately(kinds)
    local day = FRP.todaysPage()
    local n, last = 0, 0
    for _, entry in ipairs(day and day.entries or {}) do
        if entry.draft and kinds[entry.draft.kind] then n, last = n + 1, math.max(last, entry.at or 0) end
    end
    return n, last
end
local function stayed()
    local id, spot = FRP.spot()
    if not id or id ~= entered or FRP.charTable("spots")[id] or IsInInstance() or UnitOnTaxi("player") or InCombatLockdown() then return end
    if toldLately({ spot = true }) >= SPOTS_A_DAY or not wanted("Regions") then return end
    local _, region = toldLately({ travel = true, capital = true, home = true, enemy = true })
    if time() - region < AFTER_REGION then return end
    FRP.charTable("spots")[id] = true
    FRP.addDraft(write(FRP.spotText(spot, FRP.tone()), { lieu = FRP.plain(GetSubZoneText()) }), FRP.journalMoment(), { kind = "spot" })
end
local function atSpot()
    local id = FRP.spot()
    if id == entered and spotSeen then return end
    entered = id
    if not spotSeen then -- where one stands after a login is no news
        spotSeen = true
        if id then FRP.charTable("spots")[id] = true end
    elseif id then C_Timer.After(STAY, stayed) end
end
-- A feast of the calendar, once a year, where people are: in a city or at an inn. ForeverRPCharDB.feasts[flag] = when it was told.
local SEASON = 20 * 86400 -- longer than any feast
local function feast()
    local source = FRP.FEAST_DRAFTS[FRP.lang]
    if not source or not IsResting() or IsInInstance() or not wanted("Regions") then return end
    local told, today = FRP.charTable("feasts"), time()
    for flag in pairs(FRP.feasts()) do
        if source[flag] and today - (told[flag] or 0) > SEASON then
            told[flag] = today
            return FRP.addDraft(write(any(source[flag][FRP.tone()]), { lieu = FRP.plain(GetZoneText()) }), FRP.journalMoment(), { kind = "feast" })
        end
    end
end
FRP.on("PLAYER_UPDATE_RESTING", feast)
FRP.on("PLAYER_ENTERING_WORLD", function() C_Timer.After(10, feast) end)
for _, event in ipairs({ "PLAYER_ENTERING_WORLD", "ZONE_CHANGED", "ZONE_CHANGED_INDOORS", "ZONE_CHANGED_NEW_AREA" }) do FRP.on(event, atSpot) end

---------------------------------------------------------------- People: when gestures went both ways

local gave, got, told = {}, {}, {} -- guid -> true, this session
local function exchanged(guid, name)
    if not (gave[guid] and got[guid]) or told[guid] then return end
    told[guid] = true
    local e = FRP.encounter(guid)
    if not e then return end
    name = name:match("^(%S+)") or name
    if e.days >= FRP.COMPANION_DAYS then
        if not e.companion then draft("companion", { noms = name }) end
        e.companion = true
        return
    end
    local before = todays("met")
    if not before then return draft("met", { noms = name }, nil, { names = { name } }) end
    local names = before.draft.names
    for _, other in ipairs(names) do if other == name then return end end
    names[#names + 1] = name
    FRP.rewriteDraft(before, tell("met_many", { noms = listed(names) }))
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
-- Small deeds of a day: three at most, the best of them; a greater one takes the place of the least, if one has not touched it.
-- The great ones are always told.
local DEEDS_A_DAY, GREAT = 3, 3
local function smallDeeds()
    local day, n, least = FRP.todaysPage(), 0, nil
    for _, entry in ipairs(day and day.entries or {}) do
        local about = entry.draft
        if about and about.kind == "deed" and (about.notoriety or 1) < GREAT then
            n = n + 1
            if not least or (about.notoriety or 1) < (least.draft.notoriety or 1) then least = entry end
        end
    end
    return n, least
end
function FRP.onDeed(fact)
    if fact.cond.max or fact.cond.dishonorable then return end -- hatred earned, innocents killed: not what these texts tell
    local kind = TEXTS[fact.kind]
    if not kind or kind == "deed" and not fact.matter then return end
    if kind ~= "deed" then
        if not todays(kind) then draft(kind, { affaire = fact.matter }) end -- once a day is enough
        return
    end
    local n, least = smallDeeds()
    if fact.notoriety < GREAT and n >= DEEDS_A_DAY then
        if fact.notoriety <= (least.draft.notoriety or 1) or not wanted("Deeds") then return end
        local unsaved = FRP.journalUnsaved -- a draft is not the player's: nothing to save
        FRP.removeEntry(FRP.todaysPage(), least)
        FRP.journalUnsaved = unsaved
    end
    draft(kind, { affaire = fact.matter }, nil, { notoriety = fact.notoriety })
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
    FRP.addDraft(write(table.concat(parts, FRP.grammar().pairs and "" or " "), { affaires = #matters > 0 and listed(matters) or "" }), moment, { kind = "prologue" }, true)
end
FRP.on("ZONE_CHANGED_NEW_AREA", function() FRP.prologue() end)
