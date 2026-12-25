local _, FRP = ...

-- What the world offers besides the player's own story: the feasts of the calendar, the people everyone knows, the books, the places
-- that have a name. The texts are in the language packs (PiecesFeasts.lua, People.lua, Books.lua, Spots.lua). And what keeps any text from
-- being told twice alike: the memory of those already told (FRP.unsaid), the sentences around them (FRP.framed: Frames.lua, Shared.lua).

---------------------------------------------------------------- Feasts

-- From the client's Holidays table: { flag, days, { month, day } every year } or { flag, days, "2027-02-02 ..." } for those that
-- move. A last number: only on the realms of that region (1: America). Told by the date of the computer: the addon asks the calendar nothing.
local FEASTS = {
    { "winterveil", 18, { 12, 15 } },
    { "midsummer", 14, { 6, 21 } },
    { "hallowsend", 15, { 10, 18 } },
    { "love", 5, { 2, 11 } },
    { "children", 7, { 5, 1 } },
    { "fireworks", 1, { 7, 4 }, 1 },
    { "fireworks", 1, { 12, 31 } },
    { "noblegarden", 1, "2026-04-06 2027-03-29 2028-04-17 2029-04-02 2030-04-22" },
    { "lunar", 14, "2026-02-16 2027-02-02" },
    { "harvest", 7, "2026-09-21 2027-09-11" },
    { "darkmoon", 7, [[2026-12-07 2027-01-04 2027-02-08 2027-03-08 2027-04-05 2027-05-03 2027-06-07 2027-07-05 2027-08-09 2027-09-06 2027-10-04
        2027-11-08 2027-12-06 2028-02-07]] },
}
local DAY = 86400
local function noon(year, month, day) return time({ year = year, month = month, day = day, hour = 12 }) end
-- The flags of the feasts of today: { winterveil = true }.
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
local spoken = {} -- text -> piece, the same table each time (Generator.lua leaves out those already said)
function FRP.spokenPiece(text)
    text = FRP.addressed(text)
    spoken[text] = spoken[text] or { text, needs = {}, no = {}, uses = {} }
    return spoken[text]
end
function FRP.wordsFor(id, tone)
    local people = FRP.PEOPLE[FRP.lang]
    local texts = id and people and people[id]
    if not texts then return nil end
    return { FRP.spokenPiece(FRP.byTone(texts, tone)) }
end

---------------------------------------------------------------- The same thing, never said twice alike

-- The last thousand texts of each kind are remembered from one session to the next, and drawn again as long as another is found: of a
-- thousand in a row, 950 at least are unlike any other (dev/test_variety.lua). ForeverRPCharDB.drawn[kind] = { hash, ... }, the latest last.
-- The first tries are plain; the next ones may put more parts together, then more again: richer = 0, 1, 2.
local REMEMBERED, TRIES, PLAIN, RICH = 1000, 40, 5, 15
local function hash(text)
    local sum = 0
    for i = 1, #text do sum = (sum * 31 + text:byte(i)) % 2147483647 end
    return sum
end
local times = {} -- kind -> hash -> how many of those remembered
local function told(kind)
    if not times[kind] then
        times[kind] = {}
        for _, key in ipairs(FRP.charTable("drawn")[kind] or {}) do times[kind][key] = (times[kind][key] or 0) + 1 end
    end
    return times[kind]
end
function FRP.wasTold(kind, text) return told(kind)[hash(text)] ~= nil end
local worn = {} -- kind -> the last draw found nothing new among the plain ones: only one is tried first, the next time
-- draw(richer) -> text, and what goes with it. The first text not told lately, else the one told least; nil when there is none.
function FRP.unsaid(kind, draw)
    local known, best, with, least = told(kind), nil, nil, nil
    for try = worn[kind] and PLAIN or 1, TRIES do
        worn[kind] = try > PLAIN
        local text, more = draw(try <= PLAIN and 0 or try <= RICH and 1 or 2)
        if not text then break end
        local n = known[hash(text)] or 0
        if not least or n < least then best, with, least = text, more, n end
        if n == 0 then break end
    end
    return best, with
