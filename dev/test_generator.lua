-- The line generator: the pieces one by one, then thousands of lines in random situations.
local FRP = FRP_NS
fire("ADDON_LOADED", "ForeverRP")
fire("PLAYER_LOGIN")

FRP.lastSnapshot = { skills = { [164] = 60, [186] = 86 } }
zoneName, gameHour = "Loch Modan", 14
local function any(list) return list[math.random(#list)] end

-- The French accents.
assert(FRP.accent("Dwarf", "rustre", "Je ne vous connais pas.") == "J'vous connais pas.")
assert(FRP.accent("Dwarf", "noble", "Je ne vous connais pas.") == "Je ne vous connais pas.")
assert(FRP.accent("Troll", "jovial", "Puis-je vous aider ? Je suis là !") == "Puis-je vous aider ? J'suis là !")
assert(FRP.accent("Dwarf", "rustre", "Voilà. Je creuse, je cogne.") == "Voilà. J'creuse, je cogne.")
assert(FRP.accent("NightElf", "rustre", "Je t'avais pas vu, là en bas.") == "Je ne t'avais pas vu, là en bas.")
assert(FRP.accent("NightElf", "rustre", "T'es pas du coin, toi.") == "Tu n'es pas du coin, toi.")
assert(FRP.accent("Tauren", "jovial", "Mille mercis !") == "Mille mercis.")

-- What is read about the target shows: speeches only fit whom they are about.
local function facts(gesture, target)
    local f = FRP.situation(gesture, target)
    return f
end
local f = facts("greet", { name = "Pim", sex = 2, race = "Gnome", class = "MAGE", level = 5, guid = "new" })
assert(f.gnome and f.mage and f.petit and f.jeune and f.inconnu and f.dehors and f.jour and f.forge and not f.connu and not f.auberge)
-- Just met: no longer a stranger, not an old acquaintance yet ("Tiens, encore toi" right after an introduction).
FRP.meet("Player-1-0009", "Pim")
assert(facts("greet", { name = "Pim", sex = 2, guid = "Player-1-0009" }).inconnu, "seen, not spoken to")
FRP.greeted("Player-1-0009")
f = facts("greet", { name = "Pim", sex = 2, guid = "Player-1-0009" })
assert(not f.inconnu and not f.connu)
ForeverRPDB.encounters["Player-1-0009"].first = time() - 7200
assert(facts("greet", { name = "Pim", sex = 2, guid = "Player-1-0009" }).connu)
-- An inn outside the cities, or named so inside one.
resting = true
assert(facts("greet", { name = "Pim", sex = 2, guid = "new" }).auberge)
zoneName = "Forgefer"
f = facts("greet", { name = "Pim", sex = 2, guid = "new" })
assert(f.ville and not f.auberge)
resting, zoneName = false, "Loch Modan"

-- NPC: role from the line under the name, else from the name; a city's name is not a trade.
assert(FRP.roleOf("Aubergiste") == "aubergiste" and FRP.roleOf("Maître des griffons") == "ecurie" and FRP.roleOf("Fournitures de pêche") == "pecheur")
assert(FRP.roleOf("Niveau 30", "Garde de Forgefer") == "garde" and FRP.roleOf("Fournitures de forge") == "forgeron" and FRP.roleOf("Marchande de pain") == "marchand")
assert(FRP.roleOf("Serveuse") == "aubergiste")
assert(FRP.roleOf("Écuries") == "ecurie" and FRP.roleOf("Citoyen de Forgefer") == nil and FRP.roleOf(secretwrap("Aubergiste")) == nil and FRP.roleOf(nil) == nil)
UnitIsPlayer = function() return false end
unitName, npcTitle, targetReaction = "Yanni", "Aubergiste", 6
local yanni = FRP.unitTarget("target")
assert(yanni.npc and yanni.role == "aubergiste" and yanni.welcome)
-- A guard has a function for a name.
unitName, npcTitle = "Garde de Forgefer", nil
local guard = FRP.unitTarget("target")
assert(guard.role == "garde" and guard.guard and not yanni.guard)
for _ = 1, 60 do
    local line = FRP.chooseLine("npc", guard)
    assert(not line:find("Forgefer.", 1, true) or not line:find("Garde de"), line)
    assert(not line:find("de le ") and not line:find("à le "), line)
end
UnitIsPlayer = function() return true end

-- Clicks in a row: never the same act twice running, nor the same line.
FRP.identity().tone = "rustre"
local lines, last = {}, nil
for _ = 1, 25 do
    local brenna = { name = "Brenna", sex = 3, race = "Dwarf", class = "PALADIN", guid = "new", full = "Brenna Ventegris" }
    local line, pieces = FRP.chooseLine("greet", brenna)
    FRP.sendGesture(brenna, { line = line, raw = pieces, text = line, channel = "EMOTE" })
    assert(pieces[1] ~= last and not lines[line], line)
    lines[line], last = true, pieces[1]
end

-- The player's own lines come first.
ForeverRPCharDB.lines = { greet = { "tape du pied devant {cible}." } }
assert(FRP.chooseLine("greet", { name = "Brenna", sex = 3 }) == "tape du pied devant Brenna.")
ForeverRPCharDB.lines = nil
-- Never a line the chat would refuse: a very long name leaves only the short ones.
local long = ("Élise"):rep(12)
for _ = 1, 100 do assert(#FRP.chooseLine("greet", { name = long, sex = 3 }) <= 255) end
-- What is worn, the weather, a fight just over, a return from the dead.
local function now_(flags) local f = FRP.situation("greet", { name = "Aldric" }) for flag, value in pairs(flags) do assert((f[flag] or false) == value, flag) end end
gear, resting, indoors = { 402, [5] = 403, [15] = 401, [16] = 205 }, false, false
now_({ cape = true, capuche = true, casque = false, coiffe = true, metal = true, arme = true, masse = true, epee = false, bouclier = false, gants = false })
gear = { 404, [16] = 220, [17] = 406 }
now_({ cape = false, capuche = false, casque = true, arme = false, bouclier = true })
weather = { type = 1, intensity = 0.3 }
now_({ pluie = true, neige = false })
indoors = true
now_({ pluie = false })
indoors, weather = false, { type = 2, intensity = 0 }
now_({ neige = false, aprescombat = false, revenant = false })
fire("PLAYER_REGEN_ENABLED")
now_({ aprescombat = true })
now = now + 61
now_({ aprescombat = false })
dead = true
fire("PLAYER_DEAD")
fire("PLAYER_REGEN_ENABLED") -- the fight ends with one's death
fire("PLAYER_ALIVE") -- the spirit is released
now_({ aprescombat = false, revenant = false })
dead = false
fire("PLAYER_UNGHOST")
now_({ revenant = true })
now = now + 601
now_({ revenant = false })

assert(#FRP.errors == 0, table.concat(FRP.errors, "\n"))
