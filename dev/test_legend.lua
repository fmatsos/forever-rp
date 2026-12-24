-- Borin as the probe saw him on 21/12/2026: dwarf paladin level 15, capitals friendly, Ironforge honoured,
-- Smithing 60, Mining 86, First Aid 57, 117 quests done.
local QUESTS = { 170,179,182,183,218,224,233,234,237,267,282,287,291,307,310,311,312,313,314,315,317,318,319,320,353,384,400,413,414,416,418,420,432,433,1338,1339,1646,1647,1648,1778,1779,2160,2997,2999,3000,3107,3361,3364,3365,5541,6387,6388,6391,6392,6661,6662,7022,7023,7062,7063,86667,95212,95213,95214,95217,95998,96044,96046,96101,96390,96391,96392,96408,96604,96605,96606,96607,96608,96626,96627,96628,96629,96630,96634,96638,96646,96652,96655,96656,96658,96659,96661,97277,97900,97907,97916,97923,97928,97935,97939,97948,97952,97959,97964,97970,98289,98319,98321,98322,98323,98326,99158,99159,99160,99161,99162,99582 }
factions = {
    { factionID = 469, name = "Alliance", isHeader = true, reaction = 5 },
    { factionID = 69, name = "Darnassus", reaction = 5 },
    { factionID = 54, name = "Exilés de Gnomeregan", reaction = 5 },
    { factionID = 47, name = "Forgefer", reaction = 6 },
    { factionID = 72, name = "Stormwind", reaction = 5 },
}
skillsByID = { [164] = { name = "Forge", rank = 60 }, [186] = { name = "Minage", rank = 86 },
    [129] = { name = "Secourisme", rank = 57 }, [185] = { name = "Cuisine", rank = 15 }, [356] = { name = "Pêche", rank = 1 } }
