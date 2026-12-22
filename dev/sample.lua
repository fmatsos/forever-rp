-- Situations for sample.mjs. The character, Borin, takes each race in turn, or the one asked for.
local FRP = FRP_NS
fire("ADDON_LOADED", "ForeverRP")
fire("PLAYER_LOGIN")
math.randomseed(SEED)
local function any(list) return list[math.random(#list)] end
-- By faction: one only talks to one's own.
local PEOPLE = { Alliance = { { "Cheimy", 3, "NightElf" }, { "Faelar", 2, "NightElf" }, { "Aldric", 2, "Human" }, { "Élise", 3, "Human" }, { "Pim", 2, "Gnome" },
        { "Tilda", 3, "Gnome" }, { "Orik", 2, "Dwarf" }, { "Brenna", 3, "Dwarf" }, { "Vaelis", 2, "Skyborne" } },
    Horde = { { "Grosh", 2, "Orc" }, { "Marga", 3, "Orc" }, { "Zanji", 2, "Troll" }, { "Tasha", 3, "Troll" }, { "Hamuul", 2, "Tauren" }, { "Nahimi", 3, "Tauren" },
        { "Mortis", 2, "Scourge" }, { "Lydia", 3, "Scourge" }, { "Aeris", 3, "Skyborne" } } }
local CLASSES = { NightElf = { "DRUID", "HUNTER", "PRIEST", "ROGUE", "WARRIOR" }, Human = { "MAGE", "WARLOCK", "PALADIN", "ROGUE", "PRIEST", "WARRIOR", "HUNTER" },
    Gnome = { "MAGE", "WARLOCK", "ROGUE", "WARRIOR", "PRIEST" }, Dwarf = { "PALADIN", "HUNTER", "PRIEST", "WARRIOR", "ROGUE", "SHAMAN" }, Orc = { "WARRIOR", "SHAMAN", "WARLOCK", "HUNTER", "ROGUE", "MAGE" },
    Troll = { "SHAMAN", "PRIEST", "MAGE", "HUNTER", "ROGUE", "WARLOCK" }, Tauren = { "DRUID", "SHAMAN", "WARRIOR", "HUNTER" }, Scourge = { "WARLOCK", "PRIEST", "MAGE", "ROGUE", "PALADIN" }, Skyborne = { "DRUID", "HUNTER", "ROGUE", "WARRIOR" } }
local SPEAKERS = { "Dwarf", "Gnome", "NightElf", "Human", "Orc", "Troll", "Tauren", "Scourge", "Skyborne" }
local myClass
function UnitClass(unit) return "x", unit == "player" and myClass or targetClass, 2 end
local NPCS = { { "Yanni", 2, "aubergiste" }, { "Thalos", 2, "garde" }, { "Bengus", 2, "forgeron" }, { "Marla", 3, "marchand" }, { "Grumnus", 2, "maitre" },
    { "Ulfa", 3, "ecurie" }, { "Rold", 2, "pecheur" }, { "Soley", 3, "banquier" }, { "Edda", 3, "none" } }
local PLACES = { Alliance = { "Loch Modan", "Dun Morogh", "Forgefer", "auberge", "Bois de la Pénombre", "Tanaris" },
    Horde = { "Mulgore", "Durotar", "Orgrimmar", "auberge", "Clairières de Tirisfal", "Tanaris" } }
ForeverRPDB.encounters.connu = { first = time() - 90000, last = time(), days = 2 }
ForeverRPDB.encounters.ami = { first = time() - 900000, last = time(), days = 5 }
local FACTION = { Dwarf = "Alliance", Gnome = "Alliance", NightElf = "Alliance", Human = "Alliance", Orc = "Horde", Troll = "Horde", Tauren = "Horde", Scourge = "Horde" }
local GESTURES = {}
for gesture in ONLY:gmatch("%a+") do GESTURES[#GESTURES + 1] = gesture end
local lines = {}
for i = 1, COUNT do
    FRP.identity().tone = FRP.TONES[(i - 1) % 4 + 1]
    playerSex = i % 5 == 0 and 3 or 2
    FRP.lastSnapshot = { skills = any({ { [164] = 60, [186] = 86 }, {}, { [182] = 80, [356] = 70 } }) }
    -- One step further at each round of tones and gestures: every race meets them all.
    playerRace = RACE ~= "" and RACE or SPEAKERS[(i + math.floor((i - 1) / 36)) % #SPEAKERS + 1]
    myClass = any(CLASSES[playerRace])
    local faction = FACTION[playerRace] or any({ "Alliance", "Horde" })
    local place = any(PLACES[faction])
    if place == "auberge" then resting, indoors, zoneName = true, true, "Loch Modan" else resting, indoors, zoneName = place == "Forgefer" or place == "Orgrimmar", false, place end
    mounted = not resting and math.random() < 0.12
    gameHour = any({ 7, 13, 20, 23 })
    -- Each tone, then each gesture in turn: no pair is left out by chance.
    local gesture, target, who = GESTURES[math.floor((i - 1) / 4) % #GESTURES + 1], nil, nil
    if gesture == "npc" or (gesture == "thanks" or gesture == "farewell") and math.random() < 0.5 then
        local n = any(NPCS)
        target = { name = n[1], sex = n[2], npc = true, role = n[3], welcome = math.random() < 0.4 }
        who = "PNJ " .. n[3] .. (target.welcome and "+" or "")
    else
        local p = any(PEOPLE[faction])
        local known = gesture == "present" and "inconnu" or gesture == "friend" and "ami" or any({ "inconnu", "connu", "ami" })
        target = { name = p[1], sex = p[2], race = p[3], class = any(CLASSES[p[3]]), guid = known, level = any({ 8, 20, 20, 40 }) }
        who = ("%s %s %s %s"):format(p[3], target.class, known, target.level ~= 20 and "niv" .. target.level or "")
    end
    local line, pieces = FRP.chooseLine(gesture, target)
    FRP.markPieces(pieces)
    lines[i] = ("%d %s %s/%s%s [%s; %s %dh%s] %s"):format(i, playerRace, FRP.identity().tone:sub(1, 3), gesture:sub(1, 5), playerSex == 3 and "/F" or "", who, place, gameHour,
        mounted and " monté" or "", line)
end
OUTPUT = table.concat(lines, "\n")
