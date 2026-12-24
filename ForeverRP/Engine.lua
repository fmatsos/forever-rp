local _, FRP = ...
local L = FRP.L

-- Legend engine (docs/design.md 3.2, 5): snapshot of what the game shows, facts that hold, dated history, and the
-- legend as others would read it. Nothing is stored but the history and the player's choices: it is recomputed.

FRP.dropUntold() -- the packs are loaded

local K = 6                                     -- axis = tanh(sum / K)
local OLD = 60 * 24 * 3600                      -- a deed older than this is told in the past (rendering rule 6)
-- From this edition of the catalogue on, every quest that holds a story: a kindness among hundreds says little of a character. Together
-- they never make one good on their own (a cell of the character begins at tanh(sum / K) = 0.3).
local ORDINARY, KINDNESS, KINDNESS_MAX = 3, 0.25, 1.5
local SHOW_CONFIDENCE, STRONG_CONFIDENCE = 3, 8 -- evidence needed to tell the character, then to assert it
local MAX_SHOWN = 3

local function tanh(x)
    local e = math.exp(2 * x)
    return (e - 1) / (e + 1)
end

-- Picks the gender form of every "{masculine|feminine}" (sex 3 = female, else masculine).
function FRP.agree(text, sex)
    return (text:gsub("{([^{}|]*)|([^{}|]*)}", sex == 3 and "%2" or "%1"))
end

-- A text of the legend: "{enemy}" filled, then agreement.
function FRP.render(text, sex, faction)
    local enemies = FRP.tr(FRP.ENEMY)
    return FRP.agree(text:gsub("{enemy}", enemies[faction or ""] or enemies.Alliance), sex)
end

-- Sum of bytes, no bit operators: the game runs Lua 5.1.
local function hash(key)
    local sum = 0
    for i = 1, #key do sum = sum + key:byte(i) * i end
    return sum
