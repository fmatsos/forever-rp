local _, FRP = ...
local L = FRP.L

-- The players met, and what is kept of them: when and where, the groups, the dungeons and the raids gone through together, the
-- battlegrounds where one has crossed them; and their list, for the options.
-- ForeverRPCharDB.encounters[guid] = { name, class, first, firstZone, last, zone, days (0: only crossed in a battleground), met = when it
-- was no longer so, lastDay,
-- close, companion, dead (Drafts.lua, Turns.lua), group, dungeon, raid, battleground = { at, place }: the latest of each,
-- rating (0.5 to 5), note: what the player thinks of them, never sent to anybody }

local function here() return FRP.placeName(FRP.plain(GetZoneText())) end
local searched = setmetatable({}, { __mode = "k" }) -- encounter -> { note, text }: what a search reads, made once (FRP.findPeople)
local function mark(guid, kind, place)
    local e = FRP.encounter(guid)
    if not e then return end
    e[kind] = { at = time(), place = place }
    searched[e] = nil
end

---------------------------------------------------------------- Who one has met

-- Seen for the first time in this session, and nothing said to them yet: one may still introduce oneself.
local strangers = {}
function FRP.isStranger(guid)
    local e = FRP.encounter(guid)
    return strangers[guid] or not e or e.days == 0
end
function FRP.greeted(guid) if guid then strangers[guid] = nil end end

-- passing: only crossed, which makes nobody an acquaintance.
function FRP.meet(guid, name, class, passing)
    if not guid or not name or FRP.isSecret(guid) or FRP.isSecret(name) or guid == UnitGUID("player") then return end
    if not guid:find("^Player%-") then return end -- players only: NPCs greeted are not encounters
    local db, today = ForeverRPCharDB.encounters, FRP.today()
    local zone = here()
    local e = db[guid]
    if name == UNKNOWNOBJECT then -- the client does not know it yet
        if not e then return end
        name = e.name
    end
    local crossed = e ~= nil and e.days == 0
    e = e or { first = time(), firstZone = zone, days = 0 }
    if not passing then
        if e.days == 0 then strangers[guid] = true end
        if crossed then e.met = time() end -- first is when they were crossed
        if e.lastDay ~= today then e.days, e.lastDay = e.days + 1, today end
    end
    e.last, e.name, e.zone = time(), passing and e.name or name, zone
    e.class = class or e.class or FRP.plain((select(2, GetPlayerInfoByGUID(guid))))
    db[guid], searched[e] = e, nil
end

function FRP.encounter(guid)
    if not guid or FRP.isSecret(guid) then return nil end
    return ForeverRPCharDB.encounters[guid]
end

function FRP.meetUnit(unit)
    local target = FRP.unitTarget(unit)
    if target then FRP.meet(target.guid, target.full, target.class) end
end

-- One line for another player's tooltip: when and where you last met (docs/design.md 8).
function FRP.encounterLine(guid, sex)
    local e = FRP.encounter(guid)
    if not e then return nil end
    local days = math.floor((time() - e.last) / 86400)
    local when = days == 0 and L.TODAY or days == 1 and L.YESTERDAY or L.DAYS_AGO:format(days)
    local line = (sex == 3 and L.MET_F or L.MET_M):format(e.zone or "?", when)
    if e.days >= FRP.COMPANION_DAYS then line = (sex == 3 and L.COMPANION_F or L.COMPANION_M) .. " " .. line end
    return line
end

---------------------------------------------------------------- Groups, dungeons, raids

-- In a dungeon or a raid the client may keep secret who the others are. Those of the group are known from before the door, by their place in
-- it ("party1"...), for as long as their number does not change (one replaced by another during the loading screen is not told apart); and read again on the way out. A dungeon is only shared with those who were seen
-- inside, as it begins or in a fight: better nothing than somebody who had stayed in town.
local KINDS = { party = "dungeon", raid = "raid" }
local mates, shape = {}, nil -- unit -> guid; "party5", what the group was when they were read
local inside -- { kind, place, there = { [unit] = true } } of the dungeon one is in
local nameless = false -- somebody's name is not known yet
local function eachMate(fn)
    local raid, count = IsInRaid(), GetNumGroupMembers()
    for i = 1, raid and count or count - 1 do fn((raid and "raid" or "party") .. i) end
