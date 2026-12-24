-- Long stories (Threads.lua): how one begins, is recalled at its end, or is left unfinished; with invented texts and links.
local FRP = FRP_NS
local day_, now = "2026-11-21", 1797850000
local realTime = time
function time(at) return at and realTime(at) or now end
local eve -- the day before
function date(format, at) return format == "%Y-%m-%d" and (at and at < now - 86400 and eve or day_) or "2026-12-21 12:00:00" end
math.random = function(a, b) return b and a or a or 0.9 end -- the last of a list; neither a frame nor a sentence of the moment
local function tones(text) local t = {} for _, tone in ipairs(FRP.TONES) do t[tone] = { text } end return t end
local D = FRP.DRAFTS.fr
D.deed = tones("Fait : {deed}.")
D.thread = { start = tones("Début : {start}."), class = {}, open = tones("En suspens : {start}."),
    recall = { today = tones("Ce matin : {start}."), yesterday = tones("Hier : {start}."), days = tones("Naguère : {start}."), long = tones("Jadis : {start}.") } }
D.chapter = {}
for _, part in ipairs({ "opening", "lands", "deeds", "death", "deaths", "people", "closing" }) do D.chapter[part] = tones(part .. ".") end

-- The links: whole, and of deeds that exist.
local facts, count = {}, 0
for _, fact in ipairs(FRP.CATALOG) do facts[fact.id] = fact end
for id, steps in pairs(FRP.THREADS) do
    count = count + 1
    assert(facts[id], "no such deed: " .. id)
    local own = {}
    for _, one in ipairs(facts[id].cond.any or { facts[id].cond }) do if one.quest then own[tostring(one.quest)] = true end end
    assert(next(own) and steps:find("%d+ %d+"), id)
    for step in steps:gmatch("%d+") do assert(not own[step], id .. " leads to itself") end
end
assert(count > 300, count .. " threads")

fire("ADDON_LOADED", "ForeverRP")
fire("PLAYER_LOGIN")
fire("PLAYER_ENTERING_WORLD", true, false)
runTimers()
local function entries() local all = {} for _, d in ipairs(FRP.journal()) do for _, e in ipairs(d.entries) do all[#all + 1] = e end end return all end
local function last() local all = entries() return all[#all] end
local VANCLEEF, FIRST, SECOND = "q_vancleef", 65, 132
assert(FRP.THREADS[VANCLEEF]:find("%f[%d]65%f[%D]") and FRP.THREADS[VANCLEEF]:find("%f[%d]132%f[%D]"), FRP.THREADS[VANCLEEF])
local NPC = "Creature-0-1-2-3-234-00"
local function turnIn(quest, name, guid)
    unitName, unitGUID = name or "Brenna", guid or NPC
    fire("QUEST_COMPLETE")
    completedQuests[#completedQuests + 1] = quest -- already counted when the event comes
    fire("QUEST_TURNED_IN", quest)
end
local function fresh(quests)
    ForeverRPCharDB.journal, ForeverRPCharDB.threads, ForeverRPCharDB.facts, completedQuests = {}, nil, {}, quests or { 783 }
end
local function thread(id) return ForeverRPCharDB.threads and ForeverRPCharDB.threads.begun[id] end

-- The first step handed in: a page, who and where; the second adds nothing.
fresh()
turnIn(FIRST)
assert(#entries() == 1 and last().draft.kind == "thread" and last().text:find("Début : Brenna, Le Puits de la forge.", 1, true), last() and last().text)
turnIn(SECOND)
assert(#entries() == 1 and thread(VANCLEEF).step == FIRST)
-- Its end recalls it, by its age; a deed without a thread recalls nothing.
local function ending() FRP.onDeed({ id = VANCLEEF, kind = "deed", notoriety = 3, matter = "la fin de VanCleef", cond = { quest = 166 } }) return last().text end
assert(ending():find("Ce matin : Brenna, Le Puits de la forge.", 1, true), last().text)
eve, day_, now = day_, "2026-11-22", now + 86400
assert(ending():find("Hier : Brenna, Le Puits de la forge.", 1, true), last().text)
eve, day_, now = day_, "2026-11-23", now + 86400
assert(ending():find("Naguère : Brenna", 1, true), last().text)
now = now + 30 * 86400
assert(ending():find("Jadis : Brenna", 1, true), last().text)
FRP.onDeed({ id = "vagash", kind = "deed", notoriety = 3, matter = "le croc", cond = { quest = 314 } })
assert(last().text == "Fait : le croc.", last().text)

-- A craft learnt at the end of a story recalls it too.
do
    fresh()
    D.craft = tones("Un métier.")
    local id = "goblin_engineer"
    turnIn(tonumber(FRP.THREADS[id]:match("%d+")))
    FRP.onDeed(facts[id])
    assert(last().draft.kind == "craft" and last().text:find("^Un métier%. ?Ce matin : Brenna"), last().text)
end

-- A chapter names it while it has no end, once, and not when its page was deleted.
fresh()
turnIn(FIRST)
assert(FRP.unfinishedThread() == "En suspens : Brenna, Le Puits de la forge." and not FRP.unfinishedThread())
fresh()
turnIn(FIRST)
FRP.keepDraft(last())
for id in pairs(ForeverRPCharDB.threads.begun) do ForeverRPCharDB.facts[id] = { active = true } end
assert(not FRP.unfinishedThread(), "it is over")
fresh()
turnIn(FIRST)
FRP.removeEntry(FRP.journal()[1], last())
assert(not FRP.unfinishedThread(), "deleted")

-- Begun before the addon: neither page nor memory.
fresh({ 783, FIRST })
turnIn(SECOND)
assert(#entries() == 0 and not thread(VANCLEEF))
-- The client has told nothing yet of what was done: the same.
fresh({})
turnIn(FIRST)
assert(#entries() == 0 and not (ForeverRPCharDB.threads or {}).begun)
-- One beginning a day; the others are remembered in silence.
fresh()
local other
for id, steps in pairs(FRP.THREADS) do
    local step = tonumber(steps:match("%d+"))
    if id ~= VANCLEEF and not (" " .. FRP.THREADS[VANCLEEF] .. " "):find(" " .. step .. " ", 1, true) then other = { id, step } break end
end
turnIn(FIRST)
turnIn(other[2], "Aldric")
assert(#entries() == 1 and thread(other[1]).start:find("Aldric"))
-- An object, a player or a secret name: remembered without anybody, and never recalled.
for _, guid in ipairs({ "GameObject-0-1-2-3-55-00", "Player-1-0002", secretwrap(NPC) }) do
    fresh()
    turnIn(FIRST, nil, guid)
    assert(#entries() == 0 and thread(VANCLEEF) and not FRP.recallThread(VANCLEEF))
end
-- The setting, and a language without these texts.
optionSettings.FOREVERRP_draftsDeeds.set(false)
fresh()
turnIn(FIRST)
assert(#entries() == 0)
optionSettings.FOREVERRP_draftsDeeds.set(true)
D.thread = nil
fresh()
turnIn(FIRST)
assert(#entries() == 0 and not FRP.recallThread(VANCLEEF) and not FRP.unfinishedThread())
assert(#FRP.errors == 0, table.concat(FRP.errors, "\n"))
