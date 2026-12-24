-- The sentence of the moment, added to the drafts of the journal (Drafts.lua).
local FRP = FRP_NS
local day_ = "2026-11-21"
function date(format, at) return format == "%Y-%m-%d" and day_ or "2026-11-21 12:00:00" end
fire("ADDON_LOADED", "ForeverRP")
fire("PLAYER_LOGIN")
fire("PLAYER_ENTERING_WORLD", true, false)
runTimers()
local function tones(text) local list = {} for _, tone in ipairs(FRP.TONES) do list[tone] = { text } end return list end
FRP.MOMENTS.fr = { pluie = tones("Zorglub pluvieux."), groupe = tones("Zorglub accompagné."), revenant = tones("Zorglub revenu."), neige = tones("Zorglub neigeux.") }
local weather = { type = 1, intensity = 1 }
C_Weather = { GetCurrentWeather = function() return weather end }
function IsIndoors() return false end
function IsResting() return false end
local function last() local j = FRP.journal() local d = j[#j] return d and d.entries[#d.entries] end
local n = 0
local function deed() n = n + 1 FRP.onDeed({ id = "t" .. n, kind = "deed", notoriety = 4, matter = "le croc", cond = { quest = 1 } }) return last().text end
-- Only what is true, once a day, before or after the draft.
local days, rainy, before = 200, 0, 0
for i = 1, days do
    day_ = ("%d-%02d-%02d"):format(2030 + math.floor(i / 300), math.floor(i / 28) % 12 + 1, i % 28 + 1)
    local first, second = deed(), deed()
    if first:find("^Zorglub") then before = before + 1 end
    local both = first .. "\n" .. second
    assert(not both:find("neigeux") and not both:find("accompagné") and not both:find("revenu"), both)
    assert(select(2, both:gsub("pluvieux", "")) <= 1, "once a day: " .. both)
    assert(both:lower():find("croc", 1, true) and not both:find("%.Z") and not both:find("  "), both)
    if both:find("pluvieux") then rainy = rainy + 1 end
end
assert(rainy > days * 0.75 and before > days * 0.1 and before < days * 0.4, rainy .. " " .. before)
-- Nothing but the draft when nothing is to be said; nothing about the fight when one has died.
weather = { type = 1, intensity = 0 }
day_ = "2031-06-01"
for _ = 1, 20 do assert(not deed():find("Zorglub")) end
for i = 1, 60 do
    day_ = ("2032-%02d-%02d"):format(math.floor(i / 28) + 1, i % 28 + 1)
    dead = true fire("PLAYER_DEAD") fire("PLAYER_ALIVE") dead = false fire("PLAYER_UNGHOST")
    assert(last().draft.kind == "death" and not last().text:find("Zorglub"), last().text)
end
-- Day and night are those of the sky, whatever the clock of the realm; the evening is either.
for _, case in ipairs({ { 14, nil, "jour" }, { 14, true, "jour" }, { 14, false, "nuit" }, { 6, false, "nuit" }, { 23, true, "jour" }, { 23, false, "nuit" },
    { 19, true, "soir" }, { 19, false, "soir" }, { 7, true, "matin" } }) do
    gameHour, C_DateAndTime = case[1], case[2] ~= nil and { IsDayTime = function() return case[2] end } or {}
    assert(FRP.moment({})[case[3]] and FRP.partOfDay(FRP.journalMoment().hour) == case[3], case[1] .. " " .. tostring(case[2]))
end
assert(#FRP.errors == 0, table.concat(FRP.errors, "\n"))