end
-- Stable variant (rendering rule 5): the same character always gets the same wording of a fact.
function FRP.pick(text, key)
    if type(text) ~= "table" then return text end
    return text[hash(key) % #text + 1]
end

-- What a condition looks at: { faction = id, min, max }, { skill = id, min }, { quest = id }, { stat = id, min } (the
-- game's own statistics), { map = id } (a zone walked through), { zones = n } (how many of them), { city = map id } (entered
-- since the addon), { worn = { item ids } } (one of them is worn), honorKills, dishonorable, rank (of war, 1 to 14); or { any = { condition, ... } }: one deed that several things can prove.
local SOURCES = { "faction", "skill", "quest", "stat", "map", "zones", "city", "worn", "honorKills", "dishonorable", "rank" }
local function sourceOf(c)
    for _, source in ipairs(SOURCES) do if c[source] then return source end end
end
local function each(c, fn) -- every simple condition in a condition
    for _, one in ipairs(c.any or { c }) do fn(one, sourceOf(one)) end
end
local function first(c) return c.any and c.any[1] or c end -- the one that gives its subject and its kind

-- Facts of the same subject (one faction, one craft, the war...): only the highest tier holds. A fact may name its
-- subject; hidden facts are saved under it.
local function group(fact)
    if fact.subject then return fact.subject end
    local c = first(fact.cond)
    if c.faction then return "f" .. c.faction end
    if c.skill then return "s" .. c.skill end
    if c.honorKills then return "hk" end
    if c.dishonorable then return "dk" end
    return fact.id
end
-- Kind of story, so that the three facts told are not all of a kind.
local KINDS = { faction = "faction", skill = "craft", quest = "deed", stat = "deed", map = "travel", zones = "travel", city = "travel", worn = "gear", honorKills = "war", dishonorable = "war", rank = "war" }

local wanted = { faction = {}, skill = {}, stat = {}, map = {} } -- ids the catalogue asks about
local EDITION = 1 -- the latest edition loaded: not every language has the same
local byId = {}
for _, fact in ipairs(FRP.CATALOG) do byId[fact.id] = fact end
for index, fact in ipairs(FRP.CATALOG) do
    if fact.like and byId[fact.like] then fact.epithet = fact.epithet or byId[fact.like].epithet end
    fact.index, fact.group = index, group(fact)
    EDITION = math.max(EDITION, fact.edition or 1)
    fact.kind = fact.kind or KINDS[sourceOf(first(fact.cond))]
    each(fact.cond, function(c, source) if wanted[source] then wanted[source][c[source]] = true end end)
end

---------------------------------------------------------------- Snapshot

-- fn(data) for every row of the player's reputation list, headers the player collapsed collapsed again after.
function FRP.eachListedFaction(fn)
    local R = C_Reputation
    local collapsed = {}
    for i = 1, R.GetNumFactions() do
        local data = R.GetFactionDataByIndex(i)
        if data and data.isHeader and data.isCollapsed then collapsed[data.factionID] = true end
    end
    R.ExpandAllFactionHeaders()
    for i = 1, R.GetNumFactions() do
        local data = R.GetFactionDataByIndex(i)
        if data then fn(data) end
    end
    for i = R.GetNumFactions(), 1, -1 do -- bottom up: collapsing does not move the rows above
        local data = R.GetFactionDataByIndex(i)
        if data and collapsed[data.factionID] then R.CollapseFactionHeader(i) end
    end
end

-- GetFactionDataByID also answers for factions never met, with a default reaction: only the factions of the
-- player's list count. The list is read once per session, and again when a reputation message names a change.
local listed
local function listedFactions()
    if not listed then
        listed = {}
        FRP.eachListedFaction(function(data) listed[data.factionID] = true end)
    end
    return listed
end
FRP.on("CHAT_MSG_COMBAT_FACTION_CHANGE", function() listed = nil end)

local function factionReaction(id)
    if not listedFactions()[id] then return nil end
    local data = C_Reputation.GetFactionDataByID(id)
    if data and data.name and data.name ~= "" and data.reaction and data.reaction > 0 then return data.reaction, data.name end
end

local function skillLine(id)
    local info = C_SkillInfo.GetSkillLineInfoByID(id)
    if info and info.rank and info.rank > 0 then return info.rank, info.name end
end

function FRP.currentMap()
    local id = C_Map.GetBestMapForUnit("player")
    return not FRP.isSecret(id) and id or nil
end

-- Zones walked through: pieces of their map uncovered. One piece proves nothing: some zones show it to everyone.
local WALKED = 3
FRP.CAPITALS = { [1453] = "Alliance", [1455] = "Alliance", [1457] = "Alliance", [1454] = "Horde", [1456] = "Horde", [1458] = "Horde" } -- their maps are never covered
local zones -- map id -> true, read again when a map changes, and as long as there is none: they come after the login
function FRP.walkedZones()
    if zones and next(zones) then return zones end
    zones = {}
    for _, map in ipairs(C_Map.GetMapChildrenInfo(C_Map.GetFallbackWorldMapID(), Enum.UIMapType.Zone, true) or {}) do
        local pieces = C_MapExplorationInfo.GetExploredMapTextures(map.mapID)
        if pieces and #pieces >= WALKED then zones[map.mapID] = true end
    end
    return zones
end
FRP.on("MAP_EXPLORATION_UPDATED", function() zones = nil end)

local function statistic(id) -- "--" until it happens
    local value = GetStatistic(id)
    return not FRP.isSecret(value) and tonumber((tostring(value or ""):gsub("%D", ""))) or 0
end
local QUESTS_DONE = 98 -- the statistic that tells whether the statistics have arrived

-- The highest rank of war ever held, 1 to 14; 0 for none. The client counts from an Enum with older ones below.
local function warRank(top)
    local lowest = Enum.PvPRanks and Enum.PvPRanks.Rank_1
    return lowest and top and not FRP.isSecret(top) and math.max(0, top - lowest + 1) or 0
end

local missingLogged
function FRP.snapshot()
    local kills, top = GetPVPLifetimeStats()
    local s = {
        factions = {}, skills = {}, quests = {}, stats = {}, zones = FRP.walkedZones(), cities = FRP.charTable("cities"), worn = FRP.wornItems(), zoneCount = 0,
        level = UnitLevel("player"), sex = UnitSex("player"), race = select(2, UnitRace("player")),
        faction = UnitFactionGroup("player"), guid = UnitGUID("player"),
        honorKills = not FRP.isSecret(kills) and kills or 0, rank = warRank(top), dishonorable = ForeverRPCharDB.dishonorable or 0,
    }
    local missing = {}
    for id in pairs(wanted.faction) do
        s.factions[id] = factionReaction(id)
        if not s.factions[id] then missing[#missing + 1] = id end
    end
    for id in pairs(wanted.skill) do s.skills[id] = skillLine(id) end
    local quests = C_QuestLog.GetAllCompletedQuestIDs() or {}
    for _, id in ipairs(quests) do s.quests[id] = true end
    for id in pairs(wanted.stat) do s.stats[id] = statistic(id) end
    for _ in pairs(s.zones) do s.zoneCount = s.zoneCount + 1 end
    -- Right after login the client may not have sent quests, skills or reputations yet: such a snapshot is
    -- shown but never written into the history, or every fact would get today's date.
    local capital = false
    for _, id in pairs(FRP.HOME_FACTION) do capital = capital or s.factions[id] ~= nil end
    s.complete = capital and C_SkillInfo.GetNumSkillLines() > 0 and (#quests > 0 or (s.level or 1) <= 2)
    -- The statistics and the maps come on their own: what they prove waits for them.
    local beginner = (s.level or 1) <= 5
    local maps = beginner or s.zoneCount > 0
    -- War: two zeros may be "not told yet". Kills prove that a rank of zero was told with them, never the other way round.
    local ranked = beginner or top ~= nil and not FRP.isSecret(top) and (s.rank > 0 or s.honorKills > 0)
    s.answered = { stat = beginner or statistic(QUESTS_DONE) > 0, map = maps, zones = maps, rank = ranked, honorKills = beginner or s.honorKills > 0 }
    if not missingLogged then -- factions never met, or unknown to this client: told once, to check the ids
        missingLogged = true
        table.sort(missing)
        FRP.log("factions not in the list: %s", table.concat(missing, " "))
    end
    return s
end

local function holds(c, s)
    if c.any then
        for _, one in ipairs(c.any) do if holds(one, s) then return true end end
        return false
    end
    if c.faction then
        local r = s.factions[c.faction]
        return r ~= nil and r >= (c.min or 1) and r <= (c.max or 8)
    end
    if c.skill then return (s.skills[c.skill] or 0) >= c.min end
    if c.quest then return s.quests[c.quest] == true end
    if c.stat then return (s.stats[c.stat] or 0) >= (c.min or 1) end
    if c.map then return s.zones[c.map] == true end
    if c.zones then return s.zoneCount >= c.zones end
    if c.city then return s.cities[c.city] ~= nil and FRP.CAPITALS[c.city] ~= s.faction end -- the enemy's
    if c.worn then
        for _, id in ipairs(c.worn) do if s.worn[id] then return true end end
        return false
    end
    if c.honorKills then return s.honorKills >= c.honorKills end
    if c.dishonorable then return s.dishonorable >= c.dishonorable end
    if c.rank then return s.rank >= c.rank end
    return false
end

-- How much renown a character can carry: a newcomer has no epic legend (rendering rule 3).
local function notorietyCap(level)
    if level < 20 then return 2 elseif level < 40 then return 3 end
    return 4
end

---------------------------------------------------------------- Legend

-- Fact id -> fact, for the highest tier that holds of each subject.
local function activeFacts(s)
    local best, active = {}, {}
    for _, fact in ipairs(FRP.CATALOG) do
        if holds(fact.cond, s) then
            local current = best[fact.group]
            if not current or fact.notoriety >= current.notoriety then best[fact.group] = fact end
        end
    end
    for _, fact in pairs(best) do active[fact.id] = fact end
    return active
end

-- A fact is dated only when it was looked for before and did not hold: not at the first complete snapshot (rendering
-- rule 6), nor when a new version brings it, nor when what proves it has just arrived. char.lookedFor[source]: the
-- latest edition of the catalogue (fact.edition, 1 when absent) looked at with that source answering.
-- A fact that stops holding is kept inactive with its date, so that it gets it back if it returns.
local function lookedFor(fact, seen, s)
    local before, ready = true, true
    each(fact.cond, function(_, source)
        before = before and (seen[source] or 0) >= (fact.edition or 1)
        ready = ready and s.answered[source] ~= false
    end)
    return before, ready
end
-- Returns the ids of the deeds done since.
local function recordHistory(history, active, s)
    local char, done = ForeverRPCharDB, {}
    local seen = char.lookedFor or {}
    if char.legendSince and not char.lookedFor then -- a character known before the second edition
        for _, source in ipairs({ "faction", "skill", "quest", "honorKills", "dishonorable" }) do seen[source] = 1 end
    end
    for id, fact in pairs(active) do
        local before, ready = lookedFor(fact, seen, s)
        if fact.cond.worn then -- as long as it is worn: neither date nor history, the journal has its own page (Gear.lua)
        elseif history[id] then
            history[id].active = true
        elseif ready then
            history[id] = { since = before and time() or false, active = true }
            if before then
                FRP.log("fact %s", id)
                done[id] = true
            end
        end
    end
    for _, source in ipairs(SOURCES) do if s.answered[source] ~= false then seen[source] = EDITION end end
    char.lookedFor = seen
    for id, known in pairs(history) do
        if known.active and not active[id] then
            known.active = false
            FRP.log("fact inactive %s", id)
        end
    end
    char.legendSince = char.legendSince or time()
    return done
end

-- The three facts told: the most renowned, the latest one with a date, then one of another kind, not the same every day:
-- people do not always talk of the same things.
local function choose(tellable)
    local told, taken, kinds = {}, {}, {}
    local function tell(entry)
        if not entry or #told >= MAX_SHOWN then return end
        told[#told + 1], taken[entry], kinds[entry.fact.kind] = entry, true, true
    end
    tell(tellable[1])
    local latest
    for _, entry in ipairs(tellable) do
        if not taken[entry] and entry.since and (not latest or entry.since > latest.since) then latest = entry end
    end
    tell(latest)
    local others = {}
    for _, entry in ipairs(tellable) do if not taken[entry] and not kinds[entry.fact.kind] then others[#others + 1] = entry end end
    tell(others[#others > 0 and math.floor(time() / 86400) % #others + 1 or 1])
    for _, other in ipairs({ true, false }) do -- another kind first, then whatever is left
        for _, entry in ipairs(tellable) do
            if not taken[entry] and not (other and kinds[entry.fact.kind]) then tell(entry) end
        end
    end
    return told
end

-- What is told of the character, when the evidence is enough: "He is said to be...".
local function character(legend, s)
    local function cell(v) if v >= 0.3 then return 1 elseif v <= -0.3 then return -1 end return 0 end
    local adjective = FRP.CHARACTER[cell(legend.good)][cell(legend.law)]
    if not adjective or legend.confidence < SHOW_CONFIDENCE then return nil end
    local strong = legend.confidence >= STRONG_CONFIDENCE and math.max(math.abs(legend.good), math.abs(legend.law)) >= 0.6
    local frame = FRP.tr(FRP.CHARACTER_FRAME)[strong and 2 or 1]
    return FRP.render(frame:format(FRP.tr(adjective)), s.sex, s.faction)
end

-- The name of the piece worn that proves a fact, as the client gives it.
local function pieceName(c, s)
    for _, id in ipairs(c.worn) do if s.worn[id] then return C_Item.GetItemInfo(id) or "?" end end
    return "?"
end

-- The words for a fact: always the same for this character, those of an old story after a while.
local function wording(fact, since, s)
    local text = FRP.pick(FRP.tr(fact), (s.guid or "") .. fact.id)
    if since and time() - since > OLD then
        if fact.past then text = FRP.tr(fact.past)
        elseif fact.kind == "deed" and FRP.grammar().longAgo then text = FRP.grammar().longAgo(text) end
    end
    if fact.cond.worn then text = text:gsub("{item}", function() return pieceName(fact.cond, s) end) end
    return FRP.render(text, s.sex, s.faction)
end

local function compose(s)
    local history, hidden = FRP.charTable("facts"), FRP.charTable("hidden")
    local active = activeFacts(s)
    local done = s.complete and recordHistory(history, active, s) or {}

    local cap, home = notorietyCap(s.level or 1), FRP.HOME_FACTION[s.race or ""]
    local legend = { guid = s.guid, all = {}, shown = {}, confidence = 0, done = {} }
    local good, law, kindness = 0, 0, 0
    for id, fact in pairs(active) do
        local notoriety = fact.notoriety
        if fact.homeNotoriety and fact.cond.faction == home then notoriety = fact.homeNotoriety end
        if done[id] and notoriety >= 1 then legend.done[#legend.done + 1] = fact end -- worth telling, for this character
        local axes = fact.axes or {}
        local toGood, toLaw = axes.good or 0, axes.law or 0
        if (fact.edition or 1) >= ORDINARY and not fact.like and toGood > 0 then kindness, toGood = kindness + toGood * KINDNESS, 0 end
        good, law = good + toGood, law + toLaw
        legend.confidence = legend.confidence + math.abs(toGood) + math.abs(toLaw)
        local since = history[id] and history[id].since or false
        legend.all[#legend.all + 1] = {
            fact = fact, notoriety = notoriety, capped = notoriety > cap, hidden = hidden[fact.group] == true,
            since = since, order = hash((s.guid or "") .. id) % 997, text = wording(fact, since, s),
            epithet = fact.epithet and FRP.render(FRP.tr(fact.epithet), s.sex, s.faction),
        }
    end
    table.sort(legend.all, function(a, b)
        if a.notoriety ~= b.notoriety then return a.notoriety > b.notoriety end
        if a.order ~= b.order then return a.order < b.order end -- of equal renown: an order of the character's own
        return a.fact.index < b.fact.index
    end)
    legend.tellable = {}
    for _, entry in ipairs(legend.all) do
        if entry.notoriety >= 1 and not entry.capped and not entry.hidden then
            legend.tellable[#legend.tellable + 1] = entry
            if not legend.epithet and entry.epithet and entry.notoriety >= 3 then legend.epithet = entry.epithet end
        end
    end
    legend.told = choose(legend.tellable)
    for i, entry in ipairs(legend.told) do legend.shown[i] = entry.text end

    legend.way = FRP.wayEntry(s, hidden.way == true)

    kindness = math.min(kindness, KINDNESS_MAX)
    good, legend.confidence = good + kindness, legend.confidence + kindness
    -- Character: hidden facts still count, the player chooses what is told, not what was done.
    legend.good, legend.law = tanh(good / K), tanh(law / K)
    legend.character = character(legend, s)
    if #legend.shown == 0 and not legend.epithet then legend.unknown = FRP.tr(FRP.UNKNOWN_FACE) end
    return legend
end

-- What the "Why?" view shows as the origin of a fact (out of character: game terms and numbers allowed).
function FRP.source(fact, s)
    local c = fact.cond
    for _, one in ipairs(c.any or {}) do if holds(one, s) then c = one break end end
    if c.faction then
        local reaction, name = factionReaction(c.faction)
        local label = reaction and (s.sex == 3 and _G["FACTION_STANDING_LABEL" .. reaction .. "_FEMALE"]
            or _G["FACTION_STANDING_LABEL" .. reaction]) or "?"
        return (FRP.grammar().label or "%s: %s"):format(name or c.faction, label)
    elseif c.skill then
        local rank, name = skillLine(c.skill)
        return ("%s %d"):format(name or c.skill, rank or 0)
    elseif c.quest then
        local title = C_QuestLog.GetTitleForQuestID and C_QuestLog.GetTitleForQuestID(c.quest)
        return ("%s (%d)"):format(title or "?", c.quest)
    elseif c.stat then
        local _, name = GetAchievementInfo(c.stat)
        return ("%s: %d"):format(name or c.stat, s.stats[c.stat] or 0)
    elseif c.map or c.city then
        local map = C_Map.GetMapInfo(c.map or c.city)
        return map and map.name or "?"
    elseif c.worn then
        return pieceName(c, s)
    elseif c.zones then
        return L.SOURCE_ZONES:format(s.zoneCount)
    elseif c.honorKills then
        return L.SOURCE_HK:format(s.honorKills)
    elseif c.dishonorable then
        return L.SOURCE_DK:format(s.dishonorable)
    elseif c.rank then -- the client's own title
        return _G["PVP_RANK_" .. (Enum.PvPRanks.Rank_1 + s.rank - 1) .. (s.faction == "Alliance" and "_1" or "_0")] or tostring(s.rank)
    end
    return "?"
end

---------------------------------------------------------------- Refresh

local function recompose()
    FRP.legend = compose(FRP.lastSnapshot)
    FRP.onLegend()
    for _, fact in ipairs(FRP.legend.done) do FRP.onDeed(fact) end -- in the tone of that legend
    FRP.prologue()
end

local retries, afterCombat = 0, false
function FRP.refresh()
    if InCombatLockdown() then
        afterCombat = true
        return
    end
    FRP.lastSnapshot = FRP.snapshot()
    if FRP.lastSnapshot.complete then
        retries = 0
    elseif retries < 6 then -- data still arriving: look again shortly
        retries = retries + 1
        listed = nil -- read too early, it may have been empty
        FRP.after(5, FRP.refresh)
    end
    recompose()
end

-- Hiding applies to a subject (one faction, one craft...), so a higher tier stays hidden too.
function FRP.setHidden(subject, hidden)
    FRP.charTable("hidden")[subject] = hidden or nil
    if FRP.lastSnapshot then recompose() end
end

FRP.scheduleRefresh = FRP.gathered(2, FRP.refresh)

-- Dishonourable kills: the game only counts them per session, the addon adds up the session's increases.
local sessionKills
FRP.on("PLAYER_PVP_KILLS_CHANGED", function()
    local _, kills = GetPVPSessionStats()
    if sessionKills and kills and kills > sessionKills then
        ForeverRPCharDB.dishonorable = (ForeverRPCharDB.dishonorable or 0) + kills - sessionKills
    end
    sessionKills = kills
end)
-- A capital entered: kept, the maps do not tell.
FRP.on("ZONE_CHANGED_NEW_AREA", function()
    local map = FRP.currentMap()
    if map and FRP.CAPITALS[map] and not UnitOnTaxi("player") and not FRP.charTable("cities")[map] then
        ForeverRPCharDB.cities[map] = time()
        FRP.scheduleRefresh()
    end
end)
FRP.on("PLAYER_ENTERING_WORLD", function()
    if sessionKills == nil then sessionKills = select(2, GetPVPSessionStats()) or 0 end
    retries = 0
    FRP.scheduleRefresh()
end)
for _, event in ipairs({ "MAP_EXPLORATION_UPDATED", "BOSS_KILL", "UPDATE_FACTION", "QUEST_TURNED_IN", "SKILL_LINES_CHANGED", "PLAYER_PVP_KILLS_CHANGED", "PLAYER_LEVEL_UP" }) do
    FRP.on(event, FRP.scheduleRefresh)
end
FRP.on("PLAYER_REGEN_ENABLED", function()
    if afterCombat then
        afterCombat = false
        FRP.refresh()
    end
end)
