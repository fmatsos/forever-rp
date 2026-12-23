local _, FRP = ...

-- Second edition of the catalogue of facts (docs/conception.md 13): deeds, dungeons, classes, crafts, factions, travels,
-- habits. Every id was checked in the tables of the Forever client: quests in QuestV2, statistics and zones as the probe read
-- them. The texts are in the language packs; a language that has none for a fact does not know it (FRP.dropUntold).

local function add(fact)
    fact.edition = 2
    FRP.CATALOG[#FRP.CATALOG + 1] = fact
end

-- One of several quests (the same deed for each side, class or people), or a statistic, proves it.
local function proof(quests, stat, min)
    local any = {}
    for quest in tostring(quests or ""):gmatch("%d+") do any[#any + 1] = { quest = tonumber(quest) } end
    if stat then any[#any + 1] = { stat = stat, min = min or 1 } end
    return #any == 1 and any[1] or { any = any }
end
local function deed(id, quests, notoriety, more)
    local fact = more or {}
    fact.id, fact.cond, fact.notoriety, fact.kind = id, proof(quests, fact.stat), notoriety, fact.kind or "deed"
    add(fact)
end

---------------------------------------------------------------- First steps

-- Dwarves and gnomes
deed("vagash", 314, 1)
deed("frostmane", 287, 1)
deed("macgrann", 312, 1)
deed("barrel", 310, 1, { axes = { law = -1 } })
deed("miners", 433, 1, { axes = { good = 1 } })
deed("pilot", 417, 1)
deed("towers", 237, 1, { axes = { law = 1 } })
deed("grawmug", 217, 2, { axes = { law = 1 } })
deed("daryl", 258, 1)
deed("idols", 297, 1)
deed("bingles", 2038, 1)
deed("caravan", 309, 1)
deed("dam", 283, 2, { axes = { law = 1 } })
deed("sooty", 531, 2)
deed("choksul", 256, 2)
-- Humans
deed("princess_pig", 88, 1)
deed("lovers", 114, 1, { axes = { good = 1, law = -1 } })
deed("lost_guards", 37, 1)
deed("lighthouse", 103, 1)
deed("murkeye", 104, 2)
deed("militia", 14, 2, { axes = { law = 1 } })
-- Night elves
deed("teldrassil", "935", 1)
deed("ferocitas", 2459, 1)
deed("oakenscowl", 2499, 1)
deed("mist", 938, 1, { axes = { good = 1 } })
deed("claw_druid", 2561, 1, { axes = { good = 1 } })
-- Orcs and trolls
deed("zalazane", 826, 1)
deed("minshina", 808, 1, { axes = { good = 1 } })
deed("hidden_enemies", 5730, 2, { axes = { law = 1 } })
-- Tauren
deed("wells", 760, 1, { axes = { good = 1 } })
deed("vision", 772, 1)
deed("earthmother", 776, 2, { axes = { law = 1 } })
-- Forsaken
deed("marla", 6395, 1, { axes = { good = 1 } })
deed("scarlet_tirisfal", 372, 1)
deed("lich", 411, 1, { axes = { good = -1 } })
deed("new_plague", 492, 1, { axes = { good = -1 } })
deed("crypt", 408, 1)

---------------------------------------------------------------- Young lands

deed("stranded", "4733 4731 4732 4728 4730", 1)
deed("anaya", 963, 1, { axes = { good = 1 } })
deed("murkdeep", 4740, 2)
deed("sleeper", 5321, 2)
deed("althalaxx", "981 1143", 2, { axes = { good = 1 } })
deed("elune_scythe", 1044, 2)
deed("great_hunt", 247, 2)
deed("ruul", 6482, 2, { axes = { good = 1 } })
deed("foulweald", 6621, 2)
deed("arugal_folly", 99, 1)
deed("ivar", 425, 1)
deed("thule", 442, 2)
deed("weaver", 480, 2, { axes = { good = -1 } })
deed("counterattack", 4021, 2, { axes = { law = 1 } })
deed("ishaawak", 873, 2)
deed("echeyakee", 881, 1)
deed("within", 906, 2)
deed("gerenzo", 1096, 2)
deed("gathilzogg", 169, 2, { axes = { law = 1 } })
deed("tharilzun", 19, 2)
deed("morganth", 249, 2)
deed("sanders", 140, 2)
deed("stalvan", 98, 2, { axes = { good = 1 } })
deed("ladimore", 231, 2, { axes = { good = 1 } })
deed("morbent", 55, 2, { axes = { good = 1 } })
deed("audience", 396, 2, { axes = { law = 1 } })
deed("diplomat", 1267, 3)
deed("nekrosh", 474, 2, { axes = { law = 1 } })
deed("cursed_crew", 293, 2, { axes = { good = 1 } })
deed("hillsbrad", 550, 2, { axes = { good = -1 } })
deed("agony", 524, 2, { axes = { good = -2 } })
deed("taretha", 508, 2, { axes = { good = 1 } })
deed("helcular", 553, 2, { axes = { good = -1 } })
deed("dark_council", 537, 2, { axes = { law = 1 } })
deed("arikara", 5088, 2)
deed("last_voyage", 1394, 2, { axes = { good = 1 } })

---------------------------------------------------------------- Far lands

deed("obrien", 667, 2)
deed("myzrael", 656, 3)
deed("trolkalar", 646, 3)
deed("bangalash", 208, 3)
deed("bloodsail_captains", 608, 3, { axes = { law = 1 } })
deed("tides", 611, 2)
deed("negolash", "618 8554", 2)
deed("maizoth", 206, 3)
deed("famretor", 778, 2)
deed("corrupter", 1488, 2, { axes = { good = 1 } })
deed("hratha", "1380 1381", 2)
deed("mokmorokk", 1173, 2)
deed("obsidion", 3566, 3)
deed("watchtowers", 3463, 2)
deed("hatchling", 4298, 2, { axes = { good = 1 } })
deed("chickens", "648 836 2767", 2)
deed("sharpbeak", 2994, 3, { axes = { good = 2 } })
deed("hexx", 7861, 3)
deed("noggenfogger", 2662, 2)
deed("linken", "3914 3962", 3, { axes = { good = 1 } })
deed("jaedenar", 5203, 3, { axes = { good = 1 } })
deed("feldan", 5242, 3, { axes = { good = 1 } })
deed("arei", 4261, 2, { axes = { good = 1 } })
deed("yeti", 5163, 2)
deed("winterfall", 5121, 3)
deed("zinmalor", 5253, 3)
deed("hydraxis", 7486, 3)
deed("razelikh", 3628, 3, { axes = { good = 2 } })
deed("darrowshire", "5721 5942", 3, { axes = { good = 2 } })
deed("taelan", 5944, 3, { axes = { good = 1, law = 1 } })
deed("andorhal", "105 211", 3, { axes = { good = 1 } })
deed("cauldrons", "5237 5238", 3, { axes = { good = 2 } })
deed("barov", "5342 5344", 3, { axes = { good = -1 } })
deed("demetria", 6148, 3)
deed("nathanos", 6187, 4)
deed("restless", 5282, 3, { axes = { good = 2 } })
deed("natalia", 8306, 3)

---------------------------------------------------------------- Great deeds

deed("windsor", 6403, 4, { axes = { law = 2 } })
deed("core", "7848 7487", 3)
deed("nefarian", "7781 7783", 4, { axes = { good = 2, law = 1 } })
deed("hakkar", 8183, 4, { axes = { good = 2 } })
deed("ossirian", 8791, 4)
deed("gong", 8743, 4)
deed("cthun", "8801 8802", 4, { axes = { good = 2 } })
deed("kelthuzad", 9120, 4, { axes = { good = 3 } })
deed("thunderfury", 7787, 4)
deed("quelserrar", 7509, 4)
deed("atiesh", "9257 9269 9270 9271", 4)

---------------------------------------------------------------- Dungeons: the game counts the deaths of their masters

deed("ragefire", nil, 1, { stat = 15027 })
deed("wailing", 914, 2, { stat = 15028, axes = { good = 1 } })
deed("shadowfang", 1014, 2, { stat = 1092, axes = { good = 1 } })
deed("stockade", "391 392", 2, { stat = 15029, axes = { law = 1 } })
deed("blackfathom", "1200 6561", 2, { stat = 6137, axes = { good = 1 } })
deed("kraul", "1101 1102", 2, { stat = 6139 })
deed("gnomeregan", 2929, 2, { stat = 6140, axes = { law = 1 } })
deed("downs", "3341 3636", 3, { stat = 6141, axes = { good = 1 } })
deed("monastery", "1053 1048", 3, { stat = 1093 })
deed("scarlet_halls", nil, 3, { stat = 6786 })
deed("uldaman", nil, 3, { stat = 6142 })
deed("zulfarrak", nil, 3, { stat = 1094 })
deed("maraudon", "7064 7065", 3, { stat = 6143, axes = { good = 1 } })
deed("sunken", nil, 3, { stat = 6144 })
deed("depths", "4363 4004", 3, { stat = 1095 })
deed("direMaul", nil, 3, { stat = 6146 })
deed("lower_spire", nil, 3, { stat = 6145 })
deed("upper_spire", "5102 6502 6602", 4, { stat = 1096, axes = { good = 1 } })
deed("scholomance", nil, 3, { stat = 15030, axes = { good = 1 } })
deed("stratholme", 5263, 3, { stat = 15031, axes = { good = 1 } })
deed("onyxia", "7490 7495", 4, { stat = 1098, axes = { good = 1, law = 1 } })
-- New in Forever: only their names and places are known.
deed("thanes", nil, 3, { stat = 63573 })
deed("lordaeron", nil, 3, { stat = 63571 })
deed("dalaran", nil, 3, { stat = 63572 })
deed("dalaran_lyn", nil, 3, { stat = 63589 })
deed("shaper", nil, 3, { stat = 63574 })
deed("alcaz", nil, 3, { stat = 63575 })
deed("hyjal", nil, 4, { stat = 63580 })
deed("seasons", nil, 3, { stat = 63581 })

---------------------------------------------------------------- Classes

local function calling(id, quests, notoriety, more)
    more = more or {}
    more.kind = "calling"
    deed(id, quests, notoriety, more)
end
calling("paladin_life", "1783 1786", 2, { axes = { good = 1 } })
calling("paladin_test", 1806, 2, { axes = { law = 1 } })
calling("paladin_charger", 7647, 4, { axes = { good = 1, law = 1 } })
calling("warlock_void", "1689 1504 1471", 1, { axes = { good = -1 } })
calling("warlock_hunter", 1795, 2, { axes = { good = -1 } })
calling("warlock_steed", 7631, 4, { axes = { good = -1 } })
calling("druid_bear", "6001 6002", 1)
calling("druid_seal", "31 5061", 2)
calling("hunter_beast", "6081 6086 6089 6103", 1)
calling("hunter_stave", 7636, 4, { axes = { good = 1 } })
calling("shaman_call", 96, 2)
calling("warrior_affray", 1719, 2)
calling("warrior_whirlwind", 1792, 3)
calling("mage_wand", "1952 1958", 3)
calling("rogue_ravenholdt", 8236, 3, { axes = { law = -1 } })
calling("rogue_zanzil", 2609, 2, { axes = { law = -1 } })
calling("priest_balance", 7622, 4, { axes = { good = 2 } })
calling("morphaz", "8253 8232 8257", 3)

---------------------------------------------------------------- Crafts

local function trade(id, quests, notoriety) deed(id, quests, notoriety, { kind = "craft" }) end
trade("armorsmith", "5283 5301", 3)
trade("weaponsmith", "5284 5302", 3)
trade("mithril_order", 2765, 3)
trade("goblin_engineer", 3639, 2)
trade("gnome_engineer", "3641 3643", 2)
trade("dragon_leather", "5141 5145", 3)
trade("elemental_leather", "5144 5146", 3)
trade("tribal_leather", "5143 5148", 3)
trade("clams", 6610, 3)
trade("pagle", 6607, 3)
trade("triage", "6622 6624", 3)
add({ id = "catches", kind = "craft", cond = { stat = 1518, min = 200 }, notoriety = 1 })

---------------------------------------------------------------- Factions

local function standing(id, faction, min, notoriety, more)
    local fact = more or {}
    fact.id, fact.cond, fact.notoriety = id, { faction = faction, min = min }, notoriety
    add(fact)
end
standing("argent_revered", 529, 7, 3, { axes = { good = 2, law = 1 } })
standing("bloodsail_exalted", 87, 8, 4, { axes = { good = -3, law = -3 },  })
standing("gadgetzan_honored", 369, 6, 1)
standing("gadgetzan_exalted", 369, 8, 2, { axes = { law = -1 } })
standing("ratchet_honored", 470, 6, 1)
standing("everlook_honored", 577, 6, 2)
standing("everlook_exalted", 577, 8, 3)
standing("wildhammer_honored", 471, 6, 2)
standing("syndicate_friendly", 70, 5, 3, { axes = { good = -2, law = -2 } })
standing("gelkis_friendly", 92, 5, 2)
standing("magram_friendly", 93, 5, 2)
standing("frostsabers_honored", 589, 6, 3)
standing("frostsabers_exalted", 589, 8, 4)
standing("shendralar_honored", 809, 6, 3)
standing("darkmoon_honored", 909, 6, 1)
standing("nozdormu_exalted", 910, 8, 4)
standing("hydraxian_exalted", 749, 8, 4)
-- New in Forever
standing("kirintor_honored", 2740, 6, 3)
standing("hyjal_honored", 2765, 6, 3, { axes = { good = 1 } })
standing("theramore_honored", 2799, 6, 2, { axes = { law = 1 } })
standing("emerald_honored", 2641, 6, 3, { axes = { good = 1 } })
standing("barkskin_honored", 2747, 6, 2, { axes = { good = 1 } })
standing("horses_honored", 2826, 6, 2)

---------------------------------------------------------------- Travels

local function seen(id, map, notoriety) add({ id = "seen_" .. id, cond = { map = map }, notoriety = notoriety }) end
seen("silithus", 1451, 2)
seen("winterspring", 1452, 2)
seen("ungoro", 1449, 2)
seen("azshara", 1447, 2)
seen("feralas", 1444, 1)
seen("tanaris", 1446, 1)
seen("blasted", 1419, 2)
seen("west_plague", 1422, 2)
seen("east_plague", 1423, 3)
seen("steppes", 1428, 2)
seen("searing", 1427, 1)
seen("jungle", 1434, 1)
seen("deadwind", 1430, 2)
seen("hinterlands", 1425, 1)
seen("desolace", 1443, 1)
seen("felwood", 1448, 2)
seen("moonglade", 1450, 2)
seen("hyjal", 2482, 3)
seen("shendralas", 2652, 3)
seen("sorrows", 1435, 1)
seen("dustwallow", 1445, 1)
seen("badlands", 1418, 1)
seen("alterac", 1416, 1)
local function far(id, zones, notoriety) add({ id = id, subject = "roads", cond = { zones = zones }, notoriety = notoriety }) end
far("roads_1", 8, 1)
far("roads_2", 20, 2)
far("roads_3", 38, 4)
local function gates(id, map) add({ id = "gates_" .. id, cond = { city = map }, notoriety = 3 }) end
gates("stormwind", 1453)
gates("ironforge", 1455)
gates("darnassus", 1457)
gates("orgrimmar", 1454)
gates("thunderbluff", 1456)
gates("undercity", 1458)

---------------------------------------------------------------- Habits, from the game's own statistics

local function habit(id, subject, stat, min, notoriety, axes)
    add({ id = id, subject = subject, kind = "habit", cond = { stat = stat, min = min }, notoriety = notoriety, axes = axes })
end
habit("flights_1", "flights", 349, 30, 1)
habit("flights_2", "flights", 349, 300, 2)
habit("deaths_1", "deaths", 60, 20, 1)
habit("deaths_2", "deaths", 60, 150, 2)
habit("errands_1", "errands", 98, 200, 1)
habit("errands_2", "errands", 98, 1000, 2, { good = 1 })
habit("duels_1", "duels", 319, 10, 1)
habit("duels_2", "duels", 319, 100, 2)
habit("falls", "falls", 114, 5, 1)
habit("drowned", "drowned", 112, 5, 1)
habit("fields_1", "fields", 840, 25, 2, { law = 1 })
habit("fields_2", "fields", 840, 250, 3, { law = 1 })
habit("hugs", "hugs", 1042, 20, 1, { good = 1 })
habit("waves", "waves", 1065, 50, 1)
habit("bandages", "bandages", 344, 200, 1, { good = 1 })
