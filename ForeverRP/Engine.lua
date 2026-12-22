local _, FRP = ...
local L = FRP.L

-- Legend engine (docs/conception.md 3.2, 5): snapshot of what the game shows, facts that hold, dated history, and the
-- legend as others would read it. Nothing is stored but the history and the player's choices: it is recomputed.

local LANGS = { frFR = "fr", deDE = "de", esES = "es", esMX = "es", ptBR = "pt", ruRU = "ru", koKR = "ko", zhCN = "zh", zhTW = "tw" }
FRP.lang = LANGS[GetLocale()] or "en" -- English and Italian clients (the game has no Italian text)
local K = 6                                     -- axis = tanh(sum / K)
local OLD = 60 * 24 * 3600                      -- a deed older than this is told in the past (rendering rule 6)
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

-- Stable variant (rendering rule 5): the same character always gets the same wording of a fact.
-- Sum of bytes, no bit operators: the game runs Lua 5.1.
function FRP.pick(text, key)
    if type(text) ~= "table" then return text end
    local sum = 0
    for i = 1, #key do sum = sum + key:byte(i) * i end
    return text[sum % #text + 1]
end

-- Facts of the same subject (one faction, one craft, the war...): only the highest tier holds.
local function group(fact)
    local c = fact.cond
    if c.faction then return "f" .. c.faction end
    if c.skill then return "s" .. c.skill end
    if c.honorKills then return "hk" end
    if c.dishonorable then return "dk" end
    return fact.id
end

local factionIDs, skillIDs = {}, {}
FRP.HOME_FACTION_IDS = {}
for _, id in pairs(FRP.HOME_FACTION) do FRP.HOME_FACTION_IDS[id] = true end
for index, fact in ipairs(FRP.CATALOG) do
    fact.index, fact.group = index, group(fact)
    if fact.cond.faction then factionIDs[fact.cond.faction] = true end
    if fact.cond.skill then skillIDs[fact.cond.skill] = true end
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

local missingLogged
function FRP.snapshot()
    local s = {
        factions = {}, skills = {}, quests = {},
        level = UnitLevel("player"), sex = UnitSex("player"), race = select(2, UnitRace("player")),
        faction = UnitFactionGroup("player"), guid = UnitGUID("player"),
        honorKills = GetPVPLifetimeStats() or 0, dishonorable = ForeverRPCharDB.dishonorable or 0,
    }
    local missing = {}
    for id in pairs(factionIDs) do
        s.factions[id] = factionReaction(id)
        if not s.factions[id] then missing[#missing + 1] = id end
    end
    for id in pairs(skillIDs) do s.skills[id] = skillLine(id) end
    local quests = C_QuestLog.GetAllCompletedQuestIDs() or {}
    for _, id in ipairs(quests) do s.quests[id] = true end
    -- Right after login the client may not have sent quests, skills or reputations yet: such a snapshot is
    -- shown but never written into the history, or every fact would get today's date.
    s.complete = C_SkillInfo.GetNumSkillLines() > 0 and (#quests > 0 or (s.level or 1) <= 2)
    for id in pairs(FRP.HOME_FACTION_IDS) do
        if s.factions[id] then s.capitalAnswered = true end
    end
    s.complete = s.complete and s.capitalAnswered == true
    if not missingLogged then -- factions never met, or unknown to this client: told once, to check the ids
        missingLogged = true
        table.sort(missing)
        FRP.log("factions not in the list: %s", table.concat(missing, " "))
    end
    return s
end

local function holds(c, s)
    if c.faction then
        local r = s.factions[c.faction]
        return r ~= nil and r >= (c.min or 1) and r <= (c.max or 8)
    end
    if c.skill then return (s.skills[c.skill] or 0) >= c.min end
    if c.quest then return s.quests[c.quest] == true end
    if c.honorKills then return s.honorKills >= c.honorKills end
    if c.dishonorable then return s.dishonorable >= c.dishonorable end
    return false
end

-- How much renown a character can carry: a newcomer has no epic legend (rendering rule 3).
local function notorietyCap(level)
    if level < 20 then return 2 elseif level < 40 then return 3 end
    return 4
end

---------------------------------------------------------------- Legend

function FRP.compose(s)
    local char = ForeverRPCharDB
    char.facts, char.hidden = char.facts or {}, char.hidden or {}
    -- Highest tier per subject.
    local best = {}
    for _, fact in ipairs(FRP.CATALOG) do
        if holds(fact.cond, s) then
            local current = best[fact.group]
            if not current or fact.notoriety >= current.notoriety then best[fact.group] = fact end
        end
    end
    -- History: facts already true at the first complete snapshot have no date (rendering rule 6). A fact that
    -- stops holding is kept inactive with its date, so that it gets it back if it returns.
    local active = {}
    for _, fact in pairs(best) do active[fact.id] = fact end
    if s.complete then
        local first = not char.legendSince
        for id in pairs(active) do
            local known = char.facts[id]
            if not known then
                char.facts[id] = { since = not first and time() or false, active = true }
                if not first then FRP.log("fact %s", id) end
            elseif not known.active then
                known.active = true
            end
        end
        for id, known in pairs(char.facts) do
            if known.active and not active[id] then
                known.active = false
                FRP.log("fact inactive %s", id)
            end
        end
        char.legendSince = char.legendSince or time()
    end

    local cap, home = notorietyCap(s.level or 1), FRP.HOME_FACTION[s.race or ""]
    local legend = { guid = s.guid, sex = s.sex, all = {}, shown = {}, sumGood = 0, sumLaw = 0, confidence = 0 }
    for id, fact in pairs(active) do
        local notoriety = fact.notoriety
        if fact.homeNotoriety and fact.cond.faction == home then notoriety = fact.homeNotoriety end
        local axes = fact.axes or {}
        legend.sumGood, legend.sumLaw = legend.sumGood + (axes.good or 0), legend.sumLaw + (axes.law or 0)
        legend.confidence = legend.confidence + math.abs(axes.good or 0) + math.abs(axes.law or 0)
        local since = char.facts[id] and char.facts[id].since or false
        local text = FRP.pick(FRP.tr(fact), (s.guid or "") .. id)
        if fact.past and since and time() - since > OLD then text = FRP.tr(fact.past) end
        legend.all[#legend.all + 1] = {
            fact = fact, notoriety = notoriety, capped = notoriety > cap, hidden = char.hidden[fact.group] == true,
            since = since, text = FRP.render(text, s.sex, s.faction),
            epithet = fact.epithet and FRP.render(FRP.tr(fact.epithet), s.sex, s.faction),
        }
    end
    table.sort(legend.all, function(a, b)
        if a.notoriety ~= b.notoriety then return a.notoriety > b.notoriety end
        return a.fact.index < b.fact.index
    end)
    for _, entry in ipairs(legend.all) do
        local tellable = entry.notoriety >= 1 and not entry.capped and not entry.hidden
        if tellable and #legend.shown < MAX_SHOWN then legend.shown[#legend.shown + 1] = entry.text end
        if tellable and not legend.epithet and entry.epithet and entry.notoriety >= 3 then legend.epithet = entry.epithet end
    end

    -- Character: hidden facts still count, the player chooses what is told, not what was done.
    legend.good, legend.law = tanh(legend.sumGood / K), tanh(legend.sumLaw / K)
    local function cell(v) if v >= 0.3 then return 1 elseif v <= -0.3 then return -1 end return 0 end
    local adjective = FRP.CHARACTER[cell(legend.good)][cell(legend.law)]
    if adjective and legend.confidence >= SHOW_CONFIDENCE then
        local strong = legend.confidence >= STRONG_CONFIDENCE and math.max(math.abs(legend.good), math.abs(legend.law)) >= 0.6
        local frame = FRP.tr(FRP.CHARACTER_FRAME)[strong and 2 or 1]
        legend.character = FRP.render(frame:format(FRP.tr(adjective)), s.sex, s.faction)
    end
    if #legend.shown == 0 and not legend.epithet then legend.unknown = FRP.tr(FRP.UNKNOWN_FACE) end
    return legend
end

-- What the "Why?" view shows as the origin of a fact (out of character: game terms and numbers allowed).
function FRP.source(fact, s)
    local c = fact.cond
    if c.faction then
        local reaction, name = factionReaction(c.faction)
        local label = reaction and (s.sex == 3 and _G["FACTION_STANDING_LABEL" .. reaction .. "_FEMALE"]
            or _G["FACTION_STANDING_LABEL" .. reaction]) or "?"
        return ("%s : %s"):format(name or c.faction, label)
    elseif c.skill then
        local rank, name = skillLine(c.skill)
        return ("%s %d"):format(name or c.skill, rank or 0)
    elseif c.quest then
        local title = C_QuestLog.GetTitleForQuestID and C_QuestLog.GetTitleForQuestID(c.quest)
        return ("%s (%d)"):format(title or "?", c.quest)
    elseif c.honorKills then
        return L.SOURCE_HK:format(s.honorKills)
    elseif c.dishonorable then
        return L.SOURCE_DK:format(s.dishonorable)
    end
    return "?"
end

---------------------------------------------------------------- Refresh

local retries = 0
function FRP.refresh()
    if InCombatLockdown() then
        FRP.refreshAfterCombat = true
        return
    end
    FRP.lastSnapshot = FRP.snapshot()
    if FRP.lastSnapshot.complete then
        retries = 0
    elseif retries < 6 then -- data still arriving: look again shortly
        retries = retries + 1
        C_Timer.After(5, FRP.refresh)
    end
    FRP.legend = FRP.compose(FRP.lastSnapshot)
    if FRP.onLegend then FRP.onLegend() end
end

-- Hiding applies to a subject (one faction, one craft...), so a higher tier stays hidden too.
function FRP.setHidden(subject, hidden)
    FRP.charTable("hidden")[subject] = hidden or nil
    if FRP.lastSnapshot then
        FRP.legend = FRP.compose(FRP.lastSnapshot)
        if FRP.onLegend then FRP.onLegend() end
    end
end

local scheduled
function FRP.scheduleRefresh()
    if scheduled then return end
    scheduled = true
    C_Timer.After(2, function()
        scheduled = false
        FRP.refresh()
    end)
end

-- Dishonourable kills: the game only counts them per session, the addon adds up the session's increases.
FRP.on("PLAYER_PVP_KILLS_CHANGED", function()
    local _, dk = GetPVPSessionStats()
    if FRP.sessionDK and dk and dk > FRP.sessionDK then
        ForeverRPCharDB.dishonorable = (ForeverRPCharDB.dishonorable or 0) + dk - FRP.sessionDK
    end
    FRP.sessionDK = dk
end)
FRP.on("PLAYER_ENTERING_WORLD", function()
    if FRP.sessionDK == nil then FRP.sessionDK = select(2, GetPVPSessionStats()) or 0 end
    FRP.scheduleRefresh()
end)
for _, event in ipairs({ "UPDATE_FACTION", "QUEST_TURNED_IN", "SKILL_LINES_CHANGED", "PLAYER_PVP_KILLS_CHANGED", "PLAYER_LEVEL_UP" }) do
    FRP.on(event, FRP.scheduleRefresh)
end
FRP.on("PLAYER_REGEN_ENABLED", function()
    if FRP.refreshAfterCombat then
        FRP.refreshAfterCombat = nil
        FRP.refresh()
    end
end)
