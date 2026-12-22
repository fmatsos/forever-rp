-- Situations for sample.mjs. The character: Borin, dwarf paladin (or a woman, or a human), smith and miner.
local FRP = FRP_NS
fire("ADDON_LOADED", "ForeverRP")
fire("PLAYER_LOGIN")
math.randomseed(SEED)
local function any(list) return list[math.random(#list)] end
local PEOPLE = { { "Cheimy", 3, "NightElf" }, { "Faelar", 2, "NightElf" }, { "Aldric", 2, "Human" }, { "Élise", 3, "Human" },
    { "Pim", 2, "Gnome" }, { "Tilda", 3, "Gnome" }, { "Orik", 2, "Dwarf" }, { "Brenna", 3, "Dwarf" } }
local CLASSES = { NightElf = { "DRUID", "HUNTER", "PRIEST", "ROGUE", "WARRIOR" }, Human = { "MAGE", "WARLOCK", "PALADIN", "ROGUE", "PRIEST", "WARRIOR" },
    Gnome = { "MAGE", "WARLOCK", "ROGUE", "WARRIOR" }, Dwarf = { "PALADIN", "HUNTER", "PRIEST", "WARRIOR", "ROGUE" } }
local NPCS = { { "Yanni", 2, "aubergiste" }, { "Thalos", 2, "garde" }, { "Bengus", 2, "forgeron" }, { "Marla", 3, "marchand" }, { "Grumnus", 2, "maitre" },
    { "Ulfa", 3, "ecurie" }, { "Rold", 2, "pecheur" }, { "Soley", 3, "banquier" }, { "Edda", 3, "none" } }
local PLACES = { "Loch Modan", "Dun Morogh", "Forgefer", "auberge", "Bois de la Pénombre", "Tanaris" }
ForeverRPDB.encounters.connu = { first = time() - 90000, last = time(), days = 2 }
ForeverRPDB.encounters.ami = { first = time() - 900000, last = time(), days = 5 }
local lines = {}
for i = 1, COUNT do
    FRP.identity().tone = FRP.TONES[(i - 1) % 4 + 1]
    playerSex = i % 5 == 0 and 3 or 2
    FRP.lastSnapshot = { skills = any({ { [164] = 60, [186] = 86 }, {}, { [182] = 80, [356] = 70 } }) }
    local place = any(PLACES)
    if place == "auberge" then resting, indoors, zoneName = true, true, "Loch Modan" else resting, indoors, zoneName = place == "Forgefer", false, place end
    mounted = not resting and math.random() < 0.12
    gameHour = any({ 7, 13, 20, 23 })
    local gesture, target, who = any({ "greet", "greet", "present", "npc" }), nil, nil
    if gesture == "npc" then
        local n = any(NPCS)
        target = { name = n[1], sex = n[2], npc = true, role = n[3], welcome = math.random() < 0.4 }
        who = "PNJ " .. n[3] .. (target.welcome and "+" or "")
    else
        local p = any(PEOPLE)
        local known = gesture == "present" and "inconnu" or any({ "inconnu", "connu", "ami" })
        target = { name = p[1], sex = p[2], race = p[3], class = any(CLASSES[p[3]]), guid = known, level = any({ 8, 20, 20, 40 }) }
        who = ("%s %s %s %s"):format(p[3], target.class, known, target.level ~= 20 and "niv" .. target.level or "")
    end
    local line, pieces = FRP.chooseLine(gesture, target)
    FRP.markPieces(pieces)
    lines[i] = ("%d %s/%s%s [%s; %s %dh%s] %s"):format(i, FRP.identity().tone:sub(1, 3), gesture:sub(1, 4), playerSex == 3 and "/F" or "", who, place, gameHour,
        mounted and " monté" or "", line)
end
OUTPUT = table.concat(lines, "\n")
