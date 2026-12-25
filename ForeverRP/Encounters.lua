local _, FRP = ...
local L = FRP.L

-- The players met, and what is kept of them: when and where, the groups, the dungeons and the raids gone through together, the
-- battlegrounds where one has crossed them; and their list, for the options.
-- ForeverRPCharDB.encounters[guid] = { name, class, first, firstZone, last, zone, days (0: only crossed in a battleground), lastDay,
-- close, companion, dead (Drafts.lua, Turns.lua), group, dungeon, raid, battleground = { at, place }: the latest of each,
-- rating (0.5 to 5), note: what the player thinks of them, never sent to anybody }

local function here() return FRP.placeName(FRP.plain(GetZoneText())) end
local function mark(guid, kind, place)
    local e = FRP.encounter(guid)
    if e then e[kind] = { at = time(), place = place } end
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
    local e = db[guid] or { first = time(), firstZone = zone, days = 0 }
    if not passing then
        if e.days == 0 then strangers[guid] = true end
        if e.lastDay ~= today then e.days, e.lastDay = e.days + 1, today end
    end
    e.last, e.name, e.zone = time(), name, zone
    e.class = class or e.class or FRP.plain((select(2, GetPlayerInfoByGUID(guid))))
    db[guid] = e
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

-- In a dungeon or a raid the client may keep secret who the others are: those of the group are known from before the door, and read again
-- on the way out, for whoever has joined inside.
local KINDS = { party = "dungeon", raid = "raid" }
local mates, inside = {}, nil -- guid -> true; { kind, place } of the dungeon one is in, or is just out of
local function readGroup()
    local _, instance = IsInInstance()
    if instance == "pvp" or instance == "arena" then return end -- put together by the game: see below
    local raid, count, seen, hidden = IsInRaid(), GetNumGroupMembers(), {}, false
    for i = 1, raid and count or count - 1 do
        local unit = (raid and "raid" or "party") .. i
        local target = FRP.unitTarget(unit)
        if target then
            FRP.meet(target.guid, target.full, target.class)
            local e = FRP.encounter(target.guid)
            if e then
                e.close, seen[target.guid] = true, true
                mark(target.guid, "group", here())
                if inside then mark(target.guid, inside.kind, inside.place) end
            end
        else
            hidden = true
        end
    end
    if hidden then for guid in pairs(mates) do seen[guid] = true end end
    mates = seen
    return hidden
end
FRP.on("GROUP_ROSTER_UPDATE", readGroup)

FRP.on("PLAYER_ENTERING_WORLD", function()
    FRP.after(3, function() -- the client settles after the loading screen
        local _, instance = IsInInstance()
        local kind = KINDS[instance]
        if kind then
            inside = { kind = kind, place = FRP.plain(GetInstanceInfo()) }
            for guid in pairs(mates) do
                local e = FRP.encounter(guid)
                if e then e.last, e.zone = time(), inside.place end
                mark(guid, kind, inside.place)
            end
        end
        if kind or inside then FRP.log("group %s %s: %s", kind and "in" or "out of", inside.kind, readGroup() and "some hidden" or "all read") end
        if not kind then inside = nil end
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
            FRP.meet(score.guid, score.name, nil, true)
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

-- The players met, the latest first, whose name, class, places, dates and note hold all the words of the query: { guid, e, text = what is known of
-- each, on several lines, known = the same without the rating nor the note }. And how many there are in all.
function FRP.findPeople(query)
    local words, found, all = FRP.searchWords(query), {}, 0
    for guid, e in pairs(ForeverRPCharDB.encounters) do
        all = all + 1
        local text = described(e)
        if FRP.hasWords(text .. "\n" .. (e.note or ""), words) then
            local opinion = FRP.opinionLine(e)
            found[#found + 1] = { guid = guid, e = e, known = text, text = opinion and text .. "\n    " .. opinion or text }
        end
    end
    table.sort(found, function(a, b) return a.e.last > b.e.last end)
    return found, all
end
-- A stranger again for this character, rated or not. The journal keeps its pages.
function FRP.forgetPerson(guid)
    ForeverRPCharDB.encounters[guid], mates[guid] = nil, nil
    FRP.updateGestures()
end
-- Everybody.
function FRP.forgetPeople()
    ForeverRPCharDB.encounters, mates = {}, {}
    FRP.updateGestures()
end
