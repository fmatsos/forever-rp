local addonName, FRP = ...
local L = FRP.L

-- Probe of the hypotheses in docs/design.md section 11, in three parts:
-- /frp probe (snapshot + whispers to oneself), passive recorders (always on), /frp click (chat test),
-- /frp simulate (the client's forced-restriction settings stand in for a dungeon or a boss fight).

local APIS = {
    "C_ChatInfo.SendAddonMessage", "C_ChatInfo.RegisterAddonMessagePrefix", "C_ChatInfo.InChatMessagingLockdown",
    "C_ChatInfo.AreOutgoingAddonChatMessagesRestricted", "C_ChatInfo.PerformEmote", "C_ChatInfo.SendChatMessage",
    "C_EncodingUtil.SerializeCBOR", "C_EncodingUtil.DeserializeCBOR", "C_EncodingUtil.CompressString",
    "C_EncodingUtil.DecompressString", "C_EncodingUtil.EncodeBase64", "C_EncodingUtil.DecodeBase64",
    "C_Reputation.GetNumFactions", "C_Reputation.GetFactionDataByIndex", "C_Reputation.GetFactionDataByID",
    "C_Reputation.ExpandAllFactionHeaders", "C_Reputation.CollapseFactionHeader",
    "C_QuestLog.GetAllCompletedQuestIDs", "GetPVPLifetimeStats", "GetPVPSessionStats",
    "C_SkillInfo.GetNumSkillLines", "C_SkillInfo.GetSkillLineInfo", "GetProfessions", "GetProfessionInfo",
    "C_GameRules.IsGameRuleActive", "C_RestrictedActions.IsAddOnRestrictionActive", "RegionalUniqueNamesEnabled",
    "UnitNameUnmodified", "UnitFullName", "UnitSex", "IsTrialAccount", "IsVeteranTrialAccount", "issecretvalue",
    "GetTimePreciseSec", "IsResting", "GetSubZoneText", "GetGameTime", "TooltipDataProcessor.AddTooltipPostCall",
    "Settings.RegisterVerticalLayoutCategory",
    "C_Weather.GetCurrentWeather", "C_Item.GetItemInfoInstant", "GetInventoryItemID", "ShowingHelm", "ShowingCloak",
    "C_MapExplorationInfo.GetExploredMapTextures", "C_Map.GetMapChildrenInfo", "GetStatisticsCategoryList", "GetStatistic",
    "GetSavedInstanceInfo", "GetSavedInstanceEncounterInfo", "UnitIsDeadOrGhost",
    "ItemTextGetItem", "ItemTextGetText", "ItemTextGetPage", "ItemTextHasNextPage", "ItemTextGetCreator", "C_TooltipInfo.GetWorldCursor",
    "C_Map.GetMapLevels", "IsPlayerMoving", "C_Item.GetItemInfo", "C_Item.GetItemCount", "CanInspect", "NotifyInspect", "C_DeathRecap.HasRecapEvents", "C_DeathRecap.GetRecapEvents",
    "C_SpecializationInfo.GetActiveSpecGroup", "C_SpecializationInfo.GetCombatConfigIDForSpecGroup", "C_Traits.GetConfigInfo",
    "C_Traits.GetGroupDisplayInfoByTreeID", "C_Traits.GetGroupCurrencyInfo", "C_Traits.GetConfigIDByTreeID", "C_Traits.GetTreeNodes",
    "C_Traits.GetNodeInfo", "C_MajorFactions.GetCurrentRenownLevel", "GetCategoryList",
}

local SELF_WAIT = 10
local INSPECT_WAIT = 3

local function call(fn, ...)
    if not fn then return "missing" end
    local results = { pcall(fn, ...) }
    if not results[1] then return "error: " .. tostring(results[2]) end
    for i = 2, #results do results[i] = FRP.plain(results[i]) end
    return { unpack(results, 2) }
end

-- Every faction of the player's list with its id, reaction and war state.
local function listFactions()
    local factions = {}
    FRP.eachListedFaction(function(d)
        factions[#factions + 1] = { id = d.factionID, name = d.name, header = d.isHeader or nil,
            reaction = d.reaction, standing = d.currentStanding, atWar = d.atWarWith or nil,
            canWar = d.canToggleAtWar or nil, child = d.isChild or nil }
    end)
    return factions
end

local function listSkills()
    local skills = {}
    for i = 1, C_SkillInfo.GetNumSkillLines() do
        skills[#skills + 1] = C_SkillInfo.GetSkillLineInfo(i)
    end
    return skills
end

local function restrictions()
    local states = {}
    for name, value in pairs(Enum.AddOnRestrictionType or {}) do
        states[name] = call(C_RestrictedActions.IsAddOnRestrictionActive, value)
    end
    return states
end

-- What gestures and legend also draw on, or could (docs/design.md 13): gear worn, weather, health, maps uncovered,
-- the game's statistics, instances.
local SLOTS = { head = 1, shoulder = 3, chest = 5, hands = 10, back = 15, mainHand = 16, offHand = 17, ranged = 18 }
local MAX_STATISTICS = 1500

local function listGear()
    local gear = { helmShown = call(ShowingHelm), cloakShown = call(ShowingCloak), sheath = call(GetSheathState) }
    for name, slot in pairs(SLOTS) do
        local item = GetInventoryItemID("player", slot)
        gear[name] = item and call(C_Item.GetItemInfoInstant, item) or false
    end
    return gear
end

-- Zones of the world map, with the number of pieces of map uncovered: also those seen before the addon. levels: of its creatures, if the
-- client tells them.
local function listMaps()
    local maps = {}
    for _, map in ipairs(C_Map.GetMapChildrenInfo(C_Map.GetFallbackWorldMapID(), nil, true) or {}) do
        local pieces = C_MapExplorationInfo.GetExploredMapTextures(map.mapID)
        maps[#maps + 1] = { id = map.mapID, name = map.name, type = map.mapType, uncovered = pieces and #pieces or 0,
            levels = call(C_Map.GetMapLevels, map.mapID) }
    end
    return maps
end

-- Every statistic with its value: does the client count dungeon bosses, deaths...?
local function listStatistics()
    local list = {}
    for _, category in ipairs(GetStatisticsCategoryList()) do
        for i = 1, GetCategoryNumAchievements(category) do
            local id, name = GetAchievementInfo(category, i)
            if id and #list < MAX_STATISTICS then
                list[#list + 1] = { id = id, name = name, category = category, value = FRP.plain((GetStatistic(id))) }
            end
        end
    end
    return list
end

local function listOr(fn) -- a list, or why there is none
    local ok, result = pcall(fn)
    return ok and result or ("error: " .. tostring(result))
end

-- Talents: the points in each of the three trees of the class, for each of the two sets. Legacy (Blizzard_LegacySystem): the ranks bought
-- in its three trees, and the challenges met. To be played on two characters of one account: what is the character's, what is the account's?
local function listTalents()
    local sets = { active = call(C_SpecializationInfo.GetActiveSpecGroup) }
    for set = 1, 2 do sets[set] = listOr(function()
        local config = C_SpecializationInfo.GetCombatConfigIDForSpecGroup(set)
        local info = config and C_Traits.GetConfigInfo(config)
        local trees = {}
        for _, tree in ipairs(info and info.treeIDs or {}) do
            local groups, points = {}, {}
            local shown = C_Traits.GetGroupDisplayInfoByTreeID(tree)
            for i, group in ipairs(shown) do groups[i] = group.groupID end
            for _, group in ipairs(C_Traits.GetGroupCurrencyInfo(config, groups)) do
                points[group.traitNodeGroupID] = group.currencyInfos[1] and FRP.plain(group.currencyInfos[1].spent)
            end
            for _, group in ipairs(shown) do
                trees[#trees + 1] = { tree = tree, group = group.groupID, skill = group.skillLineID, order = group.orderIndex, name = group.displayName,
                    spent = points[group.groupID] }
            end
        end
        return trees
    end) end
    return sets
end
local function listLegacy()
    local ids = Constants.LegacyConsts
    local legacy = { renown = call(C_MajorFactions.GetCurrentRenownLevel, ids.LEGACY_REWARD_TRACK_FACTION_ID), nodes = {} }
    for _, tree in ipairs({ ids.LEGACY_TREE_PROFESSIONS_ID, ids.LEGACY_TREE_ADVENTURE_ID, ids.LEGACY_TREE_PROGRESSION_ID }) do
        local config = C_Traits.GetConfigIDByTreeID(tree)
        for _, node in ipairs(config and C_Traits.GetTreeNodes(tree) or {}) do
            local info = C_Traits.GetNodeInfo(config, node)
            if info and (info.activeRank or 0) > 0 then legacy.nodes[node] = info.activeRank end
        end
    end
    return legacy
end
local function listChallenges() -- those met: by this character (mine) or by another of the account, whose name is not kept
    local met = {}
    for _, category in ipairs(GetCategoryList()) do
        for i = 1, GetCategoryNumAchievements(category) do
            local id, name, _, completed, _, _, _, _, _, _, _, _, mine = GetAchievementInfo(category, i)
            if id and completed then met[#met + 1] = { id = id, name = name, category = category, mine = mine } end
        end
    end
    return met
end

local function listInstances()
    local list = {}
    for i = 1, GetNumSavedInstances() do list[i] = call(GetSavedInstanceInfo, i) end
    return list
end

local function health()
    local now = UnitHealth("player")
    return { secret = FRP.isSecret(now), value = FRP.plain(now), max = FRP.plain(UnitHealthMax("player")),
        dead = FRP.plain(UnitIsDeadOrGhost("player")) }
end

-- Every item worn by a unit, with what the client says of it: the famous ones could be told. Another player's come back
-- empty until the game has inspected them.
local function listWorn(unit)
    local worn = {}
    for slot = 1, 19 do
        local id = GetInventoryItemID(unit, slot)
        if FRP.isSecret(id) then worn[slot] = FRP.plain(id)
        elseif id then
            local name, _, quality = C_Item.GetItemInfo(id)
            worn[slot] = { id = id, name = FRP.plain(name), quality = FRP.plain(quality) }
        end
    end
    return worn
end

FRP.commands.probe = function()
    local rules = {}
    for _, name in ipairs({ "HardcoreRuleset", "PvPRuleset", "RPRuleset" }) do
        local value = Enum.GameRule and Enum.GameRule[name]
        rules[name] = value and call(C_GameRules.IsGameRuleActive, value) or "missing"
    end
    local p = {
        date = FRP.now(),
        version = FRP.version,
        build = { GetBuildInfo() },
        locale = GetLocale(),
        realm = { GetRealmName(), GetNormalizedRealmName() },
        regionalNames = call(RegionalUniqueNamesEnabled),
        names = { unmodified = call(UnitNameUnmodified, "player"), name = call(UnitName, "player"),
            full = call(UnitFullName, "player"), joined = FRP.fullName("player") },
        guid = FRP.plain(UnitGUID("player")),
        sex = UnitSex("player"), race = { UnitRace("player") }, faction = { UnitFactionGroup("player") },
        level = UnitLevel("player"),
        rulesets = rules,
        trial = call(IsTrialAccount), veteranTrial = call(IsVeteranTrialAccount),
        outgoingRestricted = call(C_ChatInfo.AreOutgoingAddonChatMessagesRestricted),
        lockdown = C_ChatInfo.InChatMessagingLockdown(),
        restrictions = restrictions(),
        prefix = FRP.prefixResult,
        guild = IsInGuild(), group = IsInGroup(),
        pvpLifetime = call(GetPVPLifetimeStats), pvpSession = call(GetPVPSessionStats),
        professions = call(GetProfessions),
        apis = {},
        gear = listOr(listGear), weather = call(C_Weather and C_Weather.GetCurrentWeather), health = listOr(health),
        maps = listOr(listMaps), statistics = listOr(listStatistics), instances = listOr(listInstances),
        talents = listOr(listTalents), legacy = listOr(listLegacy), challenges = listOr(listChallenges),
    }
    p.worn = listOr(function() return listWorn("player") end)
    if UnitExists("target") and FRP.plain(UnitIsPlayer("target")) == true then
        local other = { canInspect = call(CanInspect, "target"), before = listOr(function() return listWorn("target") end) }
        p.other = other
        if other.canInspect[1] == true and not InCombatLockdown() then
            other.asked = call(NotifyInspect, "target")
            FRP.after(INSPECT_WAIT, function()
                other.after = UnitExists("target") and listOr(function() return listWorn("target") end) or false
            end)
        end
    end
    p.factions, p.skills = listOr(listFactions), listOr(listSkills)
    local okQ, quests = pcall(C_QuestLog.GetAllCompletedQuestIDs)
    p.questCount = okQ and #quests or ("error: " .. tostring(quests))
    ForeverRPCharDB.completedQuests = okQ and quests or nil -- per character, can be long

    local present = 0
    for _, path in ipairs(APIS) do
        p.apis[path] = FRP.resolve(path) ~= nil
        if p.apis[path] then present = present + 1 end
    end

    -- Addon messages to oneself, by first name and by full name; plus group, guild and yell when they apply.
    -- The answers (PONG) land in FRP.pending, copied into the probe after SELF_WAIT seconds.
    p.pings = {}
    local first = UnitName("player")
    local targets = { { "WHISPER", FRP.fullName("player") } }
    if first and not FRP.isSecret(first) and first ~= FRP.fullName("player") then targets[#targets + 1] = { "WHISPER", first } end
    targets[#targets + 1] = { "YELL" }
    if IsInGroup() then targets[#targets + 1] = { "PARTY" } end
    if IsInGuild() then targets[#targets + 1] = { "GUILD" } end
    for _, t in ipairs(targets) do
        local id, result = FRP.ping(t[1], t[2])
        p.pings[id] = { channel = t[1], target = t[2], result = result }
    end
    ForeverRPDB.probe, ForeverRPCharDB.probe = nil, p -- the character's: two of one account are compared
    FRP.after(SELF_WAIT, function()
        for id, ping in pairs(p.pings) do ping.answers = FRP.pending[id] and FRP.pending[id].answers or false end
        FRP.log("probe pings collected")
    end)
    FRP.log("probe: %d/%d APIs", present, #APIS)
    FRP.print(L.PROBE_DONE, present, #APIS)
    FRP.print(L.PROBE_WAIT, SELF_WAIT)
end

---------------------------------------------------------------- Passive recorders

local function place()
    local name, instanceType, difficulty, _, _, _, _, instanceID = GetInstanceInfo()
    return { zone = FRP.plain(GetZoneText()), instance = FRP.plain(name), type = instanceType, difficulty = difficulty,
        instanceID = instanceID, lockdown = C_ChatInfo.InChatMessagingLockdown(), combat = InCombatLockdown() }
end

FRP.on("ADDON_RESTRICTION_STATE_CHANGED", function(_, kind, state)
    local record = place()
    record.at, record.kind, record.state = FRP.now(), kind, state
    FRP.keep("restrictions", record, 50)
end)
for _, event in ipairs({ "PLAYER_ENTERING_WORLD", "ZONE_CHANGED_NEW_AREA" }) do
    FRP.on(event, function()
        FRP.after(3, function() -- the lockdown state settles after the loading screen
            local record = place()
            record.at, record.event = FRP.now(), event
            FRP.keep("restrictions", record, 50)
        end)
    end)
end

-- Weather, bosses, death. An event this client does not know would be an error.
local function watch(event, read)
    if not C_EventUtils.IsEventValid(event) then return FRP.log("event unknown: %s", event) end
    FRP.on(event, function(_, ...)
        local record = place()
        record.at, record.event, record.data = FRP.now(), event, read(...)
        FRP.keep("world", record, 100)
    end)
end
-- A page of a book, a letter or a sign: its title, and what it is (UnitGUID("npc") may name the object, the tooltip under the
-- cursor too). Only the start of the text is kept.
local function book()
    local text = ItemTextGetText()
    local plain = FRP.plain(text)
    return { item = call(ItemTextGetItem), page = call(ItemTextGetPage), more = call(ItemTextHasNextPage),
        creator = call(ItemTextGetCreator), material = call(ItemTextGetMaterial), secret = FRP.isSecret(text),
        length = type(plain) == "string" and #plain or 0, start = type(plain) == "string" and plain:sub(1, 80) or nil,
        guid = call(UnitGUID, "npc"), cursor = listOr(function()
            local tip = C_TooltipInfo.GetWorldCursor()
            return tip and { type = FRP.plain(tip.type), id = FRP.plain(tip.id), guid = FRP.plain(tip.guid) } or false
        end) }
end
-- What killed one: the last blows of the client's death recap, each field as it comes. Never the name of a player.
local RECAP_WAIT, BLOWS = 1, 5
local function recap()
    local record = place()
    record.at, record.event = FRP.now(), "recap"
    FRP.after(RECAP_WAIT, function() -- the client gathers it after the death
        record.data = listOr(function()
            local blows = {}
            for i, blow in ipairs(C_DeathRecap.GetRecapEvents()) do
                if i > BLOWS then break end
                local kept = {}
                for key, value in pairs(blow) do
                    value = FRP.plain(value)
                    kept[key] = type(value) == "table" and "table" or value
                end
                -- A name is only kept for a creature of the world; else, whether there was one.
                if not (type(kept.sourceGUID) == "string" and kept.sourceGUID:find("^Creature")) and kept.sourceName ~= "<secret>" then
                    kept.sourceName, kept.sourceGUID = kept.sourceName ~= nil, nil
                end
                blows[i] = kept
            end
            return blows
        end)
        FRP.keep("world", record, 100)
    end)
end
FRP.on("ADDON_LOADED", function(_, name)
    if name ~= addonName then return end
    local function weather() return call(C_Weather and C_Weather.GetCurrentWeather) end
    for _, event in ipairs({ "WEATHER_CHANGED", "ZONE_CHANGED_NEW_AREA" }) do watch(event, weather) end
    local function values(...)
        local list = { ... }
        for i = 1, #list do list[i] = type(list[i]) ~= "table" and FRP.plain(list[i]) or "table" end
        return list
    end
    for _, event in ipairs({ "ENCOUNTER_START", "ENCOUNTER_END", "BOSS_KILL" }) do watch(event, values) end
    FRP.on("PLAYER_DEAD", recap)
    watch("ITEM_TEXT_READY", book)
    watch("PLAYER_EQUIPMENT_CHANGED", function(slot) return { slot = slot, item = FRP.plain((GetInventoryItemID("player", slot))) } end)
    for _, event in ipairs({ "PLAYER_DEAD", "PLAYER_ALIVE", "PLAYER_UNGHOST" }) do watch(event, health) end
end)

-- Standing still, for the gestures one makes alone: how long each halt lasts, and whether the client agrees that one no longer moves
-- (a jump or a turn may count as a move). The last halts, kept apart from the other records.
local HALT = 5
local halt
FRP.on("PLAYER_STOPPED_MOVING", function()
    local this = { at = FRP.now(), from = GetTime(), moving = call(IsPlayerMoving), mounted = IsMounted(), combat = InCombatLockdown() }
    halt = this
    FRP.after(HALT, function() if halt == this then this.movingLater = call(IsPlayerMoving) end end)
end)
local function moved()
    if not halt then return end
    halt.lasted, halt.from = GetTime() - halt.from, nil
    if halt.lasted >= 1 then FRP.keep("stillness", halt, 30) end
    halt = nil
end
FRP.on("PLAYER_STARTED_MOVING", moved)
FRP.on("PLAYER_LOGOUT", moved)

-- A merchant, once a session: who, and did they speak before showing their goods?
local spoke, words, merchants = false, 0, {}
FRP.on("GOSSIP_SHOW", function() spoke, words = true, words + 1 end)
FRP.on("GOSSIP_CLOSED", function() -- the goods may come after
    local these = words
    FRP.after(1, function() if words == these then spoke = false end end)
end)
FRP.on("MERCHANT_SHOW", function()
    local guid = UnitGUID("npc")
    local id = FRP.isSecret(guid) and "secret" or guid and (FRP.creatureId(guid) or guid:match("^%a+")) or "none"
    if merchants[id] then return end
    merchants[id] = true
    local record = place()
    record.at, record.event, record.data = FRP.now(), "MERCHANT_SHOW", { npc = id, spoke = spoke }
    FRP.keep("world", record, 100)
end)

-- A quest handed in (Threads.lua): is the one who takes it still there to be named, and is it already counted among those done?
for _, event in ipairs({ "QUEST_COMPLETE", "QUEST_TURNED_IN" }) do
    FRP.on(event, function(_, quest)
        local guid, name, done = UnitGUID("npc"), UnitName("npc"), false
        quest = quest or GetQuestID() -- QUEST_COMPLETE does not say
        for _, id in ipairs(C_QuestLog.GetAllCompletedQuestIDs() or {}) do done = done or id == quest end
        FRP.keep("handed", { at = FRP.now(), event = event, quest = quest, done = done, named = not FRP.isSecret(name) and FRP.filled(name) ~= nil,
            npc = FRP.isSecret(guid) and "secret" or guid and (FRP.creatureId(guid) or guid:match("^%a+")) or "none" }, 40)
    end)
end

-- After a login: how soon does the client tell the talents and the rank of war? Zeros told first would pass for an answer.
FRP.on("PLAYER_ENTERING_WORLD", function(_, login, reload)
    if not login and not reload then return end
    for _, wait in ipairs({ 0, 3, 10 }) do
        FRP.after(wait, function()
            FRP.keep("arrivals", { at = FRP.now(), after = wait, login = login, level = UnitLevel("player"), talents = listOr(listTalents), pvp = call(GetPVPLifetimeStats) }, 12)
        end)
    end
end)

-- Are other players' GUID, name and sex secret? Counted per context ("party", "none/combat"...).
local function sampleUnit(unit)
    local isPlayer = UnitIsPlayer(unit)
    local _, instanceType = GetInstanceInfo()
    local context = tostring(instanceType) .. (InCombatLockdown() and "/combat" or "")
    local stats = ForeverRPDB.targets[context] or { seen = 0, guid = 0, name = 0, sex = 0, isPlayer = 0 }
    ForeverRPDB.targets[context] = stats
    if FRP.isSecret(isPlayer) then stats.isPlayer = stats.isPlayer + 1 return end
    if not isPlayer or UnitIsUnit(unit, "player") then return end
    stats.seen = stats.seen + 1
    local guid, name, sex = UnitGUID(unit), UnitName(unit), UnitSex(unit)
    if FRP.isSecret(guid) then stats.guid = stats.guid + 1 end
    if FRP.isSecret(name) then stats.name = stats.name + 1 end
    if FRP.isSecret(sex) then stats.sex = stats.sex + 1 end
    if not stats.example and not FRP.isSecret(name) then
        stats.example = { name = { UnitNameUnmodified(unit) }, joined = FRP.fullName(unit), guid = FRP.plain(guid) }
    end
end
FRP.on("PLAYER_TARGET_CHANGED", function() if UnitExists("target") then sampleUnit("target") end end)
FRP.on("UPDATE_MOUSEOVER_UNIT", function() if UnitExists("mouseover") then sampleUnit("mouseover") end end)

local clickTest -- the click test under way: { kind, echoes, blocked... }

-- Received emotes: which fields are secret, and the sender and target formats.
local function isMine(sender)
    local me = UnitName("player")
    return not FRP.isSecret(sender) and not FRP.isSecret(me) and type(sender) == "string" and sender:find(me, 1, true) == 1
end
for _, event in ipairs({ "CHAT_MSG_TEXT_EMOTE", "CHAT_MSG_EMOTE" }) do
    FRP.on(event, function(_, ...)
        local args, secret = { ... }, {}
        for i = 1, select("#", ...) do
            if FRP.isSecret(args[i]) then secret[#secret + 1] = i end
        end
        local text = FRP.plain(args[1])
        if type(text) == "string" then text = text:sub(1, 120) end
        FRP.keep("emotes", { event = event, at = date("%H:%M:%S"), text = text, sender = FRP.plain(args[2]),
            target = FRP.plain(args[5]), lineID = FRP.plain(args[11]), guid = FRP.plain(args[12]),
            secret = table.concat(secret, ","), place = place().type, simulated = FRP.simulating }, 40)
        if clickTest and isMine(args[2]) then clickTest.echoes = clickTest.echoes + 1 end
    end)
end

for _, event in ipairs({ "ADDON_ACTION_BLOCKED", "ADDON_ACTION_FORBIDDEN", "MACRO_ACTION_BLOCKED" }) do
    FRP.on(event, function(_, who, fn)
        if event ~= "MACRO_ACTION_BLOCKED" and who ~= addonName then return end
        FRP.log("%s %s %s", event, tostring(who), tostring(fn))
        if clickTest then clickTest.blocked = clickTest.blocked + 1 end
    end)
end

---------------------------------------------------------------- Click test

-- Can one click send an emote and then an /e line? (a) a plain button calling the API, (b) a secure macro.
local CLICK_WAIT = 4

local function startClickTest(kind)
    local test = { kind = kind, at = FRP.now(), echoes = 0, blocked = 0, place = place() }
    clickTest = test
    FRP.after(CLICK_WAIT, function()
        clickTest = nil
        ForeverRPDB.clicks = ForeverRPDB.clicks or {}
        ForeverRPDB.clicks[kind] = test
        FRP.log("click %s: emote %s, chat %s, echoes %d, blocked %d", kind, tostring(test.emote), tostring(test.chat), test.echoes, test.blocked)
        FRP.print(L.CLICK_RESULT, kind, tostring(test.emote), tostring(test.chat), test.echoes, test.blocked)
    end)
    return test
end

local clickFrame
FRP.commands.click = function()
    if clickFrame then return clickFrame:Show() end
    if InCombatLockdown() then return end -- the secure button cannot be created in combat
    local f = FRP.window("ForeverRPClickTest", 300, 130, L.CLICK_TITLE)
    f:SetPoint("CENTER")
    local hint = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    hint:SetPoint("TOPLEFT", 12, -30)
    hint:SetPoint("TOPRIGHT", -12, -30)
    hint:SetText(L.CLICK_HINT)

    local plain = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    plain:SetSize(130, 26)
    plain:SetPoint("BOTTOMLEFT", 12, 12)
    plain:SetText(L.CLICK_PLAIN)
    plain:SetScript("OnClick", function()
        local test = startClickTest("plain")
        local ok, result = pcall(C_ChatInfo.PerformEmote, "NOD")
        test.emote = ok and tostring(result) or ("error: " .. tostring(result))
        ok, result = pcall(C_ChatInfo.SendChatMessage, L.CLICK_TEXT, "EMOTE")
        test.chat = ok and "called" or ("error: " .. tostring(result))
    end)

    local secure = CreateFrame("Button", "ForeverRPClickTestSecure", f, "SecureActionButtonTemplate, UIPanelButtonTemplate")
    secure:SetSize(130, 26)
    secure:SetPoint("BOTTOMRIGHT", -12, 12)
    secure:SetText(L.CLICK_SECURE)
    secure:RegisterForClicks("AnyUp", "AnyDown")
    secure:SetAttribute("type", "macro")
    secure:SetAttribute("macrotext", (FRP.EMOTE_COMMANDS.NOD or "/nod") .. "\n/e " .. L.CLICK_TEXT)
    secure:HookScript("OnClick", function(_, _, down)
        if down then return end -- AnyUp and AnyDown: count one test per click
        local test = startClickTest("secure")
        test.emote, test.chat = "macro", "macro"
    end)
    clickFrame = f
end

-- What the reading of the journal rests on (docs/design.md 14). Without any click, what does the client let a timer do? One try every
-- five seconds, told like the click test; then the next key pressed, does it allow an emote and a line?
local TIMED = {
    { "timer NOD", "emote", function() return C_ChatInfo.PerformEmote("NOD", "none", true) end },
    { "timer /e", "chat", function() return C_ChatInfo.SendChatMessage(L.CLICK_TEXT, "EMOTE") end },
    { "timer /say", "chat", function() return C_ChatInfo.SendChatMessage(L.CLICK_TEXT, "SAY") end },
    { "timer /party", "chat", function() return C_ChatInfo.SendChatMessage(L.CLICK_TEXT, "PARTY") end, function() return IsInGroup() end },
    { "timer /guild", "chat", function() return C_ChatInfo.SendChatMessage(L.CLICK_TEXT, "GUILD") end, function() return IsInGuild() end },
}
for _, event in ipairs({ "CHAT_MSG_SAY", "CHAT_MSG_PARTY", "CHAT_MSG_PARTY_LEADER", "CHAT_MSG_GUILD" }) do
    FRP.on(event, function(_, _, sender) if clickTest and isMine(sender) then clickTest.echoes = clickTest.echoes + 1 end end)
end
local function try(test, part, fn)
    local ok, result = pcall(fn)
    test[part] = ok and tostring(result) or ("error: " .. tostring(result))
end
local listener
FRP.commands.timer = function()
    if InCombatLockdown() then return end -- the keys cannot be let through
    listener = listener or FRP.keyListener(function()
        listener:Hide()
        local test = startClickTest("key")
        try(test, "emote", TIMED[1][3])
        try(test, "chat", TIMED[3][3])
    end)
    local at = 0
    for _, timed in ipairs(TIMED) do
        if not timed[4] or timed[4]() then
            at = at + CLICK_WAIT + 1
            FRP.after(at, function() try(startClickTest(timed[1]), timed[2], timed[3]) end)
        end
    end
    FRP.after(at + CLICK_WAIT + 1, function()
        listener:Show()
        FRP.print("%s", L.CLICK_KEY)
    end)
end

---------------------------------------------------------------- Simulated restrictions

-- Each forced-restriction setting in turn (not saved by the client): restriction state, a raw addon message to
-- oneself (result and delivery) and the secrecy of the target's identity. An approximation of the real contexts.
local SIMULATE_KINDS = { "Chat", "Encounter", "Combat", "Map" }
local SIMULATE_SETTLE, SIMULATE_GAP = 1, 2

local function simulationSample(kind)
    -- Raw call, past the addon's own lockdown guard: what does the client answer, and does it arrive?
    local ok, result = pcall(C_ChatInfo.SendAddonMessage, FRP.PREFIX, "SIM " .. kind, "WHISPER", FRP.fullName("player"))
    local sample = { lockdown = C_ChatInfo.InChatMessagingLockdown(), restrictions = restrictions(),
        send = ok and FRP.resultName(result) or ("error: " .. tostring(result)), target = false }
    if UnitExists("target") then
        local guid, name = UnitGUID("target"), UnitName("target")
        sample.target = { player = FRP.plain(UnitIsPlayer("target")), guid = FRP.isSecret(guid), name = FRP.isSecret(name),
            predicted = C_Secrets and call(C_Secrets.ShouldUnitIdentityBeSecret, "target") or "missing" }
    end
    return sample
end

FRP.simReceived = {}
FRP.commands.simulate = function()
    if FRP.simulating then return end
    if InCombatLockdown() then return FRP.print("%s", L.SIMULATE_COMBAT) end
    FRP.simReceived = {}
    local run = { at = FRP.now(), baseline = simulationSample("none"), phases = {} }
    FRP.simulating = "none"
    FRP.print("%s", L.SIMULATE_START)
    local i = 0
    local function step()
        i = i + 1
        local kind = SIMULATE_KINDS[i]
        if not kind then
            FRP.simulating = nil
            run.baseline.received = FRP.simReceived.none or 0
            for k, phase in pairs(run.phases) do
                if type(phase) == "table" then phase.received = FRP.simReceived[k] or 0 end
            end
            ForeverRPDB.simulate = run
            FRP.log("simulate done")
            return FRP.print("%s", L.SIMULATE_DONE)
        end
        local cvar = "addon" .. kind .. "RestrictionsForced"
        local before = C_CVar.GetCVar(cvar)
        if before == nil then
            run.phases[kind] = "missing"
            return step()
        end
        local ok, err = pcall(C_CVar.SetCVar, cvar, "1")
        if not ok then
            run.phases[kind] = "error: " .. tostring(err)
            return step()
        end
        FRP.simulating = kind
        FRP.after(SIMULATE_SETTLE, function()
            run.phases[kind] = simulationSample(kind)
            pcall(C_CVar.SetCVar, cvar, before)
            FRP.simulating = "none"
            FRP.after(SIMULATE_GAP, step) -- room for the message to come back before the next setting
        end)
    end
    step()
end
