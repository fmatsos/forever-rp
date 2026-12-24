local addonName, FRP = ...
local L = FRP.L

-- The journal's window: a book like the game's own, with seven faces: the page of a day, the contents, an entry being written,
-- entries read to the players around (going on by itself once launched, as far as the game allows), the whole text to copy, pages to
-- hand over, pages others have handed (Share.lua).

local WIDTH, HEIGHT, MARGIN = 400, 520, 26
local INK, PALE = { 0.18, 0.12, 0.06 }, { 0.42, 0.33, 0.22 }
local TEXT_WIDTH = WIDTH - 2 * MARGIN - 34

local book
local page      -- number of the day shown
local writing   -- { day, entry } being changed, { moment } for a new one, nil when nothing is written; text, title, about: as they were opened
local reading   -- { entries, steps = { { text, move, channel }, ... }, next, channel, turn = of the timer that counts, byHand = the client refused a line }
local picked = {} -- [entry] = true: ticked to be read, on any page
local show, startReading

local function ink(parent, colour, width) return FRP.text(parent, "QuestFont", width, colour) end

local function button(parent, width, label, onClick)
    local b = FRP.textButton(parent, width)
    b:SetText(label)
    b:SetScript("OnClick", onClick)
    return b
end

local function face(name)
    local f = CreateFrame("Frame", nil, book)
    f:SetPoint("TOPLEFT", 8, -28)
    f:SetPoint("BOTTOMRIGHT", -8, 34)
    f:Hide()
    book.faces[name] = f
    return f
end

local function scrolled(parent, top, bottom, child)
    local scroll = CreateFrame("ScrollFrame", nil, parent, "UIPanelScrollFrameTemplate")
    scroll:SetPoint("TOPLEFT", MARGIN - 8, top)
    scroll:SetPoint("BOTTOMRIGHT", -MARGIN - 8, bottom)
    child:SetParent(scroll)
    child:SetWidth(TEXT_WIDTH)
    scroll:SetScrollChild(child)
    return scroll
end

