local _, FRP = ...

-- What the world offers besides the player's own story: the feasts of the calendar, the people everyone knows, the places
-- that have a name. The texts are in the language packs (PiecesFeasts.lua, People.lua, Spots.lua).

---------------------------------------------------------------- Feasts

-- From the client's Holidays table: { flag, days, { month, day } every year } or { flag, days, "2027-02-02 ..." } for those that
-- move. A last number: only on the realms of that region (1: America). Told by the date of the computer: the addon asks the calendar nothing.
local FEASTS = {
    { "voiledhiver", 18, { 12, 15 } },
    { "solstice", 14, { 6, 21 } },
    { "sanssaint", 15, { 10, 18 } },
    { "amour", 5, { 2, 11 } },
    { "enfants", 7, { 5, 1 } },
    { "artifices", 1, { 7, 4 }, 1 },
    { "artifices", 1, { 12, 31 } },
    { "jardin", 1, "2026-04-06 2027-03-29 2028-04-17 2029-04-02 2030-04-22" },
    { "lunaire", 14, "2026-02-16 2027-02-02" },
    { "moissons", 7, "2026-09-21 2027-09-11" },
    { "sombrelune", 7, [[2026-12-07 2027-01-04 2027-02-08 2027-03-08 2027-04-05 2027-05-03 2027-06-07 2027-07-05 2027-08-09 2027-09-06 2027-10-04
        2027-11-08 2027-12-06 2028-02-07]] },
}
local DAY = 86400
local function noon(year, month, day) return time({ year = year, month = month, day = day, hour = 12 }) end
-- The flags of the feasts of today: { voiledhiver = true }.
local known, flags
function FRP.feasts()
    local today = date("%Y-%m-%d")
    if known == today then return flags end
    known, flags = today, {}
    local year, month, day = today:match("(%d+)-(%d+)-(%d+)")
    local now = noon(tonumber(year), tonumber(month), tonumber(day))
    local function look(flag, days, start) if now >= start and now < start + days * DAY - DAY / 2 then flags[flag] = true end end
    for _, feast in ipairs(FEASTS) do
        local flag, days, when = feast[1], feast[2], feast[3]
        if feast[4] and feast[4] ~= GetCurrentRegion() then when = "" end -- not held here
        if type(when) == "table" then
            for back = 0, 1 do look(flag, days, noon(tonumber(year) - back, when[1], when[2])) end -- one may span the new year
        else
            for y, m, d in when:gmatch("(%d+)-(%d+)-(%d+)") do look(flag, days, noon(tonumber(y), tonumber(m), tonumber(d))) end
        end
    end
    return flags
end

---------------------------------------------------------------- People everyone knows

-- FRP.PEOPLE[lang][creature id] = { rough, noble, mysterious, jovial } or { rough, polite }: what one says to that very person.
function FRP.creatureId(guid) return guid and tonumber(guid:match("^Creature%-%d+%-%d+%-%d+%-%d+%-(%d+)%-")) end
local ORDER = { rustre = 1, noble = 2, mysterious = 3, jovial = 4 }
local spoken = {} -- text -> piece, the same table each time (Generator.lua leaves out those already said)
function FRP.wordsFor(id, tone)
    local people = FRP.PEOPLE[FRP.lang]
    local texts = id and people and people[id]
    if not texts then return nil end
    local text = texts[ORDER[tone]] or texts[2]
    spoken[text] = spoken[text] or { text, needs = {}, no = {}, uses = {} }
    return { spoken[text] }
end

---------------------------------------------------------------- Places that have a name

-- FRP.SPOTS[lang][area id] = { name = as the client shows it, region = the same, for a name found in two regions, rough, noble,
-- mysterious, jovial }. esMX has the texts of esES and its own names (FRP.SPOT_NAMES).
local byName
local function index()
    byName = {}
    for id, spot in pairs(FRP.SPOTS[FRP.lang] or {}) do -- two of the same name in the same region: the first of the client's table
        local other = GetLocale() == "esMX" and FRP.SPOT_NAMES.es and FRP.SPOT_NAMES.es[id]
        local name, region = other and other[1] or spot.name, other and other[2] or spot.region
        local key = region and region .. "|" .. name or name
        if not byName[key] or id < byName[key] then byName[key] = id end
    end
end
-- The place one stands in and its texts: id, spot; nil when it has none.
function FRP.spot()
    if not byName then index() end
    local name = FRP.plain(GetSubZoneText())
    if not FRP.filled(name) then return nil end
    local id = byName[(FRP.plain(GetZoneText()) or "") .. "|" .. name] or byName[name]
    if id then return id, FRP.SPOTS[FRP.lang][id] end
end
function FRP.spotText(spot, tone) return spot[ORDER[tone]] or spot[2] end
