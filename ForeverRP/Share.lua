local _, FRP = ...
local L = FRP.L

-- Pages of the journal handed to another player who has the addon (docs/conception.md 14), without the window (JournalFrame.lua).
-- One offers, the other accepts, the pages go in plain text by the logged channel the client has for what players write, and the
-- reader keeps a copy apart from their own journal: ForeverRPCharDB.shelf = { { from, at, days = { { n, title, entries } } }, ... }
-- Messages (Comm.lua), all whispered: SHARE id parts | YES id | NO id | PAGE id i text | DONE id

local PART_BYTES, MAX_PARTS = 200, 60
local SHELF = 30                          -- pages of others kept: the oldest go first
local ANSWER_WAIT, PARTS_WAIT = 65, 20    -- seconds before giving up
local PART_GAP, THROTTLED_GAP = 0.15, 1
local ASK_AGAIN = 30                      -- the same person cannot ask more often

---------------------------------------------------------------- The pages, in plain text

-- "\;" ends a record, "\," a field: D, number, title for a day; E, hour, place, text for an entry.
local function field(text) return (tostring(text or ""):gsub("\\", "\\\\"):gsub("\n", "\\n")) end
local function record(...)
    local fields = { ... }
    for i = 1, select("#", ...) do fields[i] = field(fields[i]) end
    return table.concat(fields, "\\,") .. "\\;"
end