end
local function instanceName() return FRP.placeName(FRP.plain((GetInstanceInfo()))) end
local function lookAround()
    if not inside or inside.place ~= instanceName() then return end -- a loading screen ago, one was there
    eachMate(function(unit)
        if FRP.plain(UnitIsVisible(unit)) ~= true then return end
        inside.there[unit] = true
        local e = FRP.encounter(mates[unit])
        if not e then return end
        e.last, e.zone = time(), inside.place
        mark(mates[unit], inside.kind, inside.place)
    end)
end
-- leaving: on the way out of the dungeon. Returns how many could be read, and how many could not.
local function readGroup(leaving)
    local _, instance = IsInInstance()
    if instance == "pvp" or instance == "arena" then
        mates, shape = {}, nil -- one's own group may change meanwhile, unseen
        return 0, 0
    end
    -- Put together by the game, for a battleground one is about to enter or has just left: not one's own.
    if IsInGroup(LE_PARTY_CATEGORY_INSTANCE) and not KINDS[instance] and not (leaving and inside) then return 0, 0 end
    local now, read, hidden = (IsInRaid() and "raid" or "party") .. GetNumGroupMembers(), 0, 0
    if now ~= shape then
        mates, shape = {}, now
        if inside then inside.there = {} end
    end
    nameless = false
    eachMate(function(unit)
        local target = FRP.unitTarget(unit)
        if not target then
            hidden = hidden + 1
            return
        end
        read = read + 1
        nameless = nameless or target.name == UNKNOWNOBJECT
        FRP.meet(target.guid, target.full, target.class)
        local e = FRP.encounter(target.guid)
        if not e then return end
        e.close, mates[unit] = true, target.guid
        mark(target.guid, "group", here())
        if inside and inside.there[unit] then mark(target.guid, inside.kind, inside.place) end
    end)
    if not leaving then lookAround() end
    return read, hidden
end
FRP.on("GROUP_ROSTER_UPDATE", function() readGroup() end)
local readNames = FRP.gathered(1, function() if nameless then readGroup() end end)
FRP.on("UNIT_NAME_UPDATE", function() if nameless then readNames() end end)
for _, event in ipairs({ "PLAYER_REGEN_DISABLED", "PLAYER_REGEN_ENABLED" }) do FRP.on(event, lookAround) end

FRP.on("PLAYER_ENTERING_WORLD", function()
    FRP.after(3, function() -- the client settles after the loading screen
        local _, instance = IsInInstance()
        local kind, left = KINDS[instance], inside
        if kind then inside = { kind = kind, place = instanceName(), there = {} } end
        local read, hidden = readGroup(not kind)
        if not kind then inside = nil end
        if kind or left then FRP.log("group %s %s: %d read, %d hidden", kind and "in" or "out of", kind or left.kind, read, hidden) end
    end)
end)

---------------------------------------------------------------- Battlegrounds

-- Who was there, on either side, is secret until the match is over: read then, on the client's own table of scores.
local logged
local function readScores()
    local _, instance = IsInInstance()
    if instance ~= "pvp" or C_PvP.GetActiveMatchState() ~= Enum.PvPMatchState.Complete then return end
    local read, count = 0, GetNumBattlefieldScores()
    for i = 1, count do
        local score = C_PvP.GetScoreInfo(i)
        if score and not FRP.isSecret(score.guid) and score.guid then
            FRP.meet(score.guid, score.name, score.classToken, true)
            mark(score.guid, "battleground", here())
            read = read + 1
        end
    end
    if count ~= logged then FRP.log("battleground over: %d read of %d", read, count) end -- never seen in play yet
    logged = count
end
local gathered = FRP.gathered(2, readScores)
for _, event in ipairs({ "PVP_MATCH_COMPLETE", "UPDATE_BATTLEFIELD_SCORE" }) do
    if C_EventUtils.IsEventValid(event) then FRP.on(event, gathered) else FRP.log("event unknown: %s", event) end
end
if C_EventUtils.IsEventValid("PVP_MATCH_COMPLETE") then
    FRP.on("PVP_MATCH_COMPLETE", function() -- at once too: one may leave without waiting
        RequestBattlefieldScoreData()
        readScores()
    end)
end

---------------------------------------------------------------- How long they are kept

