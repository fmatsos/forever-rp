local _, FRP = ...

-- Long stories (docs/roadmap.md, 0.6.0): several steps lead to a deed of the legend. The journal says when one begins, the page of the deed
-- recalls it, and a chapter names one left unfinished. Which steps lead where: ThreadLinks.lua. The texts are in the packs (Threads.lua); a
-- language that has none writes nothing.
-- ForeverRPCharDB.threads = { day = when a beginning was last told, begun = { [fact id] = { at, day, step, start } } }
-- start: "who, where", nil when nobody in particular was there. Told of the one the first step was handed to, and never what comes next.

local D = FRP.drafting
local LONG = 14 * 86400 -- from then on, it began long ago

local leads, told = {}, {} -- quest id -> facts it leads to; quest id -> true when it is a deed itself
for _, fact in ipairs(FRP.CATALOG) do
    for step in (FRP.THREADS[fact.id] or ""):gmatch("%d+") do
        step = tonumber(step)
        leads[step] = leads[step] or {}
        table.insert(leads[step], fact.id)
    end
    for _, one in ipairs(fact.cond.any or { fact.cond }) do if one.quest then told[one.quest] = true end end
end

local function texts() return D.texts() and D.texts().thread end
local function begun()
    local threads = FRP.charTable("threads")
    threads.begun = threads.begun or {}
    return threads.begun
end
local function over(id)
    local known = FRP.charTable("facts")[id]
    return known ~= nil and known.active
end

local function tellBeginning(step, start)
    local source, threads = texts(), FRP.charTable("threads")
    if not source or told[step] or threads.day == FRP.today() or not D.wanted("Deeds") then return end
    threads.day = FRP.today()
    local text = D.write(D.any(source.start[FRP.tone()]), { start = start })
    local _, class = UnitClass("player")
    local own = source.class[class]
    if own and math.random(3) == 1 then text = text .. FRP.space() .. D.write(D.any(own), {}) else text = D.withMoment(text) end
    FRP.addDraft(text, FRP.journalMoment(), { kind = "thread", step = step, start = start })
end

local who -- the one a quest is being handed to
FRP.on("QUEST_COMPLETE", function()
    local guid, name = UnitGUID("npc"), UnitName("npc")
    who = not FRP.isSecret(guid) and not FRP.isSecret(name) and FRP.creatureId(guid) and FRP.filled(name) or nil
end)
FRP.on("QUEST_TURNED_IN", function(_, step)
    local name = who
    who = nil
    if not leads[step] then return end
    local done = {}
    for _, quest in ipairs(C_QuestLog.GetAllCompletedQuestIDs() or {}) do
        if quest ~= step then done[quest] = true end
    end
    if not next(done) and UnitLevel("player") > 2 then return end -- the client has not told yet what was done before
    local threads, moment, new = begun(), FRP.journalMoment(), false
    local start = name and FRP.filled(moment.place) and name .. (FRP.grammar().list or ", ") .. FRP.placeName(moment.place) or nil
    for _, id in ipairs(leads[step]) do
        local before = threads[id] ~= nil or over(id)
        for other in FRP.THREADS[id]:gmatch("%d+") do before = before or done[tonumber(other)] end -- begun before the addon looked
        if not before then
            threads[id], new = { at = moment.at, day = FRP.today(), step = step, start = start }, true
        end
    end
    if new and start then tellBeginning(step, start) end
end)

-- What the page of a deed adds when one remembers how it began; nil otherwise.
function FRP.recallThread(id)
    local thread, source = begun()[id], texts()
    if not thread or not thread.start or not source then return nil end
    local age = thread.day == FRP.today() and "today" or thread.day == FRP.today(1) and "yesterday" or time() - thread.at < LONG and "days" or "long"
    return D.write(D.any(source.recall[age][FRP.tone()]), { start = thread.start })
end

-- For a chapter: the oldest beginning whose page is still in the journal and whose end has not come. Each is named once.
function FRP.unfinishedThread()
    local source, ended = texts(), {}
    if not source then return nil end
    for id, thread in pairs(begun()) do if over(id) then ended[thread.step] = true end end
    for _, day in ipairs(FRP.journal()) do
        for _, entry in ipairs(day.entries) do
            local about = entry.draft or entry.about
            if about and about.kind == "thread" and not about.named and not ended[about.step] then
                about.named = true
                return D.write(D.any(source.open[FRP.tone()]), { start = about.start })
            end
        end
    end
end
