-- Feasts, the people everyone knows, the places that have a name (World.lua).
local FRP = FRP_NS
local day = "2026-12-23"
local realDate = date
function date(format, at) return format == "%Y-%m-%d" and day or realDate(format, at) end
fire("ADDON_LOADED", "ForeverRP")
fire("PLAYER_LOGIN")
local function feasts(on)
    day = on
    local list = {}
    for flag in pairs(FRP.feasts()) do list[#list + 1] = flag end
    table.sort(list)
    return table.concat(list, " ")
end
assert(feasts("2026-12-14") == "" and feasts("2026-12-15") == "winterveil" and feasts("2027-01-01") == "winterveil" and feasts("2027-01-02") == "", feasts("2027-01-01"))
assert(feasts("2026-12-31") == "fireworks winterveil" and feasts("2027-02-11") == "darkmoon love lunar" and feasts("2027-06-20") == "" and feasts("2027-07-04") == "midsummer")
function GetCurrentRegion() return 1 end
feasts("2027-07-05")
assert(feasts("2027-07-04") == "fireworks midsummer", "in America only")
day = "2026-12-23"
assert(FRP.situation("greet", { name = "x", sex = 2 }).winterveil)

-- Someone everyone knows: words for them alone, in one's own tone, most of the time.
FRP.PEOPLE.fr = { [2784] = { "Salut, Magni le rude.", "Majesté du test." } }
assert(FRP.creatureId("Creature-0-1-2-3-2784-0000AB") == 2784 and FRP.creatureId("Player-1-0002") == nil)
local flags = FRP.situation("npc", { name = "Magni", sex = 2, npc = true, guid = "Creature-0-1-2-3-2784-0000AB" })
local personal, spoken = 0, 0
for _ = 1, 600 do
    local line = FRP.generate("npc", flags)
    if line:find("«", 1, true) then spoken = spoken + 1 end
    if line:find("Majesté du test") then personal = personal + 1 end
    assert(not line:find("Magni le rude"))
end
assert(personal / spoken > 0.45 and personal / spoken < 0.8, personal / spoken)

-- A place with a name: once, after a moment there, not at the login, two a day.
local place = "Kharanos"
function GetSubZoneText() return place end
local function spot(name) return { name = name, name .. " rustre.", name .. " noble.", name .. " mystère.", name .. " jovial." } end
FRP.SPOTS.fr = { [1] = spot("Kharanos"), [2] = spot("Thelsamar"), [3] = spot("Anvilmar"), [4] = spot("Le Puits") }
local function drafts() local n = 0 for _, d in ipairs(FRP.journal()) do for _, e in ipairs(d.entries) do if e.draft and e.draft.kind == "spot" and e.text:find(FRP.SPOTS.fr[e.draft.spot].name, 1, true) then n = n + 1 end end end return n end
local function go(name) place = name fire("ZONE_CHANGED") end
local zone = GetZoneText
function GetZoneText() return "" end
fire("PLAYER_ENTERING_WORLD", true, false)
GetZoneText = zone
fire("ZONE_CHANGED_NEW_AREA")
runTimers()
assert(drafts() == 0, "no news after a login")
go("Thelsamar")
assert(drafts() == 0, "not at once")
go("Anvilmar")
runTimers()
assert(drafts() == 1, "only where one stayed")
go("Thelsamar")
fighting = true
local lockdown = InCombatLockdown
function InCombatLockdown() return fighting end
runTimers()
assert(drafts() == 1, "not in a fight")
fighting = false
fire("PLAYER_REGEN_ENABLED")
assert(drafts() == 2, "but after it")
InCombatLockdown = lockdown
go("Anvilmar")
go("Le Puits")
runTimers()
assert(drafts() == 2, "two a day")
for _, d in ipairs(FRP.journal()) do for _, e in ipairs(d.entries) do FRP.keepDraft(e) end end
go("Kharanos")
go("Le Puits")
runTimers()
assert(drafts() == 0, "two a day, kept or not")
assert(#FRP.errors == 0, table.concat(FRP.errors, "\n"))

-- A feast: once, in a city or at an inn.
FRP.FEAST_DRAFTS.fr = { winterveil = { rough = { "Fête." }, noble = { "Fête." }, mysterious = { "Fête." }, jovial = { "Fête." } } }
local function feastDrafts() local n = 0 for _, d in ipairs(FRP.journal()) do for _, e in ipairs(d.entries) do if e.draft and e.draft.kind == "feast" and e.draft.feast == "winterveil" then n = n + 1 end end end return n end
local resting = IsResting
function IsResting() return false end
fire("PLAYER_UPDATE_RESTING")
assert(feastDrafts() == 0)
function IsResting() return true end
fire("PLAYER_UPDATE_RESTING")
fire("PLAYER_UPDATE_RESTING")
assert(feastDrafts() == 1, feastDrafts())
IsResting = resting
assert(#FRP.errors == 0, table.concat(FRP.errors, "\n"))
