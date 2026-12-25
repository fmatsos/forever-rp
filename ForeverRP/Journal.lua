local _, FRP = ...
local L = FRP.L

-- The character's journal (docs/design.md 14), without its window (JournalFrame.lua). One page per day played on
-- which something was written, several entries on it:
-- ForeverRPCharDB.journal = { { date = "2026-12-23", title, entries = { { at, hour, place, text, draft, about }, ... } }, ... }
-- draft: what a draft is about (Drafts.lua); it becomes about once the player has made the entry theirs.

local TITLE_BYTES, TEXT_BYTES = 80, 4000
local NEW_DAY = 5 * 3600 -- an evening that goes past midnight stays on its page
local CHAT_BYTES = FRP.CHAT_BYTES
FRP.JOURNAL_TITLE_BYTES, FRP.JOURNAL_TEXT_BYTES = TITLE_BYTES, TEXT_BYTES

-- Written since the last loading: the game only saves at logout or reload.
FRP.journalUnsaved = false

function FRP.journal() return FRP.charTable("journal") end

function FRP.today(ago) return date("%Y-%m-%d", time() - NEW_DAY - (ago or 0) * 86400) end -- ago: so many days before
-- Today's page, once something is written on it.
function FRP.todaysPage()
    local journal = FRP.journal()
    local day = journal[#journal]
    return day and day.date == FRP.today() and day or nil
end

-- The French client gives some lands two names: "Marche de l'Ouest (Westfall)". Nobody speaks like that.
function FRP.placeName(name) return name and (name:gsub(" %(.*%)$", "")) end

-- When and where an entry begins.
function FRP.journalMoment()
    local place = FRP.filled(FRP.plain(GetSubZoneText())) or FRP.placeName(FRP.plain(GetZoneText()))
    return { at = time(), hour = FRP.hourNow(), place = place }
end

local function add(text, moment, first)
    local journal = FRP.journal()
    local day = first and journal[1] or FRP.todaysPage()
    if not day then
        day = { date = FRP.today(), entries = {} }
        journal[#journal + 1] = day
    end
    moment.text = text
    table.insert(day.entries, first and 1 or #day.entries + 1, moment)
    return day, moment
end

-- Adds an entry to today's page, a new one when needed. Returns the day and the entry, nothing for an empty text.
function FRP.addEntry(text, moment)
    text = FRP.cleanText(text, TEXT_BYTES)
    if text == "" then return nil end
    FRP.journalUnsaved = true
    return add(text, moment)
end

-- Told already, word for word: with a sentence before or after it, or more (the last page is of another hand: Drafts.lua draws it again).
local GRAVE = { mourning = true, duel_mortal = true } -- nobody jokes around them
local function unlike(text, kind)
    if kind ~= "last" then
        local bare = true
        text = FRP.unsaid(kind, function(richer)
            if bare then bare = false return text end
            return FRP.framed("page", text, richer, GRAVE[kind] and FRP.tone() == "jovial" and "noble" or nil)
        end)
    end
    FRP.remember(kind, text)
    return text
end
-- A draft of the addon's (Drafts.lua): it does not make the journal ask to be saved. first: at the head of the first page.
function FRP.addDraft(text, moment, about, first)
    moment.draft = about
    add(unlike(text, about.kind), moment, first)
    FRP.onJournal()
end

-- One more death, one more name: the draft tells it.
function FRP.rewriteDraft(entry, text)
    entry.text = unlike(text, entry.draft.kind)
    FRP.onJournal()
end

-- A draft kept is an entry like the others.
function FRP.keepDraft(entry)
    if entry.draft then entry.about, entry.draft, FRP.journalUnsaved = entry.draft, nil, true end
end

-- An emptied text leaves the entry as it was: deleting is asked for. A draft that is changed is kept.
function FRP.changeEntry(entry, text)
    text = FRP.cleanText(text, TEXT_BYTES)
    if text == "" or text == entry.text then return end
    entry.about = entry.draft or entry.about
    entry.text, entry.draft, FRP.journalUnsaved = text, nil, true
end

function FRP.titleDay(day, title)
    title = FRP.filled(FRP.cleanText(title, TITLE_BYTES))
    if title ~= day.title then day.title, FRP.journalUnsaved = title, true end
end

local function remove(list, item)
    for i, other in ipairs(list) do if other == item then return table.remove(list, i) end end
end
-- A day without entries is no page.
function FRP.removeEntry(day, entry)
    remove(day.entries, entry)
    if #day.entries == 0 then remove(FRP.journal(), day) end
    FRP.journalUnsaved = true
end

---------------------------------------------------------------- Words

-- "Twelfth day": the pages are counted, not the days gone by.
function FRP.dayName(n)
    local name = FRP.grammar().dayName
    return name and name(n) or L.JOURNAL_DAY:format(n)
end

-- The number of the chapter an entry closes (Chapters.lua), a draft or not; nil for the others.
function FRP.chapterOf(entry)
    local about = entry.draft or entry.about
    return about and about.kind == "chapter" and about.n or nil
end

-- "In the evening, Thelsamar".
local MOMENTS = { morning = L.JOURNAL_MORNING, day = L.JOURNAL_DAYTIME, evening = L.JOURNAL_EVENING, night = L.JOURNAL_NIGHT }
function FRP.momentName(entry)
    local moment = MOMENTS[FRP.partOfDay(entry.hour)]
    if FRP.filled(entry.place) then moment = moment .. (FRP.grammar().list or ", ") .. FRP.placeName(entry.place) end
    local chapter = FRP.chapterOf(entry)
    return chapter and L.JOURNAL_CHAPTER:format(chapter) .. " - " .. moment or moment
end

-- A page as plain text, without the drafts; nil when nothing else is on it.
function FRP.pageText(n)
    local day, out = FRP.journal()[n], {}
    for _, entry in ipairs(day and day.entries or {}) do
        if not entry.draft then out[#out + 1] = FRP.momentName(entry) .. "\n" .. entry.text end
    end
    if #out == 0 then return nil end
    table.insert(out, 1, FRP.dayName(n) .. (day.title and " - " .. day.title or ""))
    return table.concat(out, "\n\n")
end

-- The whole journal, to be copied, without the drafts.
function FRP.journalText()
    local out = {}
    for n in ipairs(FRP.journal()) do out[#out + 1] = FRP.pageText(n) end
    return table.concat(out, "\n\n")
end

-- As one looks for it: without capitals, accents, joined letters nor curly apostrophes. Kept for each entry: a search reads the whole
-- book at each letter typed.
local SAME = { ["\226\128\153"] = "'", ["\227\128\128"] = " ", ["\197\147"] = "oe", ["\197\146"] = "oe", ["\209\145"] = "\208\181", ["\195\159"] = "ss" }
-- ’, wide space, œ, Œ, ё, ß; the other signs stay as they are
local function simple(text)
    return (FRP.fold(FRP.lower(text)):gsub("[\195\197\209\226\227][\128-\191][\128-\191]?", SAME))
end
local simpler = setmetatable({}, { __mode = "k" }) -- entry -> { text, simple }
local function simpleEntry(entry)
    local known = simpler[entry]
    if not known or known.text ~= entry.text then
        known = { text = entry.text, simple = simple((FRP.placeName(entry.place) or "") .. "\n" .. entry.text) }
        simpler[entry] = known
    end
    return known.simple
end
local function holds(text, words)
    for _, word in ipairs(words) do if not text:find(word, 1, true) then return false end end
    return true
end
-- What is looked for, word by word; and whether a text has them all, once made searchable.
function FRP.searchWords(query)
    local words = {}
    for word in simple(FRP.cleanText(query or "", TITLE_BYTES)):gmatch("%S+") do words[#words + 1] = word end
    return words
end
FRP.searchable, FRP.hasWords = simple, holds -- hasWords(searchable(text), words)
-- The pages, the latest first: { n, day, place (of its first entry), words, chapter (the one closed that day) }. With a query, only those
-- whose title, texts and places hold all its words.
function FRP.findPages(query)
    local words, out, journal = FRP.searchWords(query), {}, FRP.journal()
    for n = #journal, 1, -1 do
        local day = journal[n]
        local parts, chapter = {}, nil
        for _, entry in ipairs(day.entries) do chapter = chapter or FRP.chapterOf(entry) end
        if #words > 0 then
            parts[1] = simple((day.title or "") .. (chapter and "\n" .. L.JOURNAL_CHAPTER:format(chapter) or ""))
            for i, entry in ipairs(day.entries) do parts[i + 1] = simpleEntry(entry) end
        end
        if holds(table.concat(parts, "\n"), words) then
            local first = day.entries[1]
            out[#out + 1] = { n = n, day = day, place = first and FRP.filled(first.place) and FRP.placeName(first.place), words = words, chapter = chapter }
        end
    end
    return out
end
-- What was found on such a page: the line to show, and whether it is still a draft; nothing without a query, or when the title alone holds
-- it. The entry that has all the words, then its line that has them all, else the first word. Asked for the pages in sight only.
function FRP.foundLine(one)
    if #one.words == 0 then return nil end
    local firstWord = { one.words[1] }
    local function best(list, read)
        for _, words in ipairs({ one.words, firstWord }) do
            for _, item in ipairs(list) do if holds(read(item), words) then return item end end
        end
    end
    local entry = best(one.day.entries, simpleEntry)
    if not entry then return nil end
    return best(FRP.spokenLines(entry.text), simple) or FRP.sentence(FRP.momentName(entry)), entry.draft ~= nil
end

-- The first line of a text that holds in so many bytes (those of the chat), and the rest: cut after a sentence, else between two words, else
-- between two letters.
local ENDS = { "[%.!%?]+()%s", "\226\128\166()%s", "\227\128\130()", "\239\188\129()", "\239\188\159()" } -- … 。 ！ ？
function FRP.cutText(text, limit)
    limit = limit or CHAT_BYTES
    if #text <= limit then return text, "" end
    local head, best = text:sub(1, limit + 1), nil
    for _, pattern in ipairs(ENDS) do
        for stop in head:gmatch(pattern) do
            local quoted = text:find("^%s*\194\187", stop) -- not before a closing »
            if stop - 1 <= limit and not quoted and stop > limit * 0.4 and stop > (best or 0) then best = stop end
        end
    end
    best = best or head:match("^.*()%s")
    if not best then
        best = limit + 1
        while text:byte(best) >= 128 and text:byte(best) < 192 do best = best - 1 end
    end
    return text:sub(1, best - 1), (text:sub(best):gsub("^%s+", ""))
end

function FRP.spokenLines(text)
    local lines = {}
    for paragraph in text:gmatch("[^\n]+") do
        local rest = paragraph:gsub("^%s+", ""):gsub("%s+$", "")
        while rest ~= "" do lines[#lines + 1], rest = FRP.cutText(rest) end
    end
    return lines
end

-- Entries read aloud: { { text, move = game emote }, ... }, a line of chat each. Setting "readGestures": match, the emote that suits the
-- line, else the one of telling as an entry begins; tell, only that one; none. The same is not played twice in a row for its words.
function FRP.readingSteps(entries)
    local how, steps, last = FRP.setting("readGestures"), {}, nil
    for _, entry in ipairs(entries) do
        for i, line in ipairs(FRP.spokenLines(entry.text)) do
            local move = how == "match" and FRP.readingMove(line) or nil
            if move and move == last then
                move = nil -- rather than telling with zest what is sad again
            elseif not move and i == 1 and how ~= "none" and FRP.canEmote(FRP.TELLING_MOVE) then
                move = FRP.TELLING_MOVE
            end
            last = move or last
            steps[#steps + 1] = { text = line, move = move }
        end
    end
    return steps
end