local function textBox(maxBytes)
    local box = CreateFrame("EditBox")
    box:SetMultiLine(true)
    box:SetAutoFocus(false)
    box:SetFontObject(QuestFont)
    box:SetTextColor(INK[1], INK[2], INK[3])
    if maxBytes then box:SetMaxBytes(maxBytes + 1) end
    box:SetScript("OnEscapePressed", box.ClearFocus)
    -- The line being typed stays in sight (Blizzard's own helpers for a box in a scroll frame).
    box:SetScript("OnCursorChanged", ScrollingEdit_OnCursorChanged)
    box:SetScript("OnUpdate", function(self, elapsed) ScrollingEdit_OnUpdate(self, elapsed, self:GetParent()) end)
    return box
end

---------------------------------------------------------------- The page of a day

local function glow(row)
    local texture = row:CreateTexture(nil, "HIGHLIGHT")
    texture:SetAllPoints()
    texture:SetColorTexture(0.4, 0.25, 0.1, 0.12)
end

local function kept(day) -- the entries that may be read: not the drafts
    local out = {}
    for _, entry in ipairs(day and day.entries or {}) do if not entry.draft then out[#out + 1] = entry end end
    return out
end
-- What the button reads: the entries ticked, in the order of the journal, else the page shown. How many are ticked.
local function toRead()
    local out = {}
    for _, day in ipairs(FRP.journal()) do
        for _, entry in ipairs(kept(day)) do if picked[entry] then out[#out + 1] = entry end end
    end
    if #out > 0 then return out, #out end
    return kept(FRP.journal()[page]), 0
end
local function showPicked()
    local entries, count = toRead()
    book.readPage:SetText(count > 0 and L.JOURNAL_READ_PICKED:format(count) or L.JOURNAL_READ_PAGE)
    book.readPage:SetEnabled(#entries > 0)
    local mine, all = kept(FRP.journal()[page]), true
    for _, entry in ipairs(mine) do all = all and picked[entry] == true end
    book.pickPage:SetShown(#mine > 0)
    book.pickPage:SetChecked(all)
    for _, row in ipairs(book.rows) do row.pick:SetChecked(picked[row.entry] == true) end
end

local function tick(parent, tip, onClick)
    local check = CreateFrame("CheckButton", nil, parent, "UICheckButtonTemplate")
    check:SetSize(22, 22)
    check:SetScript("OnClick", function(self)
        onClick(self:GetChecked() == true or nil)
        showPicked()
    end)
    check:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:AddLine(tip, 1, 1, 1)
        GameTooltip:Show()
    end)
    check:SetScript("OnLeave", function() GameTooltip:Hide() end)
    return check
end

local PICK = 24 -- room for the box to tick
local function entryRow(i)
    local row = CreateFrame("Button", nil, book.list)
    row:SetWidth(TEXT_WIDTH)
    row.pick = tick(row, L.JOURNAL_PICK, function(on) picked[row.entry] = on end)
    row.pick:SetPoint("TOPLEFT") -- inside the scroll frame, that cuts the rest
    row.moment, row.text = ink(row, PALE, TEXT_WIDTH - PICK), ink(row, INK, TEXT_WIDTH - PICK)
    row.moment:SetPoint("TOPLEFT", PICK, 0)
    row.text:SetPoint("TOPLEFT", row.moment, "BOTTOMLEFT", 0, -3)
    glow(row)
    row:SetScript("OnClick", function(self)
        writing = { day = self.day, entry = self.entry }
        show("write")
    end)
    row:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:AddLine(date((FRP.grammar().date or "%d/%m/%Y") .. " %H:%M", self.entry.at), 1, 1, 1)
        GameTooltip:AddLine(self.entry.draft and L.JOURNAL_DRAFT or L.JOURNAL_CLICK, 0.7, 0.7, 0.7, true)
        GameTooltip:Show()
    end)
    row:SetScript("OnLeave", function() GameTooltip:Hide() end)
    book.rows[i] = row
    return row
end

-- Puts a row of two texts, one above the other, under the last one; returns where it ends.
local function lay(row, upper, lower, between, top)
    local height = upper:GetStringHeight() + between + lower:GetStringHeight()
    row:SetHeight(height)
    row:ClearAllPoints()
    row:SetPoint("TOPLEFT", 0, -top)
    row:Show()
    return top + height
end

local function showPage()
    local journal = FRP.journal()
    page = math.max(math.min(page or #journal, #journal), 1)
    local day = journal[page]
    book.dayName:SetText(day and FRP.dayName(page) or "")
    book.dayTitle:SetText(day and day.title or "")
    book.blank:SetShown(not day)
    book.previous:SetEnabled(page > 1)
    book.next:SetEnabled(page < #journal)
    book.copy:SetEnabled(day ~= nil)
    book.share:SetEnabled(day ~= nil)
    book.others:SetEnabled(#FRP.shelf() > 0)
    local entries, top = day and day.entries or {}, 0
    for i, entry in ipairs(entries) do
        local row = book.rows[i] or entryRow(i)
        row.day, row.entry = day, entry
        row.pick:SetShown(not entry.draft)
        row.moment:SetText(FRP.sentence(FRP.momentName(entry)))
        row.text:SetText(entry.text)
        local colour = entry.draft and PALE or INK
        row.text:SetTextColor(colour[1], colour[2], colour[3])
        top = lay(row, row.moment, row.text, 3, top) + 14
    end
    for i = #entries + 1, #book.rows do book.rows[i]:Hide() end
    book.list:SetHeight(math.max(top, 1))
    showPicked()
end

local function pageButton(parent, side, x, by, onClick)
    local b, art = CreateFrame("Button", nil, parent), "Interface\\Buttons\\UI-SpellbookIcon-" .. (by < 0 and "Prev" or "Next") .. "Page-"
    b:SetSize(28, 28)
    b:SetPoint(side, x, -8)
    b:SetNormalTexture(art .. "Up")
    b:SetPushedTexture(art .. "Down")
    b:SetDisabledTexture(art .. "Disabled")
    b:SetScript("OnClick", onClick or function()
        page = page + by
        showPage()
    end)
    return b
end

-- The contents, and the search.
local function indexButton(f)
    local b = CreateFrame("Button", nil, f)
    b:SetSize(18, 18)
    b:SetPoint("TOPLEFT", 40, -13)
    b:SetNormalAtlas("common-search-magnifyingglass") -- that of the game's own search boxes
    b:SetHighlightAtlas("common-search-magnifyingglass", "ADD")
    b:SetScript("OnClick", function() show("index") end)
    b:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:AddLine(L.JOURNAL_INDEX, 1, 1, 1)
        GameTooltip:Show()
    end)
    b:SetScript("OnLeave", function() GameTooltip:Hide() end)
    return b
end

local function buildPage()
    local f = face("page")
    book.previous, book.next = pageButton(f, "TOPLEFT", 8, -1), pageButton(f, "TOPRIGHT", -8, 1)
    book.index = indexButton(f)
    book.dayName, book.dayTitle = ink(f, INK), ink(f, PALE)
    book.dayName:SetPoint("TOP", 0, -14)
    book.dayTitle:SetPoint("TOP", 0, -32)
    book.blank = ink(f, PALE, TEXT_WIDTH)
    book.blank:SetPoint("TOP", 0, -90)
    book.blank:SetText(L.JOURNAL_BLANK)
    book.list, book.rows = CreateFrame("Frame"), {}
    scrolled(f, -56, 66, book.list)
    book.pickPage = tick(f, L.JOURNAL_PICK_PAGE, function(on)
        for _, entry in ipairs(kept(FRP.journal()[page])) do picked[entry] = on end
    end)
    book.pickPage:SetPoint("TOPLEFT", 60, -11) -- after the magnifying glass
    book.readPage = button(f, 172, L.JOURNAL_READ_PAGE, function()
        startReading((toRead()))
    end)
    book.readPage:SetPoint("BOTTOMLEFT", MARGIN - 8, 36)
    book.write = button(f, 84, L.JOURNAL_WRITE, function()
        writing = { moment = FRP.journalMoment() }
        show("write")
    end)
    book.write:SetPoint("BOTTOMLEFT", MARGIN - 8, 10)
    book.copy = button(f, 84, L.JOURNAL_COPY, function() show("copy") end)
    book.copy:SetPoint("LEFT", book.write, "RIGHT", 4, 0)
    book.share = button(f, 84, L.JOURNAL_SHARE, function() show("share") end)
    book.share:SetPoint("LEFT", book.copy, "RIGHT", 4, 0)
    book.others = button(f, 84, L.JOURNAL_OTHERS, function() show("others") end)
    book.others:SetPoint("LEFT", book.share, "RIGHT", 4, 0)
end

---------------------------------------------------------------- The contents

local SCREEN = 50 -- pages listed at once
local listed = 1 -- first one of those

local function indexRow(i)
    local row = CreateFrame("Button", nil, book.pages)
    row:SetWidth(TEXT_WIDTH)
    row.name, row.line = ink(row, INK, TEXT_WIDTH), ink(row, PALE, TEXT_WIDTH)
    row.name:SetPoint("TOPLEFT")
    row.line:SetPoint("TOPLEFT", row.name, "BOTTOMLEFT", 0, -2)
    glow(row)
    row:SetScript("OnClick", function(self)
        page = self.n
        show("page")
    end)
    book.indexRows[i] = row
    return row
end

local function showIndex()
    local found, top = FRP.findPages(book.search:GetText()), 0
    if listed > #found then listed = 1 end
    for i = 1, SCREEN do
        local one, row = found[listed + i - 1], book.indexRows[i]
        row = row or one and indexRow(i)
        if row then row:SetShown(one ~= nil) end
        if one then
            row.n = one.n
            row.name:SetText(FRP.dayName(one.n) .. (one.day.title and " - " .. one.day.title or "")
                .. (one.chapter and " - " .. L.JOURNAL_CHAPTER:format(one.chapter) or ""))
            local line, draft = FRP.foundLine(one)
            row.line:SetText(line or one.place or "")
            local colour = draft and PALE or INK
            row.name:SetTextColor(colour[1], colour[2], colour[3])
            top = lay(row, row.name, row.line, 2, top) + 10
        end
    end
    book.pages:SetHeight(math.max(top, 1))
    book.none:SetText(#FRP.journal() == 0 and L.JOURNAL_BLANK or L.JOURNAL_NOT_FOUND)
    book.none:SetShown(#found == 0)
    book.newer:SetEnabled(listed > 1)
    book.older:SetEnabled(listed + SCREEN <= #found)
end

local function buildIndex()
    local f, scroll = face("index"), nil
    local function turn(by)
        return function()
            listed = math.max(listed + by * SCREEN, 1)
            showIndex()
            scroll:SetVerticalScroll(0)
        end
    end
    book.newer, book.older = pageButton(f, "TOPLEFT", 8, -1, turn(-1)), pageButton(f, "TOPRIGHT", -8, 1, turn(1))
    book.search = CreateFrame("EditBox", nil, f, "SearchBoxTemplate")
    book.search:SetSize(WIDTH - 130, 20)
    book.search:SetPoint("TOP", 0, -12)
    book.search:SetAutoFocus(false)
    book.search:HookScript("OnTextChanged", function()
        listed = 1
        if not f:IsShown() then return end
        showIndex()
        scroll:SetVerticalScroll(0)
    end)
    book.pages, book.indexRows = CreateFrame("Frame"), {}
    scroll = scrolled(f, -44, 40, book.pages)
    book.none = ink(f, PALE, TEXT_WIDTH)
    book.none:SetPoint("TOP", 0, -90)
    button(f, 110, L.BACK, function() show("page") end):SetPoint("BOTTOMLEFT", MARGIN - 8, 10)
end

---------------------------------------------------------------- An entry being written

-- Saves what is in the boxes.
local function keep()
    if not writing then return end
    local text, title = book.text:GetText(), book.title:GetText()
    if writing.entry then
        FRP.changeEntry(writing.entry, text)
        -- The addon may have made another draft of it since: it is about what the box shows.
        if writing.about and writing.entry.about then writing.entry.about = writing.about end
    else
        local day, entry = FRP.addEntry(text, writing.moment)
        if entry then writing.day, writing.entry, page = day, entry, #FRP.journal() end
    end
    -- Only a title one has changed: an entry begun before the new day goes on a page of its own.
    if writing.day and title ~= writing.title then FRP.titleDay(writing.day, title) end
end

-- Is there a text or a title typed and not kept yet? Compared with those opened: the addon may have changed a draft since.
local function typing()
    return writing ~= nil and (FRP.cleanText(book.text:GetText(), FRP.JOURNAL_TEXT_BYTES) ~= writing.text
        or FRP.cleanText(book.title:GetText(), FRP.JOURNAL_TITLE_BYTES) ~= writing.title)
end
-- Leaving the game or reloading with the book open: nothing typed is lost, a draft only looked at stays one.
FRP.on("PLAYER_LOGOUT", function() if typing() then keep() end end)

-- What cannot be undone takes a second click on the same button.
local asked
local function sure(b)
    if asked == b then return true end
    asked = b
    b:SetText(L.JOURNAL_SURE)
    return false
end

local function showWriting()
    local entry = writing.entry
    if not entry then writing.day = FRP.todaysPage() end -- the new entry goes there
    book.when:SetText(FRP.sentence(FRP.momentName(entry or writing.moment)))
    writing.about = entry and entry.draft
    writing.text, writing.title = entry and entry.text or "", writing.day and writing.day.title or ""
    book.title:SetText(writing.title)
    book.text:SetText(writing.text)
    book.delete:SetShown(entry ~= nil)
    book.read:SetShown(entry ~= nil and not entry.draft)
    book.done:SetText(entry and entry.draft and L.JOURNAL_KEEP or L.SAVE)
    book.delete:SetText(entry and entry.draft and L.JOURNAL_DISCARD or L.DELETE)
    book.cancel:SetText(L.BACK)
    asked = nil
    if not entry then book.text:SetFocus() end
end

local function buildWriting()
    local f = face("write")
    book.when = ink(f, PALE, TEXT_WIDTH)
    book.when:SetPoint("TOPLEFT", MARGIN - 8, -12)
    book.text = textBox(FRP.JOURNAL_TEXT_BYTES)
    local scroll = scrolled(f, -34, 90, book.text)
    -- A click anywhere on the page writes, not only on the lines already there.
    scroll:EnableMouse(true)
    scroll:SetScript("OnMouseDown", function() book.text:SetFocus() end)
    local label = ink(f, PALE)
    label:SetPoint("BOTTOMLEFT", MARGIN - 8, 66)
    label:SetText(L.JOURNAL_TITLE)
    book.title = CreateFrame("EditBox", nil, f, "InputBoxTemplate")
    book.title:SetSize(TEXT_WIDTH, 20)
    book.title:SetPoint("BOTTOMLEFT", MARGIN - 2, 42)
    book.title:SetAutoFocus(false)
    book.title:SetMaxBytes(FRP.JOURNAL_TITLE_BYTES + 1)
    book.title:SetScript("OnEscapePressed", book.title.ClearFocus)

    book.done = button(f, 94, L.SAVE, function()
        if writing.entry then FRP.keepDraft(writing.entry) end
        keep()
        show("page")
    end)
    book.done:SetPoint("BOTTOMLEFT", MARGIN - 8, 10)
    book.cancel = button(f, 82, L.BACK, function(self)
        if typing() and not sure(self) then return end
        show("page")
    end)
    book.cancel:SetPoint("LEFT", book.done, "RIGHT", 4, 0)
    book.read = button(f, 84, L.JOURNAL_READ, function()
        keep()
        startReading({ writing.entry })
    end)
    book.read:SetPoint("LEFT", book.cancel, "RIGHT", 4, 0)
    book.delete = button(f, 84, L.DELETE, function(self)
        if not writing.entry.draft and not sure(self) then return end
        FRP.removeEntry(writing.day, writing.entry)
        show("page")
    end)
    book.delete:SetPoint("LEFT", book.read, "RIGHT", 4, 0)
end

---------------------------------------------------------------- Read to the players around

-- Where it is read is chosen in the options.
FRP.CHANNELS = { "SAY", "EMOTE", "GROUP", "GUILD" }
function FRP.channelName(channel) -- the client's own words
    return _G[channel == "GROUP" and "PARTY" or channel] or channel
end
-- Why nobody would hear, in the client's own words; nil when someone may.
local function unheard(channel)
    if channel == "GROUP" and not IsInGroup() then return ERR_NOT_IN_GROUP or "" end
    if channel == "GUILD" and not IsInGuild() then return ERR_GUILD_PLAYER_NOT_IN_GUILD or "" end
end

-- Once launched, the reading goes on by itself, at the pace of someone listening. But outside instances the client wants a key or a
-- click for /say, /e and the emotes (docs/design.md 2): such a line waits for the next key pressed, whatever it is for.
local BYTES_A_SECOND, LEAST, RETRY = 18, 3, 2
local keys -- the frame that hears them, shown only while a line waits
local MUTE = { ESCAPE = true, LSHIFT = true, RSHIFT = true, LCTRL = true, RCTRL = true, LALT = true, RALT = true } -- the last six begin a shortcut

local function channelOf(step) return step.channel or reading.channel end
local function needsKey(step) return step.move ~= nil or channelOf(step) == "SAY" or channelOf(step) == "EMOTE" end
local function hindered() return InCombatLockdown() or C_ChatInfo.InChatMessagingLockdown() end

local function showReading()
    local step, nobody = reading.steps[reading.next], unheard(reading.channel)
    book.line:SetText(step and step.text or "")
    book.channel:SetText(nobody or FRP.channelName(reading.channel))
    book.keysHint:SetShown(keys ~= nil and keys:IsShown())
    book.say:SetEnabled(step ~= nil and not nobody)
    book.say:SetText(L.JOURNAL_SAY:format(math.min(reading.next, #reading.steps), #reading.steps))
end

-- Nothing more goes by itself, until the next click on the button.
local function pause()
    reading.turn = reading.turn + 1
    if keys then keys:Hide() end
end
local function stopReading()
    if reading then pause() end
    reading = nil
end

-- The key that closes the book must not say one more line: its own, and the one that hides the interface and closes every window.
local function closes(key)
    for _, binding in ipairs({ "FOREVERRP_JOURNAL", "TOGGLEUI" }) do
        for _, bound in ipairs({ GetBindingKey(binding) }) do if bound:match("[^-]*.$") == key then return true end end -- "CTRL--" is on "-"
    end
end

local sayNext
local function listen()
    keys = keys or FRP.keyListener(function(key)
        if reading and not MUTE[key] and not closes(key) and not hindered() then sayNext() end
    end)
    keys:Show()
    showReading()
end

local function wait(seconds)
    pause()
    local mine, turn = reading, reading.turn
    FRP.after(seconds, function()
        if mine.turn ~= turn then return end -- stopped, or said by a click meanwhile
        if hindered() then return wait(RETRY) end
        if needsKey(mine.steps[mine.next]) then listen() else sayNext() end
    end)
end

function sayNext()
    local step = reading.steps[reading.next]
    if not step then return end
    if unheard(reading.channel) then
        pause()
        return showReading()
    end
    if C_ChatInfo.InChatMessagingLockdown() then
        FRP.print("%s", L.LOCKDOWN)
        if not reading.byHand then wait(RETRY) end
        return showReading()
    end
    pause()
    local channel = channelOf(step)
    if channel == "GROUP" then channel = IsInRaid() and "RAID" or "PARTY" end
    if step.move then C_ChatInfo.PerformEmote(step.move, "none", true) end -- for nobody, not for the present target
    reading.sending, reading.refused = true, false
    C_ChatInfo.SendChatMessage(step.text, channel)
    reading.sending = false
    if reading.refused then
        reading.byHand = true
    else
        reading.next = reading.next + 1
        if not reading.steps[reading.next] then
            for _, entry in ipairs(reading.entries) do picked[entry] = nil end
        elseif not reading.byHand then
            wait(math.max(LEAST, #step.text / BYTES_A_SECOND))
        end
    end
    showReading()
end

-- The client refuses a line while it is sent (both are synchronous events): it is not lost, the button says it, and the following ones.
-- A refused emote is only missing.
for _, event in ipairs({ "ADDON_ACTION_BLOCKED", "ADDON_ACTION_FORBIDDEN" }) do
    FRP.on(event, function(_, who) if who == addonName and reading and reading.sending then reading.refused = true end end)
end
-- Another group or guild is not the one it was launched for: only a click starts it again.
for _, event in ipairs({ "GROUP_LEFT", "GROUP_ROSTER_UPDATE", "PLAYER_GUILD_UPDATE" }) do
    FRP.on(event, function()
        if not reading then return end
        if event == "GROUP_LEFT" and reading.channel == "GROUP" or unheard(reading.channel) then pause() end
        showReading()
    end)
end

-- Before the first line, said aloud, the character opens the notebook.
function startReading(entries)
    reading = { entries = entries, steps = FRP.readingSteps(entries), next = 1, turn = 0, channel = FRP.setting("readChannel") }
    if reading.channel == "SAY" then table.insert(reading.steps, 1, { text = L.JOURNAL_OPENS, channel = "EMOTE" }) end
    writing = nil
    show("read")
    sayNext()
end

local function buildReading()
    local f = face("read")
    book.line = ink(f, INK, TEXT_WIDTH)
    book.line:SetPoint("TOPLEFT", MARGIN - 8, -24)
    book.channel, book.keysHint = ink(f, PALE, TEXT_WIDTH), ink(f, PALE, TEXT_WIDTH)
    book.channel:SetPoint("BOTTOMLEFT", MARGIN - 8, 40)
    book.keysHint:SetPoint("BOTTOMLEFT", book.channel, "TOPLEFT", 0, 10)
    book.keysHint:SetText(L.JOURNAL_KEYS)
    book.say = button(f, 120, "", function() sayNext() end)
    book.say:SetPoint("BOTTOMLEFT", MARGIN - 8, 10)
    button(f, 84, L.BACK, function() show("page") end):SetPoint("LEFT", book.say, "RIGHT", 4, 0)
end

---------------------------------------------------------------- To copy

local function buildCopy()
    local f = face("copy")
    local hint = ink(f, PALE, TEXT_WIDTH)
    hint:SetPoint("TOPLEFT", MARGIN - 8, -12)
    hint:SetText(L.JOURNAL_COPY_HINT)
    book.all = textBox()
    scrolled(f, -34, 40, book.all)
    button(f, 110, L.BACK, function() show("page") end):SetPoint("BOTTOMLEFT", MARGIN - 8, 10)
end

local function showCopy()
    book.all:SetText(FRP.journalText())
    book.all:SetFocus()
    book.all:HighlightText()
end

---------------------------------------------------------------- To hand over

local latest, letter = false, nil -- the latest pages, or the one that was open; letter: { subject, texts, next }

local function showSharing()
    local name = FRP.plain(UnitIsPlayer("target")) == true and FRP.fullName("target") or nil
    if name == FRP.fullName("player") then name = nil end
    local text, cut = FRP.packPages(latest and 1 or page, latest and #FRP.journal() or page)
    book.scope:SetText(latest and L.SHARE_LATEST or L.SHARE_PAGE)
    book.hand:SetEnabled(name ~= nil and text ~= "")
    book.letter:SetEnabled(FRP.pageText(page) ~= nil and MailFrame ~= nil and MailFrame:IsShown())
    book.letter:SetText(letter and #letter.texts > 1 and L.SHARE_LETTER_N:format(letter.next, #letter.texts) or L.SHARE_LETTER)
    book.hint:SetText(text == "" and L.SHARE_EMPTY or cut and L.SHARE_CUT .. "\n\n" .. L.SHARE_HINT or L.SHARE_HINT)
    return name, text
end

local function buildSharing()
    local f = face("share")
    f:SetScript("OnShow", function() letter = nil book.status:SetText("") end)
    book.hint, book.status = ink(f, INK, TEXT_WIDTH), ink(f, PALE, TEXT_WIDTH)
    book.hint:SetPoint("TOPLEFT", MARGIN - 8, -24)
    book.status:SetPoint("BOTTOMLEFT", MARGIN - 8, 70)
    book.scope = button(f, 172, "", function()
        latest = not latest
        showSharing()
    end)
    book.scope:SetPoint("BOTTOMLEFT", MARGIN - 8, 38)
    book.hand = button(f, 112, L.SHARE_HAND, function()
        local name, text = showSharing()
        if name and text ~= "" then FRP.offerPages(name, text) end
    end)
    book.hand:SetPoint("BOTTOMLEFT", MARGIN - 8, 10)
    book.letter = button(f, 112, L.SHARE_LETTER, function()
        if not letter then
            local subject, texts = FRP.letters(page)
            letter = { subject = subject, texts = texts, next = 1 }
        end
        local status, filled = FRP.fillLetter(letter.subject, letter.texts[letter.next])
        book.status:SetText(status)
        if filled then letter.next = letter.next % #letter.texts + 1 end
        showSharing()
    end)
    book.letter:SetPoint("LEFT", book.hand, "RIGHT", 4, 0)
    button(f, 112, L.BACK, function() show("page") end):SetPoint("LEFT", book.letter, "RIGHT", 4, 0)
end
function FRP.onShareStatus(text)
    if book and book:IsShown() and book.faces.share:IsShown() then book.status:SetText(text) else FRP.print("%s", text) end
end
for _, event in ipairs({ "PLAYER_TARGET_CHANGED", "MAIL_SHOW", "MAIL_CLOSED" }) do
    FRP.on(event, function()
        FRP.after(0, function() if book and book:IsShown() and book.faces.share:IsShown() then showSharing() end end) -- once the mailbox is open
    end)
end

---------------------------------------------------------------- What others have handed

local turned -- number of the page shown, all the pages of the shelf in a row
local function showOthers()
    local all = {}
    for _, item in ipairs(FRP.shelf()) do for _, day in ipairs(item.days) do all[#all + 1] = { item = item, day = day } end end
    if #all == 0 then return show("page") end
    turned = math.max(math.min(turned or #all, #all), 1)
    local item, day, out = all[turned].item, all[turned].day, {}
    for _, entry in ipairs(day.entries) do out[#out + 1] = FRP.sentence(FRP.momentName(entry)) .. "\n" .. entry.text end
    book.from:SetText(L.SHARE_FROM:format(item.from))
    book.theirDay:SetText(FRP.dayName(day.n) .. (day.title and " - " .. day.title or ""))
    book.theirs:SetText(table.concat(out, "\n\n"))
    book.theirPage:SetHeight(math.max(book.theirs:GetStringHeight(), 1))
    book.back:SetEnabled(turned > 1)
    book.forth:SetEnabled(turned < #all)
    book.forget:SetText(L.DELETE)
    book.forget.item, asked = item, nil
end

local function buildOthers()
    local f = face("others")
    local function turn(by) return function() turned = turned + by showOthers() end end
    book.back, book.forth = pageButton(f, "TOPLEFT", 8, -1, turn(-1)), pageButton(f, "TOPRIGHT", -8, 1, turn(1))
    book.from, book.theirDay = ink(f, INK), ink(f, PALE)
    book.from:SetPoint("TOP", 0, -14)
    book.theirDay:SetPoint("TOP", 0, -32)
    book.theirPage = CreateFrame("Frame")
    book.theirs = ink(book.theirPage, INK, TEXT_WIDTH)
    book.theirs:SetPoint("TOPLEFT")
    scrolled(f, -56, 40, book.theirPage)
    button(f, 110, L.BACK, function() show("page") end):SetPoint("BOTTOMLEFT", MARGIN - 8, 10)
    book.forget = button(f, 110, L.DELETE, function(self)
        if not sure(self) then return end
        for i, item in ipairs(FRP.shelf()) do if item == self.item then table.remove(FRP.shelf(), i) break end end
        showOthers()
    end)
    book.forget:SetPoint("BOTTOMRIGHT", -MARGIN + 8, 10)
end

---------------------------------------------------------------- The book

local SHOW = { page = showPage, index = showIndex, write = showWriting, read = showReading, copy = showCopy, share = showSharing, others = showOthers }
function show(name)
    if name == "page" then
        writing = nil
        stopReading()
    end
    for face_, f in pairs(book.faces) do f:SetShown(face_ == name) end
    SHOW[name]()
    book.unsaved:SetShown(FRP.journalUnsaved)
    book.reload:SetShown(FRP.journalUnsaved)
end

-- Closing the book with pages the game has not saved: reload now? What is being typed is kept on the way.
StaticPopupDialogs.FOREVERRP_JOURNAL = { text = L.JOURNAL_ASK, button1 = YES, button2 = L.JOURNAL_LATER, OnAccept = function() C_UI.Reload() end,
    timeout = 0, whileDead = true, hideOnEscape = true }
local function askToSave(self)
    if self:IsShown() then return end -- the whole interface was hidden, not the book
    stopReading()
    if (FRP.journalUnsaved or typing()) and FRP.setting("journalAsk") and not InCombatLockdown() then StaticPopup_Show("FOREVERRP_JOURNAL") end
end

local function build()
    book = FRP.window("ForeverRPJournal", WIDTH, HEIGHT, L.JOURNAL)
    book:Hide()
    book:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        local point, _, relative, x, y = self:GetPoint()
        ForeverRPDB.positions.ForeverRPJournal = { point, relative, x, y }
    end)
    local saved = ForeverRPDB.positions.ForeverRPJournal -- where the player left it
    if saved then book:SetPoint(saved[1], UIParent, saved[2], saved[3], saved[4]) else book:SetPoint("CENTER") end
    book.faces = {}
    book:SetScript("OnHide", askToSave)
    table.insert(UISpecialFrames, "ForeverRPJournal") -- Escape closes it
    local paper = book:CreateTexture(nil, "ARTWORK")
    paper:SetPoint("TOPLEFT", 8, -28)
    paper:SetPoint("BOTTOMRIGHT", -8, 34)
    paper:SetAtlas("QuestBG-Parchment")
    buildPage()
    buildIndex()
    buildWriting()
    buildReading()
    buildCopy()
    buildSharing()
    buildOthers()
    book.unsaved = book:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    book.unsaved:SetPoint("BOTTOMLEFT", 14, 14)
    book.unsaved:SetText(L.JOURNAL_UNSAVED)
    book.reload = button(book, 160, L.JOURNAL_RELOAD, function() -- what is being typed is kept on the way (PLAYER_LOGOUT)
        C_UI.Reload()
    end)
    book.reload:SetPoint("BOTTOMRIGHT", -12, 8)
end

-- The book back where it first opens.
function FRP.resetJournalPlace()
    ForeverRPDB.positions = {}
    if not book then return end
    book:ClearAllPoints()
    book:SetPoint("CENTER")
end

-- A draft written while the page or the contents are open shows at once.
function FRP.onJournal()
    if not (book and book:IsShown()) then return end
    if book.faces.page:IsShown() then showPage() elseif book.faces.index:IsShown() then showIndex() end
end

function FRP.toggleJournal()
    FRP.prologue()
    if not book then
        build()
    elseif book:IsShown() then
        stopReading() -- OnHide does not come when the whole interface is hidden
        return book:Hide()
    end
    book:Show()
    if not writing then show("page") end -- else what was being written is still there
end
FRP.commands.journal = FRP.toggleJournal

-- Pages have just come: they open, unless one is busy with one's own.
function FRP.showShelf()
    if writing or reading or book and book:IsShown() and book.faces.share:IsShown() then return FRP.print("%s", L.SHARE_FROM:format(FRP.shelf()[#FRP.shelf()].from)) end
    if not (book and book:IsShown()) then FRP.toggleJournal() end
    turned = nil
    show("others")
end

---------------------------------------------------------------- Button on the minimap

-- Opens and closes the journal; dragged around the edge. ForeverRPDB.settings.minimapAngle: in degrees, from the right.
local minimapButton
local function onEdge()
    local angle, radius = math.rad(FRP.setting("minimapAngle")), Minimap:GetWidth() / 2 + 5
    minimapButton:ClearAllPoints()
    minimapButton:SetPoint("CENTER", Minimap, "CENTER", radius * math.cos(angle), radius * math.sin(angle))
end
local function follow() -- the cursor, while dragged
    local x, y = GetCursorPosition()
    local scale, middleX, middleY = Minimap:GetEffectiveScale(), Minimap:GetCenter()
    ForeverRPDB.settings = ForeverRPDB.settings or {}
    ForeverRPDB.settings.minimapAngle = math.floor(math.deg(math.atan2(y / scale - middleY, x / scale - middleX)) + 0.5)
    onEdge()
end
local function create()
    local b = CreateFrame("Button", "ForeverRPMinimapButton", Minimap)
    b:SetSize(31, 31)
    b:SetFrameStrata("MEDIUM")
    b:SetFrameLevel(8)
    local icon = b:CreateTexture(nil, "ARTWORK")
    icon:SetTexture("Interface\\Icons\\INV_Misc_Book_09")
    icon:SetSize(18, 18)
    icon:SetPoint("CENTER")
    icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    local ring = b:CreateTexture(nil, "OVERLAY")
    ring:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
    ring:SetSize(53, 53)
    ring:SetPoint("TOPLEFT")
    b:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")
    b:SetScript("OnClick", FRP.toggleJournal)
    b:RegisterForDrag("LeftButton")
    b:SetScript("OnDragStart", function(self) GameTooltip:Hide() self:SetScript("OnUpdate", follow) end)
    b:SetScript("OnDragStop", function(self) self:SetScript("OnUpdate", nil) end)
    b:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_LEFT")
        GameTooltip:AddLine(L.JOURNAL, 1, 1, 1)
        GameTooltip:AddLine(L.MINIMAP_HINT, 0.7, 0.7, 0.7, true)
        GameTooltip:Show()
    end)
    b:SetScript("OnLeave", function() GameTooltip:Hide() end)
    return b
end
function FRP.updateMinimapButton()
    if not minimapButton then
        if not FRP.setting("minimap") then return end
        minimapButton = create()
    end
    minimapButton:SetShown(FRP.setting("minimap"))
    onEdge()
end
FRP.on("PLAYER_LOGIN", FRP.updateMinimapButton)
