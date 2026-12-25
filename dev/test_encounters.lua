-- What is kept of the players met: class, first and latest place and time, groups, dungeons, raids, battlegrounds (Encounters.lua).
local FRP = FRP_NS
local clock = 1766300000
function time(at) return at and os.time(at) or clock end
fire("ADDON_LOADED", "ForeverRP")
fire("PLAYER_LOGIN")
fire("PLAYER_ENTERING_WORLD")
runTimers()
local known = ForeverRPCharDB.encounters
targetClass = "MAGE" -- of whoever is in the group

-- The first place stays, the latest one follows.
local BRENNA, ORIK, PIM = "Player-1-0201", "Player-1-0202", "Player-1-0203"
zoneName = "Loch Modan"
FRP.meet(BRENNA, "Brenna Clairval", "MAGE")
clock, zoneName = clock + 7200, "Tanaris"
FRP.meet(BRENNA, "Brenna Clairval")
local b = known[BRENNA]
assert(b.class == "MAGE" and b.first == clock - 7200 and b.firstZone == "Loch Modan" and b.last == clock and b.zone == "Tanaris" and not b.group)
FRP.meet(ORIK, "Orik Ventegris")
assert(known[ORIK].class == "PALADIN", "asked to the client")

-- A group: "party1", "party2"... are these; in a dungeon nobody can be read.
local party, hidden = { BRENNA }, false
local guidOf, nameOf = UnitGUID, UnitName
local function at(unit) return party[tonumber(tostring(unit):match("^party(%d+)$") or tostring(unit):match("^raid(%d+)$") or 0)] end
function UnitGUID(unit) return at(unit) or guidOf(unit) end
function UnitName(unit) if at(unit) then return known[at(unit)] and known[at(unit)].name:match("^%S+") or "Pim" end return nameOf(unit) end
local fullOf = UnitNameUnmodified
function UnitNameUnmodified(unit)
    if not at(unit) then return fullOf(unit) end
    local e, name = known[at(unit)], UnitName(unit)
    return name, name ~= UNKNOWNOBJECT and e and e.name:match("^%S+ (.+)$") or nil
end
function GetNumGroupMembers() return #party > 0 and #party + 1 or 0 end
C_Secrets.ShouldUnitIdentityBeSecret = function(unit) return hidden and at(unit) ~= nil end
fire("GROUP_ROSTER_UPDATE")
assert(b.close and b.group.at == clock and b.group.place == "Tanaris" and not b.dungeon)
local grouped = clock
clock, hidden, instanceType, zoneName = clock + 600, true, "party", "Les Mortemines"
function GetInstanceInfo() return instanceType == "none" and "Royaumes de l'Est" or zoneName, instanceType end
fire("PLAYER_ENTERING_WORLD")
runTimers()
assert(b.dungeon.at == clock and b.dungeon.place == "Les Mortemines" and b.zone == "Les Mortemines" and b.group.at == grouped, "known from before the door")
party = { BRENNA, PIM } -- joined inside, unreadable: known on the way out
fire("GROUP_ROSTER_UPDATE")
assert(not known[PIM])
clock, hidden, instanceType, zoneName = clock + 3600, false, "none", "Marche de l'Ouest"
fire("PLAYER_ENTERING_WORLD")
runTimers()
assert(known[PIM].dungeon.place == "Les Mortemines" and known[PIM].group.place == "Marche de l'Ouest" and not known[ORIK].dungeon)
-- Another group, later, has not been in that dungeon.
party = { ORIK }
fire("GROUP_ROSTER_UPDATE")
assert(known[ORIK].group and not known[ORIK].dungeon)
instanceType = "raid"
fire("PLAYER_ENTERING_WORLD")
runTimers()
assert(known[ORIK].raid and not known[ORIK].dungeon and not b.raid)
instanceType, party = "none", {}
fire("PLAYER_ENTERING_WORLD")
runTimers()

