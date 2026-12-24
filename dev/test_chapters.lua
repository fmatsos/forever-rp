-- Drafts that look back or ahead (Chapters.lua), and the NPCs one goes back to, with invented texts.
local FRP = FRP_NS
local day_, now, instance = "2026-11-21", 1797850000, false
local realTime = time
function time(at) return at and realTime(at) or now end
function date(format, at) return format == "%Y-%m-%d" and day_ or "2026-12-21 12:00:00" end
local function tones(...) local t, list = {}, { ... } for _, tone in ipairs(FRP.TONES) do t[tone] = list end return t end
local D = FRP.DRAFTS.fr
D.chapter = { opening = tones("Relu."), lands = tones("Terres : {places}."), deeds = tones("Faits : {deeds}."), death = tones("Mort une fois."),
    deaths = tones("Mort plus d'une fois."), people = tones("Croisé {names}."), closing = tones("Voilà.") }
D.dream_see, D.dream_learn = tones("{place}. Un jour."), tones("{craft}. Un jour.")
D.dream_land, D.dream_craft = tones("{place}. Enfin."), tones("{craft}. Enfin.")
skillsByID = { [164] = { name = "Forge", rank = 60 } }
completedQuests, playerLevel = { 314, 287, 783 }, 19
C_Map.GetMapChildrenInfo = function() return { { mapID = 1426 } } end
explored = { [1426] = { {}, {}, {} } }
C_Map.GetMapInfo = function(id) return { name = "Terre " .. id, mapType = 3 } end
local rest = false
function IsResting() return rest end
function IsInInstance() return instance, instance and "party" or "none" end
fire("ADDON_LOADED", "ForeverRP")
fire("PLAYER_LOGIN")
currentMap = 1426
fire("PLAYER_ENTERING_WORLD", true, false)
runTimers()
ForeverRPCharDB.journal = {}
local function page(entries, date_) local list = FRP.journal() list[#list + 1] = { date = date_ or "d" .. #list, entries = entries } end
local function last() local j = FRP.journal() local d = j[#j] return d and d.entries[#d.entries] end
local function count() local n = 0 for _, d in ipairs(FRP.journal()) do n = n + #d.entries end return n end
local function atRest() rest = true fire("PLAYER_UPDATE_RESTING") rest = false fire("PLAYER_UPDATE_RESTING") end
optionSettings.FOREVERRP_draftsDreams.set(false)

-- Nothing is due, or nothing happened that the journal still tells: no chapter.
page({ { text = "Avant.", at = now - 50 }, { text = "Mort.", at = now - 40, draft = { kind = "death", count = 2 } } })
atRest()
assert(count() == 2, count() .. " " .. tostring(last().text) .. tostring(last().draft and last().draft.kind))
playerLevel = 20
fire("PLAYER_LEVEL_UP", 20)
assert(count() == 2, "at the next rest")
fire("PLAYER_LEVEL_UP", 21)
instance = true
atRest()
instance = false
assert(count() == 2, "not in a dungeon")
page({
    { text = "a", at = now, about = { kind = "travel", map = 1436 } }, { text = "b", at = now, draft = { kind = "travel", map = 1436 } }, { text = "c", at = now, about = { kind = "travel" } },
    { text = "d", at = now, about = { kind = "met", names = { "Aldric", "Brenna" } } }, { text = "e", at = now, about = { kind = "deed", fact = "vagash", notoriety = 1 } },
    { text = "f", at = now, about = { kind = "dream_see", map = 1440, done = true } }, { text = "g", at = now, about = { kind = "deed", fact = "no such" } },
})
atRest()
local first = last()
assert(first.draft and first.draft.kind == "chapter" and first.draft.n == 1, first.text)
assert(first.text:find("^Relu%. Terres : Terre 1436%. Faits : .-%. Mort plus d'une fois%. Croisé Aldric et Brenna%. Voilà%.$"), first.text)
assert(FRP.momentName(first):find("^Chapitre 1 %- ") and FRP.findPages("chapitre")[1].chapter == 1 and #FRP.findPages("chapitre") == 1)
atRest()
assert(last() == first, "once")

-- The next one only tells what came since; what was discarded is not told; its number follows, kept or not.
FRP.keepDraft(first)
now = now + 1000
page({ { text = "h", at = now, draft = { kind = "death", count = 1 } }, { text = "i", at = now, draft = { kind = "travel", map = 1451 } } })
FRP.removeEntry(FRP.journal()[#FRP.journal()], last())
fire("PLAYER_LEVEL_UP", 30)
atRest()
assert(last().text == "Relu. Mort une fois. Voilà." and last().draft.n == 2, last().text)
-- Somebody named like a land is not left out.
now = now + 1000
page({ { text = "j", at = now, about = { kind = "travel", map = 1436 } }, { text = "k", at = now, about = { kind = "met", names = { "Terre 1436" } } } })
fire("PLAYER_LEVEL_UP", 30)
atRest()
assert(last().text == "Relu. Terres : Terre 1436. Croisé Terre 1436. Voilà.", last().text)
FRP.removeEntry(FRP.journal()[#FRP.journal()], last())
-- A level with nothing to look back on.
now = now + 1000
local before = count()
fire("PLAYER_LEVEL_UP", 40)
atRest()
assert(count() == before and not ForeverRPCharDB.chapters.due)
-- At the highest level: every thirty pages, counted from the first look.
playerLevel, ForeverRPCharDB.chapters.page = 60, nil
for _ = 1, 2 do page({ { text = "x", at = now + 1, about = { kind = "death" } } }) end
atRest()
assert(count() == before + 2)
for _ = 1, 30 do page({ { text = "x", at = now + 1 } }) end
now = now + 10
atRest()
assert(last().draft and last().draft.n == 3 and last().text:find("Mort plus d'une fois"), last().text)
playerLevel = 20

-- A wish: a land not walked through and within reach, or a craft begun.
optionSettings.FOREVERRP_draftsDreams.set(true)
FRP.refresh()
local seen = {}
for _ = 1, 200 do
    ForeverRPCharDB.dreams = nil
    atRest()
    local entry = last()
    assert(entry.draft and (entry.draft.kind == "dream_see" or entry.draft.kind == "dream_learn"), entry.text)
    seen[entry.draft.map or "craft"] = true
    FRP.removeEntry(FRP.journal()[#FRP.journal()], entry)
end
assert(seen.craft and seen[1436] and seen[1440] and not seen[1421] and not seen[1451] and not seen[1426], "one's side, one's level, not where one has been")
before = count()
atRest()
assert(count() == before, "one a week at most")

-- Never the same again, discarded or not; nor a land of which one has uncovered a piece.
local offered = {}
explored[1440] = { {} }
ForeverRPCharDB.dreams = nil
for _ = 1, 60 do
    FRP.charTable("dreams").at = nil
    local n = count()
    atRest()
    if count() > n then
        local about = last().draft
        local key = about.map or "craft"
        assert(not offered[key] and key ~= 1440, key)
        offered[key] = true
        FRP.removeEntry(FRP.journal()[#FRP.journal()], last())
    end
end
assert(offered.craft and offered[1436])
explored[1440], ForeverRPCharDB.dreams = nil, nil

-- Kept, it is told the day it comes true, once, instead of the ordinary page.
local function wish(about)
    page({ { text = "Un jour.", at = now, draft = about } }, "dream")
    return last()
end
local function go(map) currentMap = map fire("ZONE_CHANGED_NEW_AREA") end
local dream = wish({ kind = "dream_see", map = 1436 })
now, ForeverRPCharDB.dreams = now + 30 * 86400, nil
before = count()
atRest()
assert(count() == before + 1, "one never kept does not hold the others back")
FRP.removeEntry(FRP.journal()[#FRP.journal()], last())
FRP.keepDraft(dream)
FRP.charTable("dreams").at = nil
before = count()
atRest()
assert(count() == before, "one kept at a time")
go(1440)
assert(last().draft.kind == "travel" and not dream.about.done)
go(1436)
assert(last().draft.kind == "dream_land" and last().text:find("Terre 1436. Enfin.", 1, true) and last().draft.map == 1436 and dream.about.done, last().text)
before = count()
go(1440)
go(1436)
assert(count() == before)
-- Never adopted, or deleted: the ordinary page.
dream = wish({ kind = "dream_see", map = 1434 })
go(1434)
assert(last().draft.kind == "travel" and dream.draft.done)
dream = wish({ kind = "dream_see", map = 1442 })
FRP.keepDraft(dream)
FRP.removeEntry(FRP.journal()[#FRP.journal()], dream)
go(1442)
assert(last().draft.kind == "travel")
-- A craft given up is no wish any more.
dream = wish({ kind = "dream_learn", skill = 356 })
FRP.keepDraft(dream)
FRP.charTable("dreams").at = nil
atRest()
assert(dream.about.done and last().draft)
FRP.removeEntry(FRP.journal()[#FRP.journal()], last())
-- What a chapter has counted no longer changes: the next death of the day is another draft.
do
    ForeverRPCharDB.chapters.at = nil
    local function die() dead = true fire("PLAYER_DEAD") dead = false fire("PLAYER_UNGHOST") end
    die()
    local one = last()
    die()
    assert(last() == one and one.draft.count == 2)
    ForeverRPCharDB.chapters.at, now = now, now + 10
    die()
    assert(last() ~= one and one.draft.count == 2 and last().draft.count == 1)
end
-- A craft: its mastery, not its beginnings.
dream = wish({ kind = "dream_learn", skill = 164 })
FRP.keepDraft(dream)
FRP.onDeed({ id = "smith_1", kind = "craft", notoriety = 1, matter = "la forge", cond = { skill = 164, min = 50 } })
assert(not dream.about.done)
FRP.onDeed({ id = "smith_2", kind = "craft", notoriety = 3, matter = "la forge", cond = { skill = 164, min = 225 } })
assert(dream.about.done and last().draft.kind == "dream_craft" and last().text:find("Forge. Enfin.", 1, true), last().text)
-- Straight to the summit: the wish has the page, not the summit; the next time, the summit.
local summit = { id = "smith_3", like = "smith_2", kind = "craft", notoriety = 4, cond = { skill = 164, min = 300 } }
FRP.keepDraft(wish({ kind = "dream_learn", skill = 164 }))
before = count()
FRP.onDeed(summit)
assert(count() == before + 1 and last().draft.kind == "dream_craft")
FRP.onDeed(summit)
assert(last().draft.kind == "summit" and last().draft.fact == "smith_3")

-- The NPCs one goes back to.
do
    local INN = "Creature-0-1-2-3-1247-00"
    local function flags(role) return FRP.situation("npc", { npc = true, guid = INN, role = role }) end
    ForeverRPCharDB.regulars = { [1247] = { days = 2, lastDay = day_, last = now, away = 0 } }
    assert(not flags("innkeeper").regular)
    ForeverRPCharDB.regulars[1247] = { days = 3, lastDay = day_, last = now, away = 40 }
    assert(flags("innkeeper").regular and not flags("innkeeper").longgone, "the third day itself: nobody was away from it")
    assert(not flags("guard").regular, "hundreds of them are one creature")
    ForeverRPCharDB.regulars[1247] = { days = 4, lastDay = day_, last = now, away = 40 }
    assert(flags("innkeeper").longgone)
    ForeverRPCharDB.regulars[1247] = { days = 4, lastDay = "2026-11-16", last = now - 5 * 86400, away = 40 }
    assert(flags("smith").regular and not flags("smith").longgone, "that long absence is over")
    ForeverRPCharDB.regulars[1247].last = now - 31 * 86400
    assert(flags("smith").longgone)
    ForeverRPCharDB.regulars[99999] = ForeverRPCharDB.regulars[1247]
    assert(not FRP.situation("npc", { npc = true, guid = "Creature-0-1-2-3-99999-00" }).regular, "a bruiser: nobody in particular")
end

-- A language without these texts writes nothing.
D.chapter, D.dream_see = nil, nil
FRP.charTable("dreams").at = nil
fire("PLAYER_LEVEL_UP", 50)
before = count()
atRest()
assert(count() == before)
assert(#FRP.errors == 0, table.concat(FRP.errors, "\n"))
