local _, FRP = ...

-- Drafts of the journal (docs/conception.md 14): what the addon saw happen, told by the character in their own tone
-- (Memories.lua), on today's page, in pale ink until the player keeps or discards it. None out of character, none in a
-- language that has no texts for them. A draft one has not touched may still change during the day (one more death, one more
-- name); once kept, changed or discarded, it is the player's.
-- entry.draft = { kind, names (of the people met), count }

local function texts() return FRP.DRAFTS and FRP.DRAFTS[FRP.lang] end
local function any(list) return list[math.random(#list)] end

local function write(source, vars)
    vars.moi = FRP.filled(FRP.identity().name) or UnitName("player")
    if vars.affaire then vars.Affaire = FRP.sentence(vars.affaire) end
    return FRP.renderGesture(source, 2, vars)
end

local function listed(names)
    if #names == 1 then return names[1] end
    return table.concat(names, ", ", 1, #names - 1) .. (FRP.grammar()["and"] or ", ") .. names[#names]
end

local function wanted() return texts() and FRP.inCharacter() and FRP.setting("drafts") end

-- Today's draft of a kind that the player has not touched.
local function todays(kind)
    local journal = FRP.journal()
    local day = journal[#journal]
    if not day or not FRP.isToday(day) then return nil end
    for _, entry in ipairs(day.entries) do if entry.draft and entry.draft.kind == kind then return entry end end
end

local function draft(kind, vars, moment, about)
    if not wanted() then return end
    local text = write(any(texts()[kind][FRP.tone()]), vars)
    about = about or {}
    about.kind = about.kind or kind
    FRP.addDraft(text, moment or FRP.journalMoment(), about)
end

---------------------------------------------------------------- Deaths: one draft a day

local fell -- when and where, until one is back
FRP.on("PLAYER_DEAD", function() fell = FRP.journalMoment() end)
for _, event in ipairs({ "PLAYER_ALIVE", "PLAYER_UNGHOST" }) do
    FRP.on(event, function() -- PLAYER_ALIVE also comes when the spirit is released
        if not fell or UnitIsDeadOrGhost("player") then return end
        local moment, before = fell, todays("death")
        fell = nil
        if not before then return draft("death", { lieu = moment.place }, moment, { count = 1 }) end
        if not wanted() then return end
        before.draft.count = before.draft.count + 1
        before.text = write(any(texts().deaths[FRP.tone()]), { lieu = moment.place })
        before.at, before.hour, before.place = moment.at, moment.hour, moment.place
    end)
end

---------------------------------------------------------------- Regions

-- ForeverRPCharDB.regions[map id] = true: known. Those walked through before the addon are, from the start.
local function regions()
    local char = ForeverRPCharDB
    if not char.regions then
        char.regions = {}
        for map in pairs(FRP.walkedZones()) do char.regions[map] = true end
    end
    return char.regions
end
local function arrived()
    local map = FRP.currentMap()
    local info = map and C_Map.GetMapInfo(map)
    if not info or info.mapType ~= Enum.UIMapType.Zone or UnitOnTaxi("player") or regions()[map] then return end
    regions()[map] = true
    local side = FRP.CAPITALS[map]
    draft(not side and "travel" or side == UnitFactionGroup("player") and "capital" or "enemy", { lieu = info.name })
end
FRP.on("ZONE_CHANGED_NEW_AREA", arrived)

---------------------------------------------------------------- People: when gestures went both ways

local gave, got, told = {}, {}, {} -- guid -> true, this session
local function exchanged(guid, name)
    if not (gave[guid] and got[guid]) or told[guid] then return end
    told[guid] = true
    local e = FRP.encounter(guid)
    if not e or not wanted() then return end
    e.spoke = true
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
    before.text = write(any(texts().met_many[FRP.tone()]), { noms = listed(names) })
end
function FRP.gestureGiven(guid, name)
    if guid and guid:find("^Player%-") then gave[guid] = true exchanged(guid, name) end
end
function FRP.gestureReceived(guid, name)
    got[guid] = true
    exchanged(guid, name)
end

---------------------------------------------------------------- Deeds of the legend, as they happen (Engine.lua)

local KINDS = { deed = "deed", calling = "deed", craft = "craft", faction = "faction", war = "war" } -- the others are told otherwise, or not at all
function FRP.onDeed(fact)
    if fact.notoriety < 1 or not KINDS[fact.kind] or KINDS[fact.kind] == "deed" and not fact.matter then return end
    local kind = KINDS[fact.kind]
    if kind ~= "deed" and todays(kind) then return end -- once a day is enough
    draft(kind, { affaire = fact.matter }, nil, { fact = fact.id })
end

---------------------------------------------------------------- The first page

-- Written once, over a blank journal, when the legend is known: who one is, what one has done.
function FRP.prologue()
    local char, legend = ForeverRPCharDB, FRP.legend
    if char.prologue or not legend or not FRP.lastSnapshot.complete or FRP.lastSnapshot.answered.stat == false or not wanted() then return end
    char.prologue = true
    if #FRP.journal() > 0 then return end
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
    FRP.addDraft(write(table.concat(parts, " "), { affaires = #matters > 0 and listed(matters) or "" }), FRP.journalMoment(), { kind = "prologue" })
end