end
function FRP.remember(kind, text)
    local known, drawn, key = told(kind), FRP.charTable("drawn"), hash(text)
    drawn[kind] = drawn[kind] or {}
    table.insert(drawn[kind], key)
    known[key] = (known[key] or 0) + 1
    if #drawn[kind] > REMEMBERED then
        local oldest = table.remove(drawn[kind], 1)
        known[oldest] = known[oldest] > 1 and known[oldest] - 1 or nil
    end
end

-- FRP.FRAMES[lang][kind] = { open, close }, lists by tone: short sentences that go before or after any text of that kind ("say" to
-- someone who wears a fine piece, "gear", "book", "death" in the journal, "page" around any draft already told: Journal.lua; "words" around what is said, when nothing else is written). One of them most of the time, both now and then, none that
-- repeats a word, nor one heard lately.
local ALONE, BOTH, ROOM = 0.15, 0.2, 200 -- shares of the draws; bytes the chat keeps for what is said, with its frame
local heard, turn = {}, 0
local SPOKEN = { say = true, words = true } -- the others are written in the journal
local function frame(list, text, kind, anyOne)
    local best, oldest = {}, nil
    for _, sentence in ipairs(list) do
        if (not SPOKEN[kind] or #text + #sentence < ROOM) and not FRP.echoes(text, sentence)
            and not text:find(sentence, 1, true) then -- one of short words echoes nothing, not even itself
            local last = anyOne and 0 or heard[sentence] or 0
            if not oldest or last < oldest then best, oldest = {}, last end
            if last == oldest then best[#best + 1] = sentence end
        end
    end
    local drawn = #best > 0 and best[math.random(#best)] or nil
    if not drawn then return nil end
    turn = turn + 1
    heard[drawn] = turn
    return SPOKEN[kind] and drawn or FRP.renderGesture(drawn, 2, {}) -- what is said is rendered with its line
end
-- richer: 1, one before and one after in any case; 2, up to two. Any of them then, heard lately or not. tone: another than one's own.
function FRP.framed(kind, text, richer, tone)
    local more = (richer or 0) > 0
    local frames, roll = FRP.FRAMES[FRP.lang] and FRP.FRAMES[FRP.lang][kind], more and 1 or math.random()
    if not frames or roll < ALONE then return text end
    local space, side = FRP.space(), math.random(2)
    tone = tone or FRP.tone()
    local asks = SPOKEN[kind] and (text:find("%?$") or text:find("？", -3, true)) -- a question waits for its answer
    if asks then side = 1 end
    if roll > 1 - BOTH or side == 1 then
        local before = frame(frames.open[tone], text, kind, more)
        text = before and before .. space .. text or text
        before = richer == 2 and math.random(3) > 1 and frame(frames.open[tone], text, kind, true)
        text = before and before .. space .. text or text
    end
    if not asks and (roll > 1 - BOTH or side == 2) then
        local after = frame(frames.close[tone], text, kind, more)
        text = after and text .. space .. after or text
        after = richer == 2 and math.random(3) > 1 and frame(frames.close[tone], text, kind, true)
        text = after and text .. space .. after or text
    end
    return text
end

---------------------------------------------------------------- Books, plaques, tombs

-- FRP.BOOKS[lang][object id] = { name = its title, rough, noble, mysterious, jovial } or { ..., rough, polite }. Forever has given new
-- objects to some old plaques; else the title tells.
local SAME = { [696295] = 25329, [696296] = 25330, [696297] = 25331, [696298] = 25332, [696299] = 25333 } -- the statues of Stormwind
local byTitle
function FRP.bookFor(guid, title, tone)
    local books = FRP.BOOKS[FRP.lang]
    if not books then return nil end
    if not byTitle then
        byTitle = {}
        for id, book in pairs(books) do byTitle[book.name] = id end
    end
    local id = guid and tonumber(guid:match("^GameObject%-%d+%-%d+%-%d+%-%d+%-(%d+)%-"))
    id = id and (SAME[id] or id)
    if not books[id or 0] then id = title and byTitle[title] end
    if id then return id, FRP.byTone(books[id], tone) end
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
function FRP.spotText(spot, tone) return FRP.byTone(spot, tone) end
