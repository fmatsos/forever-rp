local _, FRP = ...

-- Drafts of the journal that look back, or ahead (docs/roadmap.md, 0.4.0): the chapters, and what the character wishes for. They read the
-- journal itself, entry.draft or entry.about (Drafts.lua): what one has discarded is not there any more. The texts are in the packs
-- (Chapters.lua); a language that has none writes nothing.

local D = FRP.drafting
local function aboutOf(entry) return entry.draft or entry.about end
-- fn(entry, about) for every entry that says what it is about: those written up to 0.3.0 do not.
local function each(fn)
    for _, day in ipairs(FRP.journal()) do
        for _, entry in ipairs(day.entries) do
            local about = aboutOf(entry)
            if about then fn(entry, about) end
        end
    end
end
local function quiet() return IsResting() and not InCombatLockdown() and not IsInInstance() and not UnitIsDeadOrGhost("player") end

---------------------------------------------------------------- Chapters

-- Due at every tenth level, written at the next rest; at the highest level, every thirty pages. ForeverRPCharDB.chapters = { due, at = when
-- the last one was written, page = the number of pages then }.
local EVERY, PAGES = 10, 30
local LANDS, NAMES, DEEDS = 5, 5, 3 -- told at most
FRP.on("PLAYER_LEVEL_UP", function(_, level)
    if level % EVERY == 0 then FRP.charTable("chapters").due = true end
    FRP.lookBack()
end)