-- The pages from the number first to the number last, without the drafts, as many as fit: the latest first.
function FRP.packPages(first, last)
    local days, room = {}, PART_BYTES * MAX_PARTS - 4 * MAX_PARTS -- a part may be cut short of a sign
    for n = last, first, -1 do
        local day = FRP.journal()[n]
        local out, full = { record("D", n, day.title) }, false
        local size = #out[1]
        for _, entry in ipairs(day.entries) do
            if not entry.draft then
                local text = record("E", entry.hour, entry.place, entry.text)
                if size + #text > room then full = true break end
                out[#out + 1], size = text, size + #text
            end
        end
        if #out > 1 then
            table.insert(days, 1, table.concat(out))
            room = room - size
        end
        if full then break end
    end
    return table.concat(days)
end

local MARKS = { n = "\n", ["\\"] = "\\" }
function FRP.unpackPages(text)
    local days, fields, current = {}, {}, ""
    for plain, mark in text:gmatch("([^\\]*)\\(.)") do
        current = current .. plain
        if MARKS[mark] then
            current = current .. MARKS[mark]
        else
            fields[#fields + 1], current = current, ""
            if mark == ";" then
                local kind, number = fields[1], tonumber(fields[2])
                if kind == "D" and number then
                    days[#days + 1] = { n = math.max(1, math.floor(number)), title = FRP.filled(FRP.cleanText(fields[3], FRP.JOURNAL_TITLE_BYTES)), entries = {} }
                elseif kind == "E" and number and #days > 0 then
                    local entries, said = days[#days].entries, FRP.cleanText(fields[4], FRP.JOURNAL_TEXT_BYTES)
                    if said ~= "" then entries[#entries + 1] = { hour = math.floor(number) % 24, place = FRP.cleanText(fields[3], FRP.JOURNAL_TITLE_BYTES), text = said } end
                end
                fields = {}
            end
        end
    end
    for i = #days, 1, -1 do if #days[i].entries == 0 then table.remove(days, i) end end
    return days
end

local function parts(text)
    local list = {}
    while text ~= "" do
        local stop = math.min(PART_BYTES, #text)
        while stop < #text and text:byte(stop + 1) >= 128 and text:byte(stop + 1) < 192 do stop = stop - 1 end -- between two signs
        list[#list + 1], text = text:sub(1, stop), text:sub(stop + 1)
    end
    return list
end

---------------------------------------------------------------- Handing over

local offer      -- { id, to, parts } under way
local count = 0
-- What becomes of it, for the window: FRP.onShareStatus(text).
local function tell(message, name) FRP.onShareStatus(message:format(name)) end

local function whisper(kind, id, payload, name, logged)
    return FRP.send(kind .. " " .. id .. (payload and " " .. payload or ""), "WHISPER", name, logged)
end

function FRP.offerPages(name, text)
    if offer and offer.sending then return end
    count = count + 1
    local mine = { id = ("%d%03d"):format(time() % 100000, count % 1000), to = name, parts = parts(text) }
    local result = whisper("SHARE", mine.id, #mine.parts, name)
    if result == "Lockdown" then return FRP.onShareStatus(L.LOCKDOWN) end
    offer = mine
    tell(L.SHARE_OFFERED, name)
    C_Timer.After(ANSWER_WAIT, function()
        if offer == mine and not mine.sending then
            offer = nil
            tell(L.SHARE_SILENT, name)
        end
    end)
end

local function sendPart(mine, i)
    if offer ~= mine then return end
    local part = mine.parts[i]
    if not part then
        C_Timer.After(PARTS_WAIT, function()
            if offer == mine then offer = nil tell(L.SHARE_LOST, mine.to) end
        end)
        return
    end
    local result = whisper("PAGE", mine.id, i .. " " .. part, mine.to, true)
    if result == "Lockdown" or result == "Error" then
        offer = nil
        return tell(L.SHARE_LOST, mine.to)
    end
    local throttled = result:find("Throttle") ~= nil
    C_Timer.After(throttled and THROTTLED_GAP or PART_GAP, function() sendPart(mine, throttled and i or i + 1) end)
end

---------------------------------------------------------------- Being handed pages

local incoming   -- { id, from, parts, got, n, last } accepted, being received
local asking     -- { id, from, n } the question on screen
local askedAt = {}

local function answer(kind, question) whisper(kind, question.id, nil, question.from) end

StaticPopupDialogs.FOREVERRP_SHARE = { text = L.SHARE_ASK, button1 = YES, button2 = NO, timeout = 60, whileDead = true, hideOnEscape = true,
    OnAccept = function()
        incoming = { id = asking.id, from = asking.from, n = asking.n, parts = {}, got = 0 }
        local mine = incoming
        answer("YES", asking)
        asking = nil
        local seen = 0
        local function watch() -- as long as something comes
            if incoming ~= mine then return end
            if mine.got == seen then
                incoming = nil
                return FRP.print("%s", L.SHARE_LOST:format(mine.from))
            end
            seen = mine.got
            C_Timer.After(PARTS_WAIT, watch)
        end
        C_Timer.After(PARTS_WAIT, watch)
    end,
    OnCancel = function()
        if asking then answer("NO", asking) end
        asking = nil
    end,
}

function FRP.shelf() return FRP.charTable("shelf") end

FRP.onShare = {
    SHARE = function(from, id, payload)
        local n, now = tonumber(payload), GetTime()
        if not n or n < 1 or n > MAX_PARTS or n % 1 ~= 0 then return end
        if askedAt[from] and now - askedAt[from] < ASK_AGAIN then return end
        askedAt[from] = now
        if asking or incoming or not FRP.setting("receivePages") or InCombatLockdown() or C_FriendList.IsIgnored(from) then
            return answer("NO", { id = id, from = from })
        end
        asking = { id = id, from = from, n = n }
        StaticPopup_Show("FOREVERRP_SHARE", from)
    end,
    YES = function(from, id)
        if not offer or offer.id ~= id or offer.to ~= from or offer.sending then return end
        offer.sending = true
        tell(L.SHARE_SENDING, from)
        sendPart(offer, 1)
    end,
    NO = function(from, id)
        if not offer or offer.id ~= id or offer.to ~= from or offer.sending then return end
        offer = nil
        tell(L.SHARE_REFUSED, from)
    end,
    PAGE = function(from, id, payload)
        local mine = incoming
        if not mine or mine.id ~= id or mine.from ~= from then return end -- never accepted
        local i, text = payload:match("^(%d+) (.*)$")
        i = tonumber(i)
        if not i or i < 1 or i > mine.n or mine.parts[i] or #text > PART_BYTES then return end
        mine.parts[i], mine.got = text, mine.got + 1
        if mine.got < mine.n then return end
        incoming = nil
        answer("DONE", mine)
        local days = FRP.unpackPages(table.concat(mine.parts))
        if #days == 0 then return end
        local shelf = FRP.shelf()
        shelf[#shelf + 1] = { from = from, at = time(), days = days }
        if #shelf > SHELF then table.remove(shelf, 1) end
        FRP.showShelf()
    end,
    DONE = function(from, id)
        if not offer or offer.id ~= id or offer.to ~= from then return end
        offer = nil
        tell(L.SHARE_DONE, from)
    end,
}

---------------------------------------------------------------- A letter of the game: also for those who have no addon

local LETTER = 480 -- signs; the client takes 500
-- A page as letters. Returns the subject and the list of texts.
function FRP.letters(n)
    local rest, list = FRP.pageText(n), {}
    while rest and rest ~= "" do
        local stop, signs = 0, 0
        while stop < #rest and signs < LETTER do
            stop, signs = stop + 1, signs + 1
            while stop < #rest and rest:byte(stop + 1) >= 128 and rest:byte(stop + 1) < 192 do stop = stop + 1 end
        end
        list[#list + 1], rest = FRP.cutText(rest, stop)
    end
    return L.SHARE_FROM:format(FRP.filled(FRP.identity().name) or UnitName("player")), list
end

-- Fills the game's own letter; the player chooses who it is for and sends it. False without a mailbox.
function FRP.fillLetter(subject, text)
    if not (MailFrame and MailFrame:IsShown()) then return false end
    if not SendMailFrame:IsShown() then MailFrameTab_OnClick(nil, 2) end
    SendMailSubjectEditBox:SetText(subject)
    SendMailBodyEditBox:SetText(text)
    return true
end
