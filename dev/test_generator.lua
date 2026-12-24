-- The line generator: the pieces one by one, then thousands of lines in random situations.
local FRP = FRP_NS
fire("ADDON_LOADED", "ForeverRP")
fire("PLAYER_LOGIN")

FRP.lastSnapshot = { skills = { [164] = 60, [186] = 86 } }
zoneName, gameHour = "Loch Modan", 14
local function any(list) return list[math.random(#list)] end

-- The French accents.
assert(FRP.accent("Dwarf", "rough", "Je ne vous connais pas.") == "J'vous connais pas.")
assert(FRP.accent("Dwarf", "noble", "Je ne vous connais pas.") == "Je ne vous connais pas.")
assert(FRP.accent("Troll", "jovial", "Puis-je vous aider ? Je suis là !") == "Puis-je vous aider ? J'suis là !")
assert(FRP.accent("Dwarf", "rough", "Voilà. Je creuse, je cogne.") == "Voilà. J'creuse, je cogne.")
assert(FRP.accent("NightElf", "rough", "Je t'avais pas vu, là en bas.") == "Je ne t'avais pas vu, là en bas.")
assert(FRP.accent("NightElf", "rough", "T'es pas du coin, toi.") == "Tu n'es pas du coin, toi.")
assert(FRP.accent("Tauren", "jovial", "Mille mercis !") == "Mille mercis.")

-- What is read about the target shows: speeches only fit whom they are about.
local function facts(gesture, target)
    local f = FRP.situation(gesture, target)
    return f
end
local f = facts("greet", { name = "Pim", sex = 2, race = "Gnome", class = "MAGE", level = 5, guid = "new" })
assert(f.gnome and f.mage and f.short and f.younger and f.stranger and f.outdoors and f.day and f.smithing and not f.known and not f.inn)
-- Just met: no longer a stranger, not an old acquaintance yet ("Tiens, encore toi" right after an introduction).
FRP.meet("Player-1-0009", "Pim")
assert(facts("greet", { name = "Pim", sex = 2, guid = "Player-1-0009" }).stranger, "seen, not spoken to")
FRP.greeted("Player-1-0009")
f = facts("greet", { name = "Pim", sex = 2, guid = "Player-1-0009" })
assert(not f.stranger and not f.known)
ForeverRPDB.encounters["Player-1-0009"].first = time() - 7200
assert(facts("greet", { name = "Pim", sex = 2, guid = "Player-1-0009" }).known)
-- An inn outside the cities, or named so inside one.
resting = true
assert(facts("greet", { name = "Pim", sex = 2, guid = "new" }).inn)
zoneName = "Forgefer"
f = facts("greet", { name = "Pim", sex = 2, guid = "new" })
assert(f.city and not f.inn)
resting, zoneName = false, "Loch Modan"

-- NPC: role from the line under the name, else from the name; a city's name is not a trade.
assert(FRP.roleOf("Aubergiste") == "innkeeper" and FRP.roleOf("Maître des griffons") == "stables" and FRP.roleOf("Fournitures de pêche") == "fisher")
assert(FRP.roleOf("Niveau 30", "Garde de Forgefer") == "guard" and FRP.roleOf("Fournitures de forge") == "smith" and FRP.roleOf("Marchande de pain") == "merchant")
assert(FRP.roleOf("Serveuse") == "innkeeper")
assert(FRP.roleOf("Écuries") == "stables" and FRP.roleOf("Citoyen de Forgefer") == nil and FRP.roleOf(secretwrap("Aubergiste")) == nil and FRP.roleOf(nil) == nil)
UnitIsPlayer = function() return false end
unitName, npcTitle, targetReaction = "Yanni", "Aubergiste", 6
local yanni = FRP.unitTarget("target")
assert(yanni.npc and yanni.role == "innkeeper" and yanni.welcome)
-- A guard has a function for a name.
unitName, npcTitle = "Garde de Forgefer", nil
local guard = FRP.unitTarget("target")
assert(guard.role == "guard" and guard.guard and not yanni.guard)
for _ = 1, 60 do
    local line = FRP.chooseLine("npc", guard)
    assert(not line:find("Forgefer.", 1, true) or not line:find("Garde de"), line)
    assert(not line:find("de le ") and not line:find("à le "), line)
end
UnitIsPlayer = function() return true end

-- Clicks in a row: never the same act twice running, nor the same line.
FRP.identity().tone = "rough"
local lines, last = {}, nil
for _ = 1, 25 do
    local brenna = { name = "Brenna", sex = 3, race = "Dwarf", class = "PALADIN", guid = "new", full = "Brenna Ventegris" }
    local line, pieces = FRP.chooseLine("greet", brenna)
    FRP.sendGesture(brenna, { line = line, raw = pieces, text = line, channel = "EMOTE" })
    assert(pieces[1] ~= last and not lines[line], line)
    lines[line], last = true, pieces[1]
end

-- The player's own lines come first.
ForeverRPCharDB.lines = { greet = { "tape du pied devant {target}." } }
assert(FRP.chooseLine("greet", { name = "Brenna", sex = 3 }) == "tape du pied devant Brenna.")
ForeverRPCharDB.lines = nil
-- Never a line the chat would refuse: a very long name leaves only the short ones.
local long = ("Élise"):rep(12)
for _ = 1, 100 do assert(#FRP.chooseLine("greet", { name = long, sex = 3 }) <= 255) end
-- What is worn, the weather, a fight just over, a return from the dead.
local function now_(flags) local f = FRP.situation("greet", { name = "Aldric" }) for flag, value in pairs(flags) do assert((f[flag] or false) == value, flag) end end
gear, resting, indoors = { 402, [5] = 403, [15] = 401, [16] = 205 }, false, false
now_({ cloak = true, hood = true, helmet = false, headgear = true, metal = true, weapon = true, mace = true, sword = false, shield = false, gloves = false })
gear = { 404, [16] = 220, [17] = 406 }
now_({ cloak = false, hood = false, helmet = true, weapon = false, shield = true })
weather = { type = 1, intensity = 0.3 }
now_({ rain = true, snow = false })
indoors = true
now_({ rain = false })
indoors, weather = false, { type = 2, intensity = 0 }
now_({ snow = false, afterfight = false, returned = false })
fire("PLAYER_REGEN_ENABLED")
now_({ afterfight = true })
now = now + 61
now_({ afterfight = false })
dead = true
fire("PLAYER_DEAD")
fire("PLAYER_REGEN_ENABLED") -- the fight ends with one's death
fire("PLAYER_ALIVE") -- the spirit is released
now_({ afterfight = false, returned = false })
dead = false
fire("PLAYER_UNGHOST")
now_({ returned = true })
now = now + 601
now_({ returned = false })

assert(#FRP.errors == 0, table.concat(FRP.errors, "\n"))
