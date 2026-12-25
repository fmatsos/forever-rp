-- The turns of a life (Turns.lua): hearth, first ride, duels; the last page and the mourning of Hardcore; one's own tongue.
local FRP = FRP_NS
local day_ = "2026-12-24"
function date(format) return format == "%Y-%m-%d" and day_ or "2026-12-24 12:00:00" end
local function tones(text) local list = {} for _, tone in ipairs(FRP.TONES) do list[tone] = { text } end return list end
local D = FRP.DRAFTS.fr
D.hearth, D.mount = tones("{place}. Foyer."), tones("En selle.")
D.duel_won, D.duel_lost, D.duel_mortal, D.mourning = tones("{names}, vaincu."), tones("{names}, vainqueur."), tones("{names}, mort au duel."), tones("{names} n'est plus.")
D.last = { opening = { "Une autre main." }, closing = { "Livre clos." }, creature = { "{killer}. Une bête." }, pack = { "{killer}. En nombre." }, player = { "Un ennemi." },
    fall = { "Une chute." }, drowning = { "L'eau." }, fire = { "Le feu." }, slime = { "La vase." }, fatigue = { "Le large." }, unknown = { "Nul ne sait." } }
FRP.MOMENTS.fr, FRP.FRAMES.fr.page = {}, nil -- the texts bare, even told twice
fire("ADDON_LOADED", "ForeverRP")
fire("PLAYER_LOGIN")
mounted = false
fire("PLAYER_ENTERING_WORLD", true, false)
runTimers()
local function entries() local j = FRP.journal() local d = j[#j] return d and d.entries or {} end
local function last() local list = entries() return list[#list] end
local count = #entries()
local function added() local n = #entries() - count count = #entries() return n end

-- The hearth: each inn once.
fire("HEARTHSTONE_BOUND") runTimers()
assert(added() == 1 and last().text == "Taverne du Brasseur. Foyer." and last().draft.kind == "hearth" and last().draft.place == "Taverne du Brasseur", last() and last().text)
fire("HEARTHSTONE_BOUND") runTimers()
assert(added() == 0)

-- The first ride, once; nothing for whoever could already ride.
assert(ForeverRPCharDB.rode == false)
fire("PLAYER_MOUNT_DISPLAY_CHANGED")
assert(added() == 0, "dismounted")
mounted = true fire("PLAYER_MOUNT_DISPLAY_CHANGED")
assert(added() == 1 and last().text == "En selle.")
fire("PLAYER_MOUNT_DISPLAY_CHANGED")
assert(added() == 0)
mounted = false
ForeverRPCharDB.rode, collectedMounts = nil, { [6] = true }
fire("PLAYER_ENTERING_WORLD", false, true) runTimers()
assert(ForeverRPCharDB.rode == true)
added()

-- Duels: only one's own, by the sentence of the client.
local me = UnitName("player")
local function system(text) fire("CHAT_MSG_SYSTEM", text) runTimers() end
system("Aldric a triomphé de Brenna lors d'un duel")
assert(added() == 0, "somebody else's")
system(me .. " a triomphé de Aldric Ventegris lors d'un duel")
assert(added() == 1 and last().text == "Aldric, vaincu.", last().text)
system("Aldric s'enfuit de son duel contre " .. me)
assert(added() == 0, "one a day of each kind")
system(FRP.fullName("player") .. " s'enfuit de son duel contre Aldric")
assert(added() == 1 and last().text == "Aldric, vainqueur.", last().text)
fire("CHAT_MSG_SYSTEM", secretwrap("x")) system("Bienvenue.")
assert(added() == 0)

-- To the death, and the news of a death: only of someone one had met, once.
hardcore = true
day_ = "2026-12-25"
fire("DUEL_TO_THE_DEATH_REQUESTED", "Aldric Ventegris") -- declined; then a friendly one, with him, who stands there
unitName = "Aldric" system(me .. " a triomphé de Aldric lors d'un duel")
assert(last().text == "Aldric, vaincu.", last().text)
count = #entries()
unitName = "Nobody"
fire("DUEL_TO_THE_DEATH_REQUESTED", "Zed Lefourbe")
system(me .. " a triomphé de Zed lors d'un duel")
assert(added() == 1 and last().text == "Zed, mort au duel." and last().draft.names[1] == "Zed", last().text)
ForeverRPCharDB.encounters["Player-1-0042"] = { first = 1, last = 2, days = 1, close = true, name = "Lena Clairval" }
ForeverRPCharDB.encounters["Player-1-0043"] = { first = 1, last = 2, days = 1, name = "Odo Passant" }
fire("HARDCORE_DEATHS", "|Hplayer:Odo-Passant|h[Odo Passant]|h a trouvé la mort au niveau 9.") -- targeted once
fire("HARDCORE_DEATHS", "|Hplayer:Inconnu|h[Inconnu]|h a trouvé la mort au niveau 9.")
assert(added() == 0)
for _ = 1, 2 do fire("HARDCORE_DEATHS", "|Hplayer:Lena-Clairval|h[Lena Clairval]|h a trouvé la mort au niveau 12.") end
assert(added() == 1 and last().text == "Lena n'est plus." and last().draft.names[1] == "Lena" and ForeverRPCharDB.encounters["Player-1-0042"].dead)

-- The last page: at once, in another hand; a ghost writes nothing more, and makes no gesture.
deathBlows = { { sourceGUID = "Creature-0-1-2-3-1109-AA", sourceName = "Loup", timestamp = 50, sourceFlags = 2632 } }
dead = true fire("PLAYER_DEAD") runTimers()
assert(added() == 1 and last().text == "Une autre main. Loup. Une bête. Livre clos." and last().draft.kind == "last", last().text)
fire("PLAYER_ALIVE") fire("PLAYER_LOGOUT") runTimers()
hearth = "Ailleurs" fire("HEARTHSTONE_BOUND") runTimers()
assert(added() == 0)
-- Moved to another ruleset, one lives again: the journal goes on.
hardcore, dead = false, false
fire("PLAYER_UNGHOST") runTimers()
assert(added() == 0)
hearth = "Encore ailleurs" fire("HEARTHSTONE_BOUND") runTimers()
assert(added() == 1)
-- Gone at once: written on the way out, even without a cause.
hardcore, deathBlows = true, {}
dead = true fire("PLAYER_DEAD") fire("PLAYER_LOGOUT")
assert(added() == 1 and last().text == "Une autre main. Nul ne sait. Livre clos.", last().text)
runTimers()
assert(added() == 0)
hardcore, dead = false, false

-- One's own tongue: with one's own people, as often as chosen, only for what is said.
local _, race = UnitRace("player")
local kin, other = { name = "Thrain", full = "Thrain", guid = "Player-1-0050", sex = 2, race = race }, { name = "Lena", full = "Lena", guid = "Player-1-0051", sex = 3, race = "Human" }
local function draws(target, n) local k = 0 for _ = 1, n do local p = FRP.prepareGesture("greet", target) if p.tongue then k = k + 1 assert(p.channel == "SAY" and p.tongue[2] == 6 and p.text) end end return k end
assert(draws(kin, 100) == 0, "off at first")
ForeverRPDB.settings = { tongue = "many" }
assert(draws(kin, 200) > 120 and draws(other, 100) == 0)
languages[2] = nil
assert(draws(kin, 50) == 0 and not FRP.tongue(), "a human has none")
assert(#FRP.errors == 0, table.concat(FRP.errors, "\n"))