FRP.KEEP_CHOICES = { 30, 60, 90, 180, 365, 0 } -- days, for the settings keepMet and keepGrouped; 0: always
local AT_MOST = 500
-- Too many: those only crossed in a battleground go first, those one has been in a group with last. Whoever the player has rated,
-- or written about, never goes by itself.
local OWN = 3
local function rank(e) return (e.rating or e.note) and OWN or e.group and 2 or e.days > 0 and 1 or 0 end
-- At login only: one may go through the choices of a setting without losing anybody.
FRP.on("PLAYER_LOGIN", function()
    local db, list = ForeverRPCharDB.encounters, {}
    for guid, e in pairs(db) do
        local days = FRP.setting(e.group and "keepGrouped" or "keepMet")
        if rank(e) < OWN and days > 0 and e.last < time() - days * 86400 then db[guid] = nil else list[#list + 1] = guid end
    end
    table.sort(list, function(a, b)
        local one, other = rank(db[a]), rank(db[b])
        if one ~= other then return one > other end
        return db[a].last > db[b].last
    end)
    for i = AT_MOST + 1, #list do if rank(db[list[i]]) < OWN then db[list[i]] = nil end end
end)

---------------------------------------------------------------- The list

-- "12/21/2026 14:05, Loch Modan"
local function whenWhere(at, place)
    return date((FRP.grammar().date or "%d/%m/%Y") .. " %H:%M", at) .. (FRP.filled(place) and (FRP.grammar().list or ", ") .. place or "")
end
local LATEST = { group = "PEOPLE_GROUP", dungeon = "PEOPLE_DUNGEON", raid = "PEOPLE_RAID", battleground = "PEOPLE_BATTLEGROUND" }
local function described(e)
    local class = LOCALIZED_CLASS_NAMES_MALE[e.class or ""]
    local lines = { (e.name or "?") .. (class and " - " .. class or ""), L.PEOPLE_FIRST:format(whenWhere(e.first, e.firstZone)),
        L.PEOPLE_LAST:format(whenWhere(e.last, e.zone)) }
    for _, kind in ipairs({ "group", "dungeon", "raid", "battleground" }) do
        if e[kind] then lines[#lines + 1] = L[LATEST[kind]]:format(whenWhere(e[kind].at, e[kind].place)) end
    end
    return table.concat(lines, "\n    ")
end

-- What the player thinks of them: a star, "3.5/5", and the note; nil when nothing. For the list and the tooltip.
local STAR = "|TInterface\\TargetingFrame\\UI-RaidTargetingIcon_1:0|t "
function FRP.ratingText(rating) return (tostring(rating):gsub("%.", DECIMAL_SEPERATOR or ".")) .. "/5" end
function FRP.opinionLine(e)
    if not e or not (e.rating or e.note) then return nil end
    return (e.rating and STAR .. FRP.ratingText(e.rating) or "") .. (e.rating and e.note and " - " or "") .. (e.note or "")
end

-- What is known of somebody, on several lines; and the same with the rating and the note.
function FRP.aboutPerson(e)
    local known, opinion = described(e), FRP.opinionLine(e)
    return known, opinion and known .. "\n    " .. opinion or known
end

-- The players met, the latest first, whose name, class, places, dates and note hold all the words of the query: { guid, e }. And how many
-- there are in all.
function FRP.findPeople(query)
    local words, found, all = FRP.searchWords(query), {}, 0
    for guid, e in pairs(ForeverRPCharDB.encounters) do
        all = all + 1
        local known = searched[e]
        if #words > 0 and (not known or known.note ~= e.note) then
            known = { note = e.note, text = FRP.searchable(described(e) .. "\n" .. (e.note or "")) }
            searched[e] = known
        end
        if #words == 0 or FRP.hasWords(known.text, words) then found[#found + 1] = { guid = guid, e = e } end
    end
    table.sort(found, function(a, b) return a.e.last > b.e.last end)
    return found, all
end
-- A stranger again for this character, rated or not. The journal keeps its pages.
function FRP.forgetPerson(guid)
    ForeverRPCharDB.encounters[guid] = nil
    FRP.updateGestures()
end
-- Everybody.
function FRP.forgetPeople()
    ForeverRPCharDB.encounters = {}
    FRP.updateGestures()
end