completedQuests, playerLevel, playerRace, playerSex, honorKills = QUESTS, 15, "Dwarf", 2, 0
-- Never met, but answered by GetFactionDataByID with a reaction that would make a fact hold.
unlistedFactions = { [576] = { factionID = 576, name = "Grumegueules", reaction = 1 } }
assert(#completedQuests == 117)
local FRP = FRP_NS
-- The wording told for a fact: one of its variants, always the same for this character (rendering rule 5).
local function told(id, sex)
    for _, fact in ipairs(FRP.CATALOG) do
        if fact.id == id then return FRP.render(FRP.pick(fact[FRP.lang], "Player-1-0001" .. id), sex or 2, "Alliance") end
    end
end

fire("ADDON_LOADED", "ForeverRP")
-- Just after login the client has not sent the quests yet: shown, but nothing written in the history.
completedQuests = {}
fire("PLAYER_ENTERING_WORLD")
for i = 1, #timers do timers[i]() end
timers = {}
assert(FRP.lastSnapshot.complete == false and ForeverRPCharDB.legendSince == nil and ForeverRPCharDB.facts.smith_1 == nil)
-- Quests there, but the reputations still on their way: read again a little later, without any message.
local late
completedQuests, factions, late = QUESTS, {}, factions
FRP.refresh()
assert(FRP.lastSnapshot.complete == false and ForeverRPCharDB.legendSince == nil)
factions = late
runTimers()
assert(FRP.lastSnapshot.complete and ForeverRPCharDB.legendSince)
FRP.refresh()
local l = FRP.legend
-- Nothing has a date yet: the most renowned, then other kinds of stories.
local function kinds() local out = {} for _, e in ipairs(FRP.legend.told) do out[#out + 1] = e.fact.kind end return table.concat(out, " ") end
assert(#l.shown == 3 and l.told[1].fact.kind ~= l.told[2].fact.kind, kinds())
for i, e in ipairs(l.told) do assert(l.shown[i] == e.text and e.notoriety <= 2 and not e.since, e.fact.id) end
-- A level 15 dwarf has things to tell: crafts, and the deeds of Dun Morogh and Loch Modan.
assert(#l.tellable >= 10, #l.tellable)
FRP.refresh()
assert(FRP.legend.shown[1] == l.shown[1], "the same wording on every refresh")
assert(l.epithet == nil and l.character == nil and l.unknown == nil)
-- Honoured in his own city: known, but too common to be told.
local home
for _, e in ipairs(l.all) do if e.fact.id == "city47_honored" then home = e end end
assert(home and home.notoriety == 0)
assert(ForeverRPCharDB.facts.smith_1.since == false, "facts true at the first run have no date")
assert(ForeverRPCharDB.facts.timbermaw_hated == nil, "a faction outside the player's list tells nothing")

-- A night elf woman honoured in Ironforge: notable, and told in the feminine.
playerRace, playerSex = "NightElf", 3
FRP.refresh()
local function tells(text) for _, e in ipairs(FRP.legend.tellable) do if e.text == text then return true end end return false end
assert(tells("Les nains de Forgefer la saluent volontiers.") and tells(told("mining_1", 3)))
playerRace, playerSex = "Dwarf", 2
FRP.refresh()

-- Hidden subject: no longer told, the next one takes its place.
FRP.setHidden("s164", true)
assert(not tells(told("smith_1")) and tells(told("mining_1")) and tells("On raconte qu'il a chassé les rats du tram des profondeurs."))
assert(ForeverRPCharDB.hidden.s164 == true)
-- Master smith later: the subject stays hidden.
skillsByID[164].rank = 230
FRP.refresh()
for _, e in ipairs(FRP.legend.all) do if e.fact.group == "s164" then assert(e.fact.id == "smith_2" and e.hidden) end end
assert(FRP.legend.epithet == nil, "a hidden master smith gets no epithet")
skillsByID[164].rank = 60
FRP.setHidden("s164", false)

-- A new deed is dated; a champion's renown waits for the level to carry it.
table.insert(factions, { factionID = 529, name = "Aube d'argent", reaction = 8 })
fire("CHAT_MSG_COMBAT_FACTION_CHANGE") -- a newly met faction enters the list
completedQuests = { 166 }
FRP.refresh()
assert(type(ForeverRPCharDB.facts.q_vancleef.since) == "number" and ForeverRPCharDB.facts.q_deeprun_rats.active == false)
-- A fact that comes back keeps its first date (here: none, it was known before the addon).
completedQuests = { 166, 6661 }
FRP.refresh()
assert(ForeverRPCharDB.facts.q_deeprun_rats.active == true and ForeverRPCharDB.facts.q_deeprun_rats.since == false)
assert(FRP.legend.epithet == nil, "level 15 cannot carry a champion's epithet")
playerLevel = 60
FRP.refresh()
assert(FRP.legend.epithet == "le Champion de l'Aube" and FRP.legend.shown[1] == "On le compte parmi les champions de l'Aube d'argent.")
assert(FRP.legend.told[2].since, "then the latest dated deed")
-- Champion of the Dawn and Van Cleef's fall: enough evidence to assert it.
assert(FRP.legend.character == "Nul ne doute qu'il soit droit et loyal.", tostring(FRP.legend.character))
-- Two months later, the deed is told in the past; a state (the Dawn's trust) stays in the present.
ForeverRPCharDB.facts.q_vancleef.since = time() - 61 * 24 * 3600
FRP.refresh()
local past
for _, e in ipairs(FRP.legend.all) do if e.fact.id == "q_vancleef" then past = e.text end end
assert(past == "On raconte qu'autrefois, il était là quand VanCleef est tombé.", past)
assert(FRP.legend.shown[1] == "On le compte parmi les champions de l'Aube d'argent.")

-- A pirate and Booty Bay's enemy, who also saw Van Cleef fall: dark, but the evidence is mixed, so only said.
factions[6] = { factionID = 87, name = "La Voile sanglante", reaction = 6 }
table.insert(factions, { factionID = 21, name = "Baie-du-Butin", reaction = 1 })
fire("CHAT_MSG_COMBAT_FACTION_CHANGE")
FRP.refresh()
assert(FRP.legend.epithet == "le Frère de la Voile")
assert(FRP.legend.character == "On le dit dangereux et sans foi ni loi.", tostring(FRP.legend.character))

-- Dishonourable kills add up per session.
sessionDK = 2
fire("PLAYER_PVP_KILLS_CHANGED")
assert(ForeverRPCharDB.dishonorable == 2)

-- Own tooltip: epithet first; another unit or a secret GUID adds nothing.
tooltipHooks[2](GameTooltip)
assert(GameTooltip.lines[1] == "le Frère de la Voile")
GameTooltip.lines, GameTooltip.unit = {}, "target"
unitGUID = secretwrap("Player-1-0002")
tooltipHooks[2](GameTooltip)
assert(#GameTooltip.lines == 0)

-- Sheet and its "Why?" rows build without error.
FRP.toggleSheet()
assert(ForeverRPSheet)

-- A character known before the second edition: the deeds already done get no date, and no draft.
local deeds = {}
FRP.onDeed = function(fact) deeds[#deeds + 1] = fact.id end
local function fresh(char) ForeverRPCharDB, deeds = char, {} end
completedQuests, playerLevel, factions = QUESTS, 16, late
statistics = { [98] = "129" }
fresh({ identity = { status = "rp" } })
FRP.refresh()
local old = {}
for _, e in ipairs(FRP.legend.all) do if not e.fact.edition then old[e.fact.id] = { since = false, active = true } end end
fresh({ legendSince = time() - 1000, facts = old, identity = { status = "rp" } })
FRP.refresh()
assert(ForeverRPCharDB.facts.vagash.since == false and #deeds == 0, table.concat(deeds, " "))
-- Nor do those of a later edition: they were not looked for before.
completedQuests = { 176, 4921, 314, 434 }
fresh({ identity = { status = "rp" } })
FRP.refresh()
local editions = {}
for _, fact in ipairs(FRP.CATALOG) do editions[fact.id] = fact.edition or 1 end
for id in pairs(ForeverRPCharDB.facts) do if editions[id] > 2 then ForeverRPCharDB.facts[id] = nil end end
for source in pairs(ForeverRPCharDB.lookedFor) do ForeverRPCharDB.lookedFor[source] = 2 end
FRP.refresh()
assert(ForeverRPCharDB.facts.s_hogger.since == false and ForeverRPCharDB.facts.k_mankrik.since == false and ForeverRPCharDB.facts.h434.since == false and #deeds == 0, table.concat(deeds, " "))
completedQuests, deeds = QUESTS, {}
fresh({ legendSince = time() - 1000, facts = old, identity = { status = "rp" } })
FRP.refresh()
-- One done since is dated, once.
completedQuests = { 256 }
for _, id in ipairs(QUESTS) do completedQuests[#completedQuests + 1] = id end
FRP.refresh()
FRP.refresh()
assert(type(ForeverRPCharDB.facts.choksul.since) == "number" and table.concat(deeds, " ") == "choksul")
assert(FRP.legend.told[1].fact.id == "choksul" or FRP.legend.told[2].fact.id == "choksul", "the latest is told")
-- A master of a dungeon: by the game's statistics or by the quest, the same deed.
statistics[1092] = "1"
FRP.refresh()
assert(type(ForeverRPCharDB.facts.shadowfang.since) == "number")
-- Statistics that arrive late: what they prove is old.
fresh({ identity = { status = "rp" } })
statistics = {}
FRP.refresh()
assert(ForeverRPCharDB.legendSince and ForeverRPCharDB.facts.shadowfang == nil)
statistics = { [98] = "129", [1092] = "2" }
FRP.refresh()
assert(ForeverRPCharDB.facts.shadowfang.since == false and #deeds == 0)
statistics[63570] = "1"
FRP.refresh()
assert(table.concat(deeds, " ") == "q_vancleef")
-- Zones: one piece of map proves nothing; a capital is known once entered, on foot, and only the enemy's is a deed.
explored[1451] = { {} }
fire("MAP_EXPLORATION_UPDATED")
FRP.refresh()
assert(ForeverRPCharDB.facts.seen_silithus == nil)
explored[1451] = { {}, {}, {} }
C_Map.GetMapChildrenInfo = function() return { { mapID = 1426 }, { mapID = 1451 } } end
fire("MAP_EXPLORATION_UPDATED")
FRP.refresh()
assert(type(ForeverRPCharDB.facts.seen_silithus.since) == "number")
for _, map in ipairs({ 1455, 1454 }) do
    currentMap, onTaxi = map, true
    fire("ZONE_CHANGED_NEW_AREA")
    assert(ForeverRPCharDB.cities[map] == nil)
    onTaxi = false
    fire("ZONE_CHANGED_NEW_AREA")
end
FRP.refresh()
assert(type(ForeverRPCharDB.facts.gates_orgrimmar.since) == "number" and ForeverRPCharDB.facts.gates_ironforge == nil)
for _, entry in ipairs(FRP.legend.all) do assert(type(FRP.source(entry.fact, FRP.lastSnapshot)) == "string") end
-- An old deed is told as an old story.
ForeverRPCharDB.facts.shadowfang.since = time() - 61 * 24 * 3600
FRP.refresh()
for _, entry in ipairs(FRP.legend.all) do if entry.fact.id == "shadowfang" then assert(entry.text:find("^On raconte encore qu'Arugal"), entry.text) end end
assert(#FRP.errors == 0, table.concat(FRP.errors, "\n"))

-- The third fact told: not the same every day, and in the end each of those that may be.
do
    local third, n = {}, 0
    local start = now_
    for day = 0, 29 do
        now_ = start + day * 86400
        FRP.refresh()
        local entry = FRP.legend.told[3]
        if entry and not third[entry.fact.id] then third[entry.fact.id], n = true, n + 1 end
    end
    now_ = start
    assert(n > 1, n .. " facts in thirty days")
end
-- Hundreds of small kindnesses do not make one good: together they count for one great deed or so.
do
    completedQuests = {}
    FRP.refresh()
    local function sum() return 3 * math.log((1 + FRP.legend.good) / (1 - FRP.legend.good)) end -- of the axis, before the tanh
    local before = sum()
    for _, fact in ipairs(FRP.CATALOG) do
        local axes = fact.axes or {}
        if (fact.edition or 1) >= 3 and (axes.good or 0) > 0 and not axes.law and fact.cond.quest then completedQuests[#completedQuests + 1] = fact.cond.quest end
    end
    assert(#completedQuests > 100, #completedQuests)
    FRP.refresh()
    assert(sum() > before and sum() - before < 1.6, sum() - before)
end
assert(#FRP.errors == 0, table.concat(FRP.errors, "\n"))
