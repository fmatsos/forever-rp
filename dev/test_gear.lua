-- Deaths told by their cause, books read, famous and fine gear: one's own and another player's.
local FRP = FRP_NS
local day_ = "2026-11-21"
function date(format) return format == "%Y-%m-%d" and day_ or "2026-11-21 12:00:00" end
local function tones(text) local list = {} for _, tone in ipairs(FRP.TONES) do list[tone] = { text } end return list end
FRP.MOMENTS.fr, FRP.FRAMES.fr = nil, nil
FRP.DEATHS.fr = {}
for _, cause in ipairs({ "fall", "drowning", "fire", "slime", "fatigue", "player" }) do FRP.DEATHS.fr[cause] = tones("Cause " .. cause .. ".") end
FRP.DEATHS.fr.creature, FRP.DEATHS.fr.pack = tones("{killer}. Seul."), tones("{killer}. En bande.")
FRP.DEATHS.fr.beast = tones("{killer}. Une bête.")
function UnitTokenFromGUID(guid) return guid == "Creature-0-1-2-3-1109-AA" and nearby and "nameplate1" or nil end
function UnitCreatureType() return "Bête", 1 end
FRP.BOOKS.fr = { [25329] = { name = "Kurdran Marteau-Hardi", "Rude.", "Lu : {title}." }, [7] = { name = "Un livre", "r", "n", "m", "Jovial." }, [8] = { name = "B", "b", "b." }, [9] = { name = "C", "c", "c." } }
FRP.GEAR.fr = { [7230] = { note = { "r", "{item}. Enfin." }, say = { "r", "Le marteau de Smite ?" } } }
FRP.FINE.fr = { sword = { note = { { "r" }, { "n" }, { "m" }, { "{item}. Une lame." } }, say = { { "r" }, { "{item}. Belle épée." } } } }
gear = { [16] = 100 }
bags = { 500 }
C_Item.GetItemCount = function(id) return id == 19019 and 1 or 0 end -- at the bank
local quality = { [100] = 3, [7230] = 3, [200] = 3, [300] = 2, [400] = 4, [500] = 3, [600] = 3, [19019] = 5 }
local unknown = {}
local kinds = { [7230] = 5, [200] = 7, [300] = 7, [400] = 7 }
C_Item.GetItemInfo = function(id) if not unknown[id] then return "Objet " .. id, "", quality[id] end end
C_Item.GetItemInfoInstant = function(id) return id, "", "", "INVTYPE_WEAPON", 1, 2, kinds[id] or 7 end
fire("ADDON_LOADED", "ForeverRP")
fire("PLAYER_LOGIN")
fire("PLAYER_ENTERING_WORLD", true, false)
runTimers()
local function last() local j = FRP.journal() local d = j[#j] return d and d.entries[#d.entries] end
local function count() local n = 0 for _, d in ipairs(FRP.journal()) do n = n + #d.entries end return n end

-- Deaths.
local function die(...)
    deathBlows = { ... }
    if deathBlows[1] and not deathBlows[1].timestamp then deathBlows[1].timestamp = math.random() end
    dead = true
    fire("PLAYER_DEAD")
    runTimers()
    fire("PLAYER_ALIVE")
    dead = false
    fire("PLAYER_UNGHOST")
    return last().text
end
local days = 0
local wolf, boar
local function tomorrow() wolf.timestamp = wolf.timestamp + 100 boar.timestamp = wolf.timestamp - 2 days = days + 1 day_ = ("%d-%02d-%02d"):format(2027 + math.floor(days / 336), math.floor(days / 28) % 12 + 1, days % 28 + 1) end
wolf = { sourceGUID = "Creature-0-1-2-3-1109-AA", sourceName = "Déchireur", timestamp = 100, sourceFlags = 2632 }
boar = { sourceGUID = "Creature-0-1-2-3-157-BB", sourceName = "Broche-tripes", timestamp = 98 }
assert(die({ environmentalType = "Falling" }) == "Cause fall.", last().text)
wolf.timestamp = 101
assert(die(wolf, wolf):find("Déchireur. Seul.", 1, true) and last().draft.count == 2 and #last().text > 20, "again, and how: " .. last().text)
for environment, cause in pairs({ Lava = "fire", Fire = "fire", Drowning = "drowning", Slime = "slime", Fatigue = "fatigue" }) do
    tomorrow()
    assert(die({ environmentalType = environment }) == "Cause " .. cause .. ".", last().text)
end
tomorrow()
assert(die(wolf, boar) == "Déchireur. En bande.", last().text)
tomorrow()
boar.timestamp = wolf.timestamp - 50
assert(die(wolf, boar) == "Déchireur. Seul.", "the other one was long before")
-- The recap the client still has of the death before, and a totem in a player's hands.
tomorrow()
wolf.timestamp = wolf.timestamp - 100
assert(not die(wolf):find("Déchireur"))
tomorrow()
assert(die({ sourceGUID = "Creature-0-1-2-3-9-AA", sourceName = "Totem", sourceFlags = 4352 }) == "Cause player.", last().text)
nearby = true
local byKind = 0
for _ = 1, 15 do tomorrow() local text = die(wolf) assert(text == "Déchireur. Seul." or text == "Déchireur. Une bête.", text) if text:find("bête") then byKind = byKind + 1 end end
assert(byKind > 1 and byKind < 14, byKind)
nearby = false
-- The rain of that moment, not of the return; never the fight.
FRP.MOMENTS.fr = { rain = tones("Zorglub pluvieux."), afterfight = tones("Zorglub guerrier."), returned = tones("Zorglub revenu.") }
function IsIndoors() return false end
function IsResting() return false end
local weather, wet = { type = 1, intensity = 1 }, 0
C_Weather = { GetCurrentWeather = function() return weather end }
for _ = 1, 60 do
    tomorrow()
    ForeverRPCharDB.mentioned = nil
    fire("PLAYER_REGEN_ENABLED")
    weather.intensity = 1
    deathBlows, dead = { wolf }, true
    fire("PLAYER_DEAD")
    runTimers()
    weather.intensity, dead = 0, false
    fire("PLAYER_UNGHOST")
    assert(last().text:find("Déchireur") and not last().text:find("guerrier") and not last().text:find("revenu"), last().text)
    if last().text:find("pluvieux") then wet = wet + 1 end
end
assert(wet > 8, wet)
FRP.MOMENTS.fr, weather.intensity = nil, 0
tomorrow()
assert(die({ sourceGUID = "Player-1-0002", sourceName = "Aldric" }) == "Cause player." and not last().text:find("Aldric"))
-- What cannot be read is not told: the usual texts.
for _, blow in ipairs({ { sourceGUID = secretwrap("x"), sourceName = secretwrap("Zed") }, { environmentalType = "Boredom" }, { sourceGUID = "Creature-0-1-2-3-4-AA" }, false }) do
    tomorrow()
    local text = die(blow or nil)
    assert(#text > 10 and not text:find("Cause") and not text:find("Zed"), text)
end
C_DeathRecap.GetRecapEvents = function() error("closed") end
tomorrow()
assert(#die() > 10)

-- Books: once, by the object or by the title, on the first page only, three a day.
local titles, pages = "Kurdran Marteau-Hardi", 1
function ItemTextGetItem() return titles end
function ItemTextGetPage() return pages end
local realGUID, object = UnitGUID, "GameObject-0-28345-0-14439151-696295-2C3F29A121"
function UnitGUID(unit) if unit == "npc" then return object end return realGUID(unit) end
tomorrow()
local before = count()
fire("ITEM_TEXT_READY")
assert(count() == before + 1 and last().text == "Lu : Kurdran Marteau-Hardi." and last().draft.kind == "book" and last().draft.book == 25329, last().text)
fire("ITEM_TEXT_READY")
object, titles = nil, "Kurdran Marteau-Hardi"
fire("ITEM_TEXT_READY")
titles = "Lettre simple"
fire("ITEM_TEXT_READY")
assert(count() == before + 1, "once, and only what is known")
titles, pages = "Un livre", 2
fire("ITEM_TEXT_READY")
assert(count() == before + 1)
pages = 1
for _, title in ipairs({ "Un livre", "B", "C" }) do titles = title fire("ITEM_TEXT_READY") end
assert(count() == before + 3, "three a day")
tomorrow()
fire("ITEM_TEXT_READY")
assert(count() == before + 4, "the one left out may be read again")

-- One's own gear: not what was worn when the addon came; the first time only.
tomorrow()
before = count()
local function wear(id) gear[16] = id fire("PLAYER_EQUIPMENT_CHANGED", 16) runTimers() end
wear(100)
assert(count() == before)
wear(7230)
assert(count() == before + 1 and last().text == "Objet 7230. Enfin." and last().draft.item == 7230, last().text)
wear(200)
assert(count() == before + 2 and last().text == "Objet 200. Une lame.", last().text)
wear(300)
wear(7230)
wear(500)
wear(19019)
assert(count() == before + 2, "neither a common one, nor the same again, nor what lay in the bags or at the bank")
-- A whole outfit: one page. Out of character it waits.
FRP.identity().status = "hrp"
wear(600)
assert(count() == before + 2)
FRP.identity().status = "rp"
gear[1], gear[5] = nil, 400
wear(600)
assert(count() == before + 3 and last().text == "Objet 400. Une lame.", last().text)
wear(100)
wear(600)
assert(count() == before + 3)
gear[5] = nil
wear(7230)
-- Told by others as long as it is worn.
local function told() for _, entry in ipairs(FRP.legend.all) do if entry.fact.id == "worn_7230" then return true end end return false end
local known
for _, fact in ipairs(FRP.CATALOG) do known = known or fact.id == "worn_7230" end
if known then
    for _, entry in ipairs(FRP.legend.all) do assert(not entry.text:find("{", 1, true), entry.text) end
    assert(told())
    assert(not ForeverRPCharDB.facts.worn_7230, "neither date nor history")
    wear(200)
    assert(not told())
end

-- Another's: once inspected, near, and not while the player inspects somebody.
local guid = "Player-1-0777"
function CanInspect() return true end
function UnitGUID(unit) if unit == "target" then return guid end return realGUID(unit) end
UnitIsPlayer = function() return true end
local clockNow = 100
function GetTime() return clockNow end
gear = { [16] = 7230 }
fire("PLAYER_TARGET_CHANGED")
fire("PLAYER_TARGET_CHANGED")
assert(inspections == 1 and not FRP.gearOf(guid))
fire("INSPECT_READY", "Player-1-0888")
runTimers()
assert(not FRP.gearOf(guid), "somebody else's inspection")
unknown[7230] = true
fire("INSPECT_READY", guid)
table.remove(timers)()
assert(not FRP.gearOf(guid) and #timers > 0, "the client has not told all")
unknown[7230] = nil
runTimers()
assert(FRP.gearOf(guid).id == 7230)
clockNow = 200
fire("PLAYER_TARGET_CHANGED")
assert(inspections == 1, "once per person")
local spoken, noticed = 0, 0
FRP.identity().tone = "noble"
for _ = 1, 400 do
    local line = FRP.chooseLine("greet", FRP.unitTarget("target"))
    if line:find("«") then spoken = spoken + 1 end
    if line:find("marteau de Smite") then noticed = noticed + 1 end
end
assert(noticed / spoken > 0.15 and noticed / spoken < 0.5, noticed .. "/" .. spoken)
guid, gear = "Player-1-0778", { [16] = 400 }
clockNow = 300
fire("PLAYER_TARGET_CHANGED")
fire("INSPECT_READY", guid)
runTimers()
local found
for _ = 1, 400 do found = found or FRP.chooseLine("greet", FRP.unitTarget("target")):find("Objet 400. Belle épée.", 1, true) end
assert(found)
guid, gear = "Player-1-0779", { [16] = 200 }
clockNow = 400
fire("PLAYER_TARGET_CHANGED")
fire("INSPECT_READY", guid)
runTimers()
assert(FRP.gearOf(guid) == nil, "a rare one of no renown is not worth a word")
InspectFrame = CreateFrame("Frame")
InspectFrame:Hide()
InspectFrame.unit = "target" -- the player has asked, the window waits
guid, clockNow = "Player-1-0780", 500
fire("PLAYER_TARGET_CHANGED")
assert(inspections == 3)
-- The frames: before, after, both or none, in the tone; nothing that repeats a word, the least heard first.
do
    local function list(...) return { rough = { "Rustre." }, mysterious = { "Autre." }, jovial = { "Autre." }, noble = { ... } } end
    FRP.FRAMES.fr = { book = { open = list("Me voilà lié[|e]."), close = list("Bien lu[|e].") }, say = { open = list("Avant.", "Devant.", "Quelle merveille !"), close = list("Ensuite.", "Finalement.", "Des merveilles.") } }
    local seen, n = {}, 0
    for _ = 1, 400 do
        local line = FRP.framed("say", "Une merveille.")
        assert(line:find("Une merveille.", 1, true) and select(2, line:gsub("erveille", "")) == 1 and not line:find("Rustre"), line)
        if not seen[line] then seen[line], n = true, n + 1 end
    end
    assert(n == 9 and seen["Une merveille."] and seen["Avant. Une merveille. Finalement."], n)
    for _ = 1, 60 do assert(FRP.framed("say", "Une épée ?"):find("%?$"), "nothing after a question") end
    for _ = 1, 40 do assert(not FRP.framed("book", ("x"):rep(400) .. "."):find("[%[%]|]"), "rendered") end
    assert(FRP.framed("death", "Lu.") == "Lu.")
    assert(#FRP.framed("say", ("x"):rep(198) .. ".") == 199, "no room left")
end
assert(#FRP.errors == 0, table.concat(FRP.errors, "\n"))