-- A battleground: nothing until the match is over; then everybody on the table, who are no acquaintances for that.
local ZED = "Player-1-0204"
instanceType, zoneName, matchState, clock = "pvp", "Goulet des Chanteguerres", 3, clock + 60
scores = { { name = "Zed Passant", guid = ZED }, { name = "Brenna Clairval", guid = BRENNA, class = "MAGE" } }
party = { ZED }
fire("GROUP_ROSTER_UPDATE")
fire("UPDATE_BATTLEFIELD_SCORE")
runTimers()
assert(not known[ZED] and not b.battleground, "secret, and no group of one's own")
matchState = 5
fire("PVP_MATCH_COMPLETE")
runTimers()
assert(known[ZED].battleground.place == "Goulet des Chanteguerres" and known[ZED].days == 0 and not known[ZED].group and not known[ZED].close)
assert(b.battleground.at == clock and b.days >= 1)
FRP.greeted(ZED)
assert(FRP.isStranger(ZED), "only crossed")
instanceType, party = "none", {}
FRP.meet(ZED, "Zed Passant")
assert(known[ZED].days == 1 and FRP.isStranger(ZED) and known[ZED].firstZone == "Goulet des Chanteguerres")
FRP.greeted(ZED)
assert(not FRP.isStranger(ZED))

-- The list says it all; too full, it loses first those one has only crossed.
date = os.date
local text = select(2, FRP.aboutPerson(FRP.findPeople("brenna")[1].e))
for _, part in ipairs({ "Brenna Clairval - Mage", "Loch Modan", "Goulet des Chanteguerres", "Marche de l'Ouest", "Les Mortemines", os.date("%d/%m/%Y %H:%M", b.first) }) do
    assert(text:find(part, 1, true), part .. " not in " .. text)
end
for i = 1, 520 do known["Player-2-" .. i] = { first = clock, last = clock + 10, days = 0, name = "Passant " .. i } end
fire("PLAYER_LOGIN")
local n = 0
for _ in pairs(known) do n = n + 1 end
assert(n == 500 and known[BRENNA] and known[ORIK] and known[PIM] and known[ZED])
-- Who was not there has not been there.
local ALDRIC, CORA = "Player-1-0205", "Player-1-0206"
local function names(guid) return ({ [ALDRIC] = "Aldric", [CORA] = "Cora" })[guid] end
function UnitName(unit)
    local guid = at(unit)
    if not guid then return nameOf(unit) end
    return names(guid) or known[guid] and known[guid].name:match("^%S+") or "Pim"
end
local function travel(kind, zone)
    instanceType, zoneName, hidden, clock = kind, zone, kind ~= "none", clock + 60
    fire("PLAYER_ENTERING_WORLD")
    runTimers()
end
local function gather(...) party = { ... } fire("GROUP_ROSTER_UPDATE") end
travel("none", "Hurlevent")
gather(ALDRIC, CORA)
absent.party1 = true
travel("party", "Gnomeregan")
assert(not known[ALDRIC].dungeon and known[ALDRIC].zone == "Hurlevent" and known[CORA].dungeon.place == "Gnomeregan", "one stayed in town")
travel("none", "Dun Morogh")
absent.party1 = nil
assert(not known[ALDRIC].dungeon, "in sight again, but outside")
travel("party", "Gnomeregan")
known[ALDRIC].dungeon = nil
absent.party1 = true
fire("PLAYER_REGEN_DISABLED")
assert(not known[ALDRIC].dungeon)
absent.party1 = nil
fire("PLAYER_REGEN_DISABLED")
assert(known[ALDRIC].dungeon, "come later, seen in a fight")
-- One leaves inside, another comes: nothing is known any more of who is who, until one is out.
known[ALDRIC].raid, known[CORA].raid = nil, nil
gather(CORA)
gather(CORA, BRENNA)
b.raid = nil
travel("raid", "Coeur du Magma")
assert(not known[ALDRIC].raid and not b.raid)
travel("none", "Steppes ardentes")
assert(known[CORA].raid.place == "Coeur du Magma" and b.raid and not known[ALDRIC].raid, "read on the way out")
-- Out of the door, before the client has settled: whoever stands there was not inside.
gather(CORA)
absent.party1 = true
travel("party", "Ombrecroc")
known[CORA].dungeon = nil
absent.party1, instanceType, hidden = nil, "none", false
fire("GROUP_ROSTER_UPDATE")
assert(not known[CORA].dungeon)
travel("none", "Hurlevent")
assert(not known[CORA].dungeon)
-- The group the game puts together for a battleground is not one's own, on either side of the loading screen.
instanceGroup = true
known[ALDRIC].group = nil
gather(ALDRIC)
assert(not known[ALDRIC].group)
instanceGroup = false
gather()

-- From a dungeon to a battleground and back: who is in the group is not taken for granted any more.
gather(ALDRIC)
travel("party", "Ombrecroc")
travel("pvp", "Goulet des Chanteguerres")
known[ALDRIC].dungeon, party = nil, { CORA }
travel("party", "Ombrecroc")
assert(not known[ALDRIC].dungeon)
travel("none", "Hurlevent")
gather()

