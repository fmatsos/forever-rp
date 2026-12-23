local _, FRP = ...
local L = FRP.L

-- The character's journal (docs/conception.md 14), without its window (JournalFrame.lua). One page per day played on
-- which something was written, several entries on it:
-- ForeverRPCharDB.journal = { { date = "2026-12-23", title, entries = { { at, hour, place, text, draft }, ... } }, ... }

local TITLE_BYTES, TEXT_BYTES = 80, 4000
local NEW_DAY = 5 * 3600 -- an evening that goes past midnight stays on its page
local CHAT_BYTES = 255
FRP.JOURNAL_TITLE_BYTES, FRP.JOURNAL_TEXT_BYTES = TITLE_BYTES, TEXT_BYTES

-- Written since the last loading: the game only saves at logout or reload.
FRP.journalUnsaved = false

function FRP.journal() return FRP.charTable("journal") end

local function today() return date("%Y-%m-%d", time() - NEW_DAY) end
function FRP.isToday(day) return day.date == today() end

-- When and where an entry begins.
function FRP.journalMoment()
    local place = FRP.filled(FRP.plain(GetSubZoneText())) or FRP.plain(GetZoneText())
    return { at = time(), hour = (GetGameTime()), place = place }
end

local function add(text, moment, first)
    local journal = FRP.journal()
    if first and journal[1] then
        moment.text = text
        table.insert(journal[1].entries, 1, moment)
        return journal[1], moment
    end
    local day = journal[#journal]
    if not day or not FRP.isToday(day) then
        day = { date = today(), entries = {} }
        journal[#journal + 1] = day
    end
    moment.text = text
    day.entries[#day.entries + 1] = moment
    return day, moment
end

-- Adds an entry to today's page, a new one when needed. Returns the day and the entry, nothing for an empty text.
function FRP.addEntry(text, moment)
    text = FRP.cleanText(text, TEXT_BYTES)
    if text == "" then return nil end
    FRP.journalUnsaved = true
    return add(text, moment)
end

-- A draft of the addon's (Drafts.lua): it does not make the journal ask to be saved. first: at the head of the first page.
function FRP.addDraft(text, moment, about, first)
    moment.draft = about
    add(text, moment, first)
    FRP.onJournal()
end

-- One more death, one more name: the draft tells it.
function FRP.rewriteDraft(entry, text)
    entry.text = text
    FRP.onJournal()
end

-- A draft kept is an entry like the others.
function FRP.keepDraft(entry)
    if entry.draft then entry.draft, FRP.journalUnsaved = nil, true end
end

-- An emptied text leaves the entry as it was: deleting is asked for. A draft that is changed is kept.
function FRP.changeEntry(entry, text)
    text = FRP.cleanText(text, TEXT_BYTES)
    if text == "" or text == entry.text then return end
    entry.text, entry.draft, FRP.journalUnsaved = text, nil, true
end

function FRP.titleDay(day, title)
    title = FRP.filled(FRP.cleanText(title, TITLE_BYTES))
    if title ~= day.title then day.title, FRP.journalUnsaved = title, true end
end

-- A day without entries is no page.
function FRP.removeEntry(day, entry)
    for i, other in ipairs(day.entries) do if other == entry then table.remove(day.entries, i) break end end
    if #day.entries == 0 then
        for i, other in ipairs(FRP.journal()) do if other == day then table.remove(FRP.journal(), i) break end end
    end
    FRP.journalUnsaved = true
end

---------------------------------------------------------------- Words

-- "Twelfth day": the pages are counted, not the days gone by.
function FRP.dayName(n)
    local name = FRP.grammar().dayName
    return name and name(n) or L.JOURNAL_DAY:format(n)
end

-- "In the evening, Thelsamar".
function FRP.momentName(entry)
    local hour = entry.hour
    local moment = hour >= 5 and hour < 9 and L.JOURNAL_MORNING or hour >= 9 and hour < 18 and L.JOURNAL_DAYTIME
        or hour >= 18 and hour < 22 and L.JOURNAL_EVENING or L.JOURNAL_NIGHT
    return FRP.filled(entry.place) and moment .. (FRP.grammar().list or ", ") .. entry.place or moment
end

-- The whole journal, to be copied, without the drafts.
function FRP.journalText()
    local out = {}
    for n, day in ipairs(FRP.journal()) do
        local entries = {}
        for _, entry in ipairs(day.entries) do
            if not entry.draft then entries[#entries + 1] = FRP.momentName(entry) .. "\n" .. entry.text end
        end
        if #entries > 0 then
            out[#out + 1] = FRP.dayName(n) .. (day.title and " - " .. day.title or "")
            for _, text in ipairs(entries) do out[#out + 1] = text end
        end
    end
    return table.concat(out, "\n\n")
end

-- The first line of a text that the chat takes, and the rest: cut after a sentence, else between two words, else
-- between two letters.
local ENDS = { "[%.!%?]+()%s", "\226\128\166()%s", "\227\128\130()", "\239\188\129()", "\239\188\159()" } -- … 。 ！ ？
local function cut(text)
    if #text <= CHAT_BYTES then return text, "" end
    local head, best = text:sub(1, CHAT_BYTES + 1), nil
    for _, pattern in ipairs(ENDS) do
        for stop in head:gmatch(pattern) do
            local quoted = text:find("^%s*\194\187", stop) -- not before a closing »
            if stop - 1 <= CHAT_BYTES and not quoted and stop > CHAT_BYTES * 0.4 and stop > (best or 0) then best = stop end
        end
    end
    best = best or head:match("^.*()%s")
    if not best then
        best = CHAT_BYTES + 1
        while text:byte(best) >= 128 and text:byte(best) < 192 do best = best - 1 end
    end
    return text:sub(1, best - 1), (text:sub(best):gsub("^%s+", ""))
end

function FRP.spokenLines(text)
    local lines = {}
    for paragraph in text:gmatch("[^\n]+") do
        local rest = paragraph:gsub("^%s+", ""):gsub("%s+$", "")
        while rest ~= "" do lines[#lines + 1], rest = cut(rest) end
    end
    return lines
end
