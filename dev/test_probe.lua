fire("ADDON_LOADED", "ForeverRP")
assert(ForeverRPDB and ForeverRPDB.log[1]:find("loaded"))

-- Snapshot: rulesets, factions (collapsed header restored), quests, secrets never saved.
SlashCmdList.FOREVERRP("probe")
local p = ForeverRPCharDB.probe
assert(p.rulesets.RPRuleset[1] == true and p.rulesets.PvPRuleset[1] == false)
assert(#p.factions == 4 and p.factions[4].id == 21 and p.factions[4].atWar == true)
assert(factions[3].isCollapsed == true, "the player's collapsed header must be collapsed again")
assert(p.questCount == 3 and ForeverRPCharDB.completedQuests[1] == 783)
assert(p.names.joined == "Borin Stonehand" and p.apis["C_ChatInfo.SendAddonMessage"] == true)

-- Gear, weather, maps, statistics; a secret health is never saved.
assert(p.gear.back[7] == 1 and p.gear.head == false and p.gear.cloakShown[1] == false and p.weather[1].type == 0)
assert(p.maps[1].uncovered == 3 and p.maps[2].uncovered == 1 and p.statistics[1].value == "7" and #p.instances == 0)
assert(p.health.secret == true and p.health.value == "<secret>" and p.health.max == 200)
-- Recorded while playing; an event this client does not know is told, not registered.
fire("WEATHER_CHANGED")
fire("ENCOUNTER_END", 1, "Edwin VanCleef", 1, 5, 1, {})
fire("PLAYER_DEAD")
local w = ForeverRPDB.world
assert(#w == 3 and w[1].data[1].type == 0 and w[2].data[2] == "Edwin VanCleef" and w[2].data[6] == "table" and w[3].data.secret == true)
assert(table.concat(ForeverRPDB.log, " "):find("event unknown: BOSS_KILL", 1, true))

-- How long one stands still, apart from the other records; a merchant once a session, and whether they spoke first.
do
    local world, now_ = #w, 50
    local clock_, guid, waiting = GetTime, unitGUID, timers
    function GetTime() return now_ end
    timers = {}
    fire("PLAYER_STARTED_MOVING")
    fire("PLAYER_STOPPED_MOVING")
    now_ = 50.5
    fire("PLAYER_STARTED_MOVING") -- hardly a halt
    fire("PLAYER_STOPPED_MOVING")
    runTimers()
    now_ = 62.5
    fire("PLAYER_STARTED_MOVING")
    local still = ForeverRPDB.stillness
    assert(#still == 1 and still[1].lasted == 12 and still[1].movingLater[1] == false and #w == world)
    unitGUID = "Creature-0-1-2-3-1247-00"
    fire("GOSSIP_SHOW")
    fire("GOSSIP_CLOSED")
    fire("MERCHANT_SHOW")
    fire("MERCHANT_SHOW")
    assert(#w == world + 1 and w[#w].data.npc == 1247 and w[#w].data.spoke == true)
    unitGUID = "Creature-0-1-2-3-1248-00"
    fire("GOSSIP_SHOW") -- another one, before the first is forgotten
    runTimers()
    fire("MERCHANT_SHOW")
    assert(w[#w].data.npc == 1248 and w[#w].data.spoke == true)
    table.remove(w)
    now_ = 70
    fire("PLAYER_STOPPED_MOVING")
    now_ = 80
    fire("PLAYER_LOGOUT") -- a reload ends a halt
    assert(#still == 2 and still[2].lasted == 10)
    unitGUID = secretwrap("Creature-0-1-2-3-1247-00")
    fire("MERCHANT_SHOW")
    assert(w[#w].data.npc == "secret")
    table.remove(w) table.remove(w)
    GetTime, unitGUID, timers = clock_, guid, waiting
end

-- A book read, a weapon changed: what the client lets one know.
fire("ITEM_TEXT_READY")
fire("PLAYER_EQUIPMENT_CHANGED", 15)
local read, worn = w[4].data, w[5].data
assert(read.item[1] == "The Last Guardian" and read.length == 300 and #read.start == 80 and read.cursor.id == 175725 and read.secret == false)
assert(worn.slot == 15 and worn.item == p.worn[15].id and p.worn[15].quality == 5)

-- What killed one: a beast by name, never a player; a secret stays one.
deathBlows = { { event = "SWING_DAMAGE", sourceName = "Vagash", sourceGUID = "Creature-0-1-2-3-1388-00", causedDeath = true }, { event = "ENVIRONMENTAL_DAMAGE", environmentalType = "Falling" },
    { sourceName = "Aldric", sourceGUID = "Player-1-0002" }, { sourceName = secretwrap("Zed") } }
fire("PLAYER_DEAD")
table.remove(timers)() -- a moment later
local blows = w[#w].data
assert(w[#w].event == "recap" and blows[1].sourceName == "Vagash" and blows[2].environmentalType == "Falling" and blows[3].sourceName == true)
assert(blows[3].sourceGUID == nil and blows[4].sourceName == "<secret>")

-- Self pings: full name and first name whispers, plus yell; the full-name one is answered.
local channels = {}
for _, m in ipairs(sent) do channels[#channels + 1] = m.chatType .. ":" .. tostring(m.target) end
assert(table.concat(channels, " ") == "WHISPER:Borin Stonehand WHISPER:Borin YELL:nil", table.concat(channels, " "))
deliver() -- PING to oneself -> PONG queued
clock = clock + 0.25
deliver() -- PONG received
runTimers()
local answered = 0
for _, ping in pairs(p.pings) do if ping.answers then answered = answered + 1; assert(ping.answers[1].ms == 250) end end
assert(answered == 1, "only the full-name whisper comes back in the stub")

-- Rate test stops at the first throttle answer.
sent, throttleAfter = {}, 5
SlashCmdList.FOREVERRP("rate")
assert(#ForeverRPDB.rate.results == 6 and ForeverRPDB.rate.accepted == 5 and ForeverRPDB.rate.firstRefusal == "6 AddonMessageThrottle")
sent, throttleAfter = {}, 1000

-- Lockdown: nothing is sent.
lockdown = true
SlashCmdList.FOREVERRP("ping yell")
assert(#sent == 0)
lockdown = false

-- Secret name of a target in a dungeon: counted, never saved.
instanceType, unitName, unitGUID = "party", secretwrap("Aldric"), secretwrap("Player-1-0002")
fire("PLAYER_TARGET_CHANGED")
local t = ForeverRPDB.targets.party
assert(t.seen == 1 and t.name == 1 and t.guid == 1 and t.example == nil)
instanceType, unitName, unitGUID = "none", "Aldric", "Player-1-0002"
fire("PLAYER_TARGET_CHANGED")
assert(ForeverRPDB.targets.none.example.joined == "Aldric Ventegris")

-- Received emotes: secret fields replaced by a marker.
fire("CHAT_MSG_TEXT_EMOTE", secretwrap("Aldric vous salue."), "Aldric", "", "", "Borin", "", 0, 0, "", 0, 42, "Player-1-0002")
local e = ForeverRPDB.emotes[#ForeverRPDB.emotes]
assert(e.text == "<secret>" and e.secret == "1" and e.sender == "Aldric" and e.lineID == 42)

-- Click test window: both buttons exist, the plain one calls the API and counts its echo.
SlashCmdList.FOREVERRP("click")
assert(ForeverRPClickTestSecure:GetAttribute("macrotext"):find("\n/e ", 1, true))
assert(#FRP_NS.errors == 0, table.concat(FRP_NS.errors, "\n"))

-- What a timer may do, then a key: every try is told, also the refused ones; the group and the guild only when there is one.
timers = {}
SlashCmdList.FOREVERRP("timer")
assert(#timers == 4)
for _ = 1, 3 do -- each try, before its result
    local fn = table.remove(timers, 1)
    local later = timers
    timers = { fn }
    tick()
    runTimers()
    timers = later
end
local clicks = ForeverRPDB.clicks
assert(clicks["timer NOD"].blocked == 1 and clicks["timer /e"].blocked == 1 and clicks["timer /say"].blocked == 1 and not clicks["timer /party"])
runTimers()
do
    local listener
    local before = #chatSent
    for _, f in ipairs(allFrames()) do if f.scripts.OnKeyDown and f:IsShown() then listener = f end end
    listener.scripts.OnKeyDown(listener, "W")
    runTimers()
    assert(clicks.key.blocked == 0 and #chatSent == before + 1 and not listener:IsShown())
end

-- Simulated restrictions: one phase per setting, every setting restored, the chat phase locked down.
sent, timers = {}, {}
SlashCmdList.FOREVERRP("simulate")
while #timers > 0 do deliver(); local t = timers; timers = {}; for _, fn in ipairs(t) do fn() end end
local s = ForeverRPDB.simulate
assert(s.baseline.send == "Success" and s.baseline.received == 1 and s.baseline.lockdown == false)
assert(s.phases.Chat.lockdown == true and s.phases.Chat.send == "AddOnMessageLockdown" and s.phases.Chat.received == 0)
assert(s.phases.Encounter.send == "Success" and s.phases.Encounter.received == 1)
assert(s.phases.Combat.target.predicted[1] == true and s.phases.Map == "missing")
for name, value in pairs(cvars) do assert(value == "0", name .. " not restored") end
assert(FRP_NS.simulating == nil)

-- Strangers' messages: an answer never asked for is not shown, codes are taken out, pings are answered a few at a time.
local shown = #printed
fire("CHAT_MSG_ADDON", "FOREVERRP1", "PONG 9 |cffff0000|Hx|hfaux|h", "WHISPER", "Zed", "Borin")
fire("CHAT_MSG_ADDON", "FOREVERRP1", "SIM 9", "WHISPER", "Zed", "Borin")
assert(#printed == shown and FRP_NS.simReceived["9"] == nil)
local id = FRP_NS.ping("YELL")
fire("CHAT_MSG_ADDON", "FOREVERRP1", "PONG " .. id .. " |cffff0000|Hx|hfaux|h", "WHISPER", "Zed", "Borin")
assert(#printed == shown + 1 and not printed[#printed]:find("|Hx", 1, true), printed[#printed])
sent, clock = {}, clock + 60
for i = 1, 200 do fire("CHAT_MSG_ADDON", "FOREVERRP1", "PING " .. i .. " x", "WHISPER", "Zed", "Borin") end
assert(#sent == 10, #sent)
clock = clock + 60
fire("CHAT_MSG_ADDON", "FOREVERRP1", "PING 201 x", "WHISPER", "Zed", "Borin")
assert(#sent == 11)
-- A quest handed in: apart from the other records; which one, by whom, and never a secret name taken for a name.
do
    local world, name, guid, quests = #ForeverRPDB.world, unitName, unitGUID, completedQuests
    unitName, unitGUID, questShown, completedQuests = "Brenna", "Creature-0-1-2-3-234-00", 65, { 783 }
    fire("QUEST_COMPLETE")
    completedQuests, unitName = { 783, 65 }, secretwrap("Brenna")
    fire("QUEST_TURNED_IN", 65)
    local handed = ForeverRPDB.handed
    assert(#handed == 2 and #ForeverRPDB.world == world)
    assert(handed[1].quest == 65 and handed[1].done == false and handed[1].named == true and handed[1].npc == 234)
    assert(handed[2].quest == 65 and handed[2].done == true and handed[2].named == false)
    unitName, unitGUID, questShown, completedQuests = name, guid, nil, quests
end
-- Talents, legacy, challenges: why they cannot be read on a client without them; else points by tree, ranks bought, who met what.
assert(type(p.talents) == "string" and type(p.legacy) == "string", "told, not thrown")
do
    local category, info, list = GetCategoryNumAchievements, GetAchievementInfo, GetStatisticsCategoryList
    C_SpecializationInfo = { GetActiveSpecGroup = function() return 1 end, GetCombatConfigIDForSpecGroup = function(set) return set == 1 and 7 or nil end }
    C_Traits = {
        GetConfigInfo = function() return { treeIDs = { 1082 } } end,
        GetGroupDisplayInfoByTreeID = function() return { { groupID = 11, skillLineID = 594, orderIndex = 0, displayName = "Sacré" }, { groupID = 12, skillLineID = 267, orderIndex = 1, displayName = "Protection" } } end,
        GetGroupCurrencyInfo = function(config, groups) assert(config == 7 and #groups == 2) return { { traitNodeGroupID = 12, currencyInfos = { { spent = 11 } } } } end,
        GetConfigIDByTreeID = function(tree) return tree == 1188 and 9 or nil end,
        GetTreeNodes = function() return { 110298, 110300 } end,
        GetNodeInfo = function(_, node) return { activeRank = node == 110300 and 1 or 0 } end,
    }
    Constants = { LegacyConsts = { LEGACY_REWARD_TRACK_FACTION_ID = 2802, LEGACY_TREE_PROFESSIONS_ID = 1187, LEGACY_TREE_ADVENTURE_ID = 1188, LEGACY_TREE_PROGRESSION_ID = 1189 } }
    C_MajorFactions = { GetCurrentRenownLevel = function() return 3 end }
    function GetCategoryList() return { 15588 } end
    function GetCategoryNumAchievements() return 2 end
    function GetAchievementInfo(category_, i) return 62014 + i, "Forge", 1, i == 1, 1, 1, 26, "", 0, 0, "", false, false, "Aldric" end
    function GetStatisticsCategoryList() return {} end
    SlashCmdList.FOREVERRP("probe")
    local q = ForeverRPCharDB.probe
    assert(q.talents[1][2].spent == 11 and q.talents[1][1].spent == nil and q.talents[1][2].skill == 267 and #q.talents[2] == 0)
    assert(q.legacy.renown[1] == 3 and q.legacy.nodes[110300] == 1 and q.legacy.nodes[110298] == nil)
    assert(#q.challenges == 1 and q.challenges[1].id == 62015 and q.challenges[1].mine == false)
    -- A second character of the account does not take the place of the first; a set that cannot be read does not lose the other.
    local first = ForeverRPCharDB
    ForeverRPCharDB = {}
    C_SpecializationInfo.GetCombatConfigIDForSpecGroup = function(set) return set == 1 and 7 or error("no set") end
    SlashCmdList.FOREVERRP("probe")
    assert(first.probe == q and ForeverRPCharDB.probe ~= q and ForeverRPDB.probe == nil)
    local sets = ForeverRPCharDB.probe.talents
    assert(sets[1][2].spent == 11 and type(sets[2]) == "string" and sets[2]:find("no set"))
    ForeverRPCharDB = first
    -- After a login, three times: how soon are they told? Not at each loading screen.
    timers = {}
    fire("PLAYER_ENTERING_WORLD", false, false)
    runTimers()
    assert(#ForeverRPDB.arrivals == 0)
    fire("PLAYER_ENTERING_WORLD", true, false)
    runTimers()
    local arrivals = ForeverRPDB.arrivals
    assert(#arrivals == 3 and arrivals[3].after == 10 and arrivals[3].talents[1][2].spent == 11 and arrivals[3].pvp[2] == 3)
    GetCategoryNumAchievements, GetAchievementInfo, GetStatisticsCategoryList = category, info, list
    C_Traits, C_SpecializationInfo, C_MajorFactions, Constants, GetCategoryList = nil, nil, nil, nil, nil
end
assert(#FRP_NS.errors == 0, table.concat(FRP_NS.errors, "\n"))