local function add(list, name) -- once each
    for _, other in ipairs(list) do if other == name then return end end
    list[#list + 1] = name
end
local function first(list, most) return D.listed({ unpack(list, 1, math.min(#list, most)) }) end

-- What happened since then: names of lands and of people, deeds, the number of deaths; and the number of the next chapter.
local function since(at)
    local lands, people, deeds, deaths, n = {}, {}, {}, 0, 1
    each(function(entry, about)
        if about.kind == "chapter" then n = math.max(n, (about.n or 0) + 1) end
        if (entry.at or 0) <= at then return end
        if about.map and about.kind ~= "dream_see" then
            local info = C_Map.GetMapInfo(about.map)
            add(lands, info and FRP.placeName(info.name))
        end
        if about.kind == "death" then deaths = deaths + (about.count or 1) end
        if about.kind == "met" or about.kind == "companion" then for _, name in ipairs(about.names or {}) do add(people, name) end end
        if about.kind == "deed" and about.fact then deeds[#deeds + 1] = about end
    end)
    table.sort(deeds, function(a, b) return (a.notoriety or 1) > (b.notoriety or 1) end) -- the great ones first
    local matters, known = {}, {}
    for _, fact in ipairs(FRP.CATALOG) do known[fact.id] = fact.matter end
    for _, about in ipairs(deeds) do add(matters, known[about.fact]) end
    return lands, people, matters, deaths, n
end

local function chapter()
    local state = FRP.charTable("chapters")
    if UnitLevel("player") >= GetMaxPlayerLevel() then
        state.page = math.min(state.page or #FRP.journal(), #FRP.journal()) -- pages may be deleted
        state.due = state.due or #FRP.journal() - state.page >= PAGES
    end
    local source = D.texts() and D.texts().chapter
    if not state.due or not source or not D.wanted("Chapters") then return false end
    local lands, people, deeds, deaths, n = since(state.at or 0)
    state.due, state.page = nil, #FRP.journal()
    if #lands + #people + #deeds + deaths == 0 then return false end -- nothing to look back on
    state.at = time()
    local tone, parts = FRP.tone(), {}
    local function tell(part, vars) parts[#parts + 1] = D.write(D.any(source[part][tone]), vars or {}) end
    tell("opening")
    if #lands > 0 then tell("lands", { places = first(lands, LANDS) }) end
    if #deeds > 0 then tell("deeds", { deeds = first(deeds, DEEDS) }) end
    if deaths > 0 then tell(deaths == 1 and "death" or "deaths") end
    if #people > 0 then tell("people", { names = first(people, NAMES) }) end
    parts[#parts + 1] = FRP.unfinishedThread()
    tell("closing")
    FRP.addDraft(table.concat(parts, FRP.space()), FRP.journalMoment(), { kind = "chapter", n = n })
    return true
end

---------------------------------------------------------------- Wishes

-- "One day I will see...": a draft. Kept, it is the character's wish, and the day it comes true is told; discarded or deleted, it is given
-- up. One that is kept holds the next ones back; one left in pale ink does not. One offered a week at most, and never the same again. A
-- "dream" in the code, the saved data and the packs. ForeverRPCharDB.dreams = { at = when the last one was offered, offered = { [map id, or
-- "skill" .. id] = true } }. about.done: come true, reached before one had kept it, or out of reach.
local WEEK, ENOUGH = 7 * 86400, 5
-- Lands one may wish to see: the lowest and the highest level of their creatures, as in the old world, and the only side that goes there
-- young. Neither the first lands, nor those that Forever has added: their levels are not known.
local REACH = {
    [1436] = { 10, 20, "Alliance" }, [1432] = { 10, 20, "Alliance" }, [1439] = { 10, 20, "Alliance" }, [1433] = { 15, 25, "Alliance" },
    [1431] = { 18, 30, "Alliance" }, [1437] = { 20, 30, "Alliance" }, [1421] = { 10, 20, "Horde" }, [1413] = { 10, 25, "Horde" },
    [1442] = { 15, 27 }, [1440] = { 18, 30 }, [1424] = { 20, 30 }, [1441] = { 25, 35 }, [1416] = { 30, 40 }, [1417] = { 30, 40 }, [1443] = { 30, 40 },
    [1434] = { 30, 45 }, [1445] = { 35, 45 }, [1418] = { 35, 45 }, [1435] = { 35, 45 }, [1425] = { 40, 50 }, [1444] = { 40, 50 }, [1446] = { 40, 50 },
    [1427] = { 43, 50 }, [1447] = { 45, 55 }, [1419] = { 45, 55 }, [1449] = { 48, 55 }, [1448] = { 48, 55 }, [1428] = { 50, 58 }, [1422] = { 51, 58 },
    [1423] = { 53, 60 }, [1452] = { 53, 60 }, [1451] = { 55, 60 },
}
local AHEAD, BEHIND = 3, 10 -- levels one may lack, or have too many

-- fn(entry, about) for those that have not come true.
local function eachDream(fn)
    each(function(entry, about)
        if (about.kind == "dream_see" or about.kind == "dream_learn") and not about.done then fn(entry, about) end
    end)
end
-- Any piece of its map uncovered: too much to call it a land never seen.
local function glimpsed(map)
    local pieces = C_MapExplorationInfo.GetExploredMapTextures(map)
    return pieces ~= nil and #pieces > 0
end

local function dream()
    local source = D.texts() and D.texts().dream_see
    local dreams = FRP.charTable("dreams")
    if not source or not D.wanted("Dreams") or #FRP.journal() < ENOUGH or time() - (dreams.at or 0) < WEEK then return end
    local walked, snapshot = FRP.walkedZones(), FRP.lastSnapshot
    if not snapshot or not snapshot.complete or not next(walked) then return end -- the client has not told yet what one has seen
    local kept = false
    eachDream(function(entry, about)
        if about.skill and (snapshot.skills[about.skill] or 0) == 0 then about.done = true -- the craft was given up
        elseif not entry.draft then kept = true end
    end)
    if kept then return end
    local level, side, regions, choices = UnitLevel("player"), UnitFactionGroup("player"), FRP.charTable("regions"), {}
    dreams.offered = dreams.offered or {}
    local offered = dreams.offered
    for map, reach in pairs(REACH) do
        local low, high, only = unpack(reach)
        local mine, within = not only or only == side, level >= low - AHEAD and level <= high + BEHIND
        local unseen = not walked[map] and not regions[map] and not glimpsed(map)
        local info = C_Map.GetMapInfo(map)
        if info and mine and within and unseen and not offered[map] then
            choices[#choices + 1] = { "dream_see", { place = FRP.placeName(info.name) }, { map = map } }
        end
    end
    for skill in pairs(D.texts().trade) do
        local rank = snapshot.skills[skill] or 0
        local info = not offered["skill" .. skill] and rank >= FRP.CRAFT_FIRST and rank < FRP.CRAFT_MASTER and C_SkillInfo.GetSkillLineInfoByID(skill)
        if info and FRP.filled(info.name) then choices[#choices + 1] = { "dream_learn", { craft = info.name }, { skill = skill } } end
    end
    if #choices == 0 then return end
    dreams.at = time()
    local kind, vars, about = unpack(choices[math.random(#choices)])
    offered[about.map or "skill" .. about.skill] = true
    FRP.draft(kind, vars, nil, about)
end

-- Did it come true? The page that tells it takes the place of the ordinary one.
local function comeTrue(key, value, kind, vars)
    local kept = false
    eachDream(function(entry, about)
        if about[key] == value then about.done, kept = true, kept or not entry.draft end
    end)
    if not kept or not D.wanted("Dreams") or not D.texts()[kind] then return false end -- never adopted, or no longer told
    FRP.draft(kind, vars, nil, { [key] = value })
    return true
end
function FRP.dreamOfLand(map, name) return comeTrue("map", map, "dream_land", { place = FRP.placeName(name) }) end
function FRP.dreamOfCraft(fact)
    local skill = fact.cond.skill
    if not skill or fact.cond.min < FRP.CRAFT_MASTER then return false end
    local info = C_SkillInfo.GetSkillLineInfoByID(skill)
    return comeTrue("skill", skill, "dream_craft", { craft = info and info.name or "" })
end

---------------------------------------------------------------- When: at rest, one thing at a time

function FRP.lookBack()
    if quiet() and not chapter() then dream() end
end
FRP.on("PLAYER_UPDATE_RESTING", FRP.lookBack)
local ARRIVED = 30 -- seconds after a login: the client has told what one knows, and the first page is written
FRP.on("PLAYER_ENTERING_WORLD", function() FRP.after(ARRIVED, FRP.lookBack) end)