-- A name the client does not know yet: the one known stays, a newcomer waits.
local realName = UnitName
b.note = "Fidèle."
function UnitName(unit) return at(unit) and UNKNOWNOBJECT or realName(unit) end
local LENA = "Player-1-0207"
gather(BRENNA, LENA)
assert(b.name == "Brenna Clairval" and not known[LENA] and b.note)
function UnitName(unit) return at(unit) == LENA and "Lena" or realName(unit) end
fire("UNIT_NAME_UPDATE", "party2")
runTimers()
assert(known[LENA].name:find("^Lena") and known[LENA].group)
gather()
UnitName = nameOf

-- Crossed long ago, met today: no old acquaintance for that. Their class comes from the table, a name known stays.
local ODO = "Player-1-0208"
local infoOf = GetPlayerInfoByGUID
GetPlayerInfoByGUID = function() end
instanceType, zoneName, matchState = "pvp", "Bassin d'Arathi", 5
scores = { { name = "Odo Passant", guid = ODO, class = "MAGE" }, { name = "Brenna-Ailleurs", guid = BRENNA, class = "MAGE" } }
fire("PVP_MATCH_COMPLETE")
assert(known[ODO].class == "MAGE" and known[ODO].battleground and b.name == "Brenna Clairval", "at once")
GetPlayerInfoByGUID, instanceType = infoOf, "none"
runTimers()
clock = clock + 2 * 86400
FRP.meet(ODO, "Odo Passant")
FRP.greeted(ODO)
local function knownNow() return FRP.situation("greet", { name = "Odo", sex = 2, guid = ODO }).known end
assert(not knownNow())
clock = clock + 7200
assert(knownNow() and known[ODO].first < known[ODO].met)

-- A search is not misled by what it has made ready before.
assert(#FRP.findPeople("arathi odo") == 1 and #FRP.findPeople("jongleur") == 0)
known[ODO].note = "Jongleur."
assert(#FRP.findPeople("jongleur") == 1)
clock, zoneName = clock + 60, "Orneval"
FRP.meet(ODO, "Odo Passant")
assert(#FRP.findPeople("orneval odo") == 1)

-- Kept as long as one chooses, longer after a group; nothing goes before the next login.
local DAY = 86400
local function kept(settings, days, group)
    ForeverRPDB.settings = settings
    ForeverRPCharDB.encounters = { ["Player-1-0301"] = { first = 1, last = clock - days * DAY, days = 1, name = "Lena", group = group and { at = 1 } } }
    fire("PLAYER_LOGIN")
    return next(ForeverRPCharDB.encounters) ~= nil
end
assert(kept(nil, 59) and not kept(nil, 61) and kept(nil, 300, true) and not kept(nil, 366, true))
assert(kept({ keepMet = 0 }, 4000) and not kept({ keepMet = 30 }, 31) and kept({ keepMet = 30 }, 31, true) and not kept({ keepGrouped = 90 }, 91, true))
ForeverRPDB.settings = nil
local crowd = {}
for i = 1, 500 do crowd["Player-3-" .. i] = { first = 1, last = clock, days = 1, name = "Foule" } end
crowd["Player-1-0302"] = { first = 1, last = clock - 200 * DAY, days = 1, name = "Lena", group = { at = 1 } }
ForeverRPCharDB.encounters = crowd
crowd["Player-1-0303"] = { first = 1, last = 1, days = 0, name = "Odo", note = "Chante faux." }
crowd["Player-1-0304"] = { first = 1, last = 1, days = 1, name = "Pim", rating = 0.5 }
fire("PLAYER_LOGIN")
assert(crowd["Player-1-0303"] and crowd["Player-1-0304"], "what the player has written never goes by itself")
assert(crowd["Player-1-0302"], "one of the group stays when there are too many")
crowd = {}
for i = 1, 510 do crowd["Player-3-" .. i] = { first = 1, last = i, days = 1, name = "Foule", rating = 4 } end
ForeverRPCharDB.encounters = crowd
fire("PLAYER_LOGIN")
assert(crowd["Player-3-1"] and crowd["Player-3-510"], "however many are rated")
DECIMAL_SEPERATOR = ","
assert(FRP.ratingText(3.5) == "3,5/5" and FRP.ratingText(4) == "4/5")
DECIMAL_SEPERATOR = nil
assert(#FRP.errors == 0, table.concat(FRP.errors, "\n"))
