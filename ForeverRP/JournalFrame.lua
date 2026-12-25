local addonName, FRP = ...
local L = FRP.L

-- The journal's window: an open book, the game's own spellbook (docs/design.md 14), with seven faces: the page of a day, which runs over
-- both sides and is turned when it is longer; the contents, an entry being written, entries read to the players around (going on by itself
-- once launched, as far as the game allows), the whole text to copy, pages to hand over, pages others have handed (Share.lua). On those six,
-- the text is on the right.

local SIDE, HEIGHT = 480, 520 -- of one side of the book
local LEFT, RIGHT, TEXT_WIDTH = 56, 534, 370 -- where the texts begin on each side: clear of the fold and of the worn edges
local TOP, BOTTOM, FOOT = 70, 78, 24 -- what the texts leave free above and below; where the buttons stand
local INK, PALE = { 0.18, 0.12, 0.06 }, { 0.34, 0.25, 0.15 }

local book
local page      -- number of the day shown
local leaf = math.huge -- which two sides of that day, from 1; beyond the last one: the last one
local leaves = 1 -- how many the day takes
local writing   -- { day, entry } being changed, { moment } for a new one, nil when nothing is written; text, title, about: as they were opened
local reading   -- { entries, steps = { { text, move, channel }, ... }, next, channel, turn = of the timer that counts, byHand = the client refused a line }
local picked = {} -- [entry] = true: ticked to be read, on any page
local show, startReading

-- The book's own font for the Latin alphabet, the game's font for the others: a name for CreateFontString. The game's for all on
-- the clients whose alphabet it does not have, and if anything fails: how the client refuses a font is not known, and the book must open.
function FRP.bookFont(name, game, file, height)
    if ("ruRU koKR zhCN zhTW"):find(GetLocale(), 1, true) then return game end
    file = "Interface\\AddOns\\ForeverRP\\Media\\Fonts\\" .. file
    local made, problem = pcall(function()
        local try = CreateFont(name .. "Try")
        try:SetFont(file, height, "")
        assert((try:GetFont() or "") ~= "") -- refused in silence
        local members = { { alphabet = "roman", file = file, height = height, flags = "" } }
        for _, alphabet in ipairs({ "korean", "simplifiedchinese", "traditionalchinese", "russian" }) do
            local theirs, size, flags = _G[game]:GetFontObjectForAlphabet(alphabet):GetFont()
            members[#members + 1] = { alphabet = alphabet, file = theirs, height = size, flags = flags or "" }
        end
        CreateFontFamily(name, members)
    end)
    if made and _G[name] then return name end
    FRP.on("PLAYER_LOGIN", function() FRP.log("font %s: %s", name, tostring(problem)) end) -- nothing can be logged before the saved data are there
    return game
end
local TEXT = FRP.bookFont("ForeverRPBookText", "QuestFont", "texgyrepagella-regular.otf", 14)
local MOMENT = FRP.bookFont("ForeverRPBookMoment", "Fancy16Font", "texgyrepagella-italic.otf", 16)
local SUBTITLE = FRP.bookFont("ForeverRPBookSubtitle", "Fancy16Font", "texgyrepagella-regular.otf", 16)
local LINE = FRP.bookFont("ForeverRPBookLine", "Fancy18Font", "texgyrepagella-regular.otf", 18) -- the one being read aloud
local TITLE = FRP.bookFont("ForeverRPBookTitle", "Fancy22Font", "texgyrepagella-regular.otf", 22)

local function ink(parent, colour, width, font) return FRP.text(parent, font or TEXT, width, colour) end

-- A button in the colours of the binding, bronze on dark: the game's own.
local function button(parent, width, label, onClick)
    local b, art = CreateFrame("Button", nil, parent), "common-button-tertiary-%s-small"
    b:SetSize(width, 24)
    b:SetNormalAtlas(art:format("normal"))
    b:SetPushedAtlas(art:format("pressed"))
    b:SetDisabledAtlas(art:format("disabled"))
    b:SetHighlightAtlas(art:format("hover"), "ADD")
    for _, texture in ipairs({ b:GetNormalTexture(), b:GetPushedTexture(), b:GetDisabledTexture(), b:GetHighlightTexture() }) do
        texture:SetTextureSliceMargins(8, 8, 8, 8) -- wider than drawn: only the middle is stretched
    end
    b:SetNormalFontObject("GameFontNormal")
    b:SetHighlightFontObject("GameFontHighlight")
    b:SetDisabledFontObject("GameFontDisable")
    b:SetText(" ") -- the font string must exist to be bounded: too long, a text is cut with "..."
    local words = b:GetFontString()
    words:SetWidth(width - 14)
    words:SetWordWrap(false)
    b:SetText(label)
    b:SetScript("OnClick", onClick)
    return b
end

-- In the dark band above the pages: where one goes, from the left. What one does with a text is under it, at the foot of the right side.
local function band(...)
    for i = 1, select("#", ...) do select(i, ...):SetPoint("TOPLEFT", 24 + (i - 1) * 116, -8) end
end
local function back(f) band(button(f, 112, L.BACK, function() show("page") end)) end

-- What a left side begins with, underlined: a flourish between two lines.
local function heading(f, text)
    local fs, flourish = ink(f, INK, TEXT_WIDTH, TITLE), f:CreateTexture(nil, "ARTWORK")
    fs:SetJustifyH("CENTER")
    fs:SetPoint("TOPLEFT", LEFT, -TOP)
    fs:SetText(text or "")
    flourish:SetTexture("Interface\\AddOns\\ForeverRP\\Media\\Flourish.blp")
    flourish:SetSize(72, 18)
    flourish:SetPoint("TOP", fs, "BOTTOM", 0, -1)
    for from, to in pairs({ RIGHT = "LEFT", LEFT = "RIGHT" }) do
        local line = f:CreateTexture(nil, "ARTWORK")
        line:SetColorTexture(INK[1], INK[2], INK[3], 0.4)
        line:SetSize(113, 1)
        line:SetPoint(from, flourish, to, from == "RIGHT" and -6 or 6, 0)
    end
    return fs
end

local function face(name)
    local f = CreateFrame("Frame", nil, book)
    f:SetAllPoints()
    f:Hide()
    book.faces[name] = f
    return f
end

-- On the right side; the bar is in its margin.
local function scrolled(parent, child)
    local scroll = CreateFrame("ScrollFrame", nil, parent, "UIPanelScrollFrameTemplate")
    scroll:SetPoint("TOPLEFT", RIGHT, -TOP)
    scroll:SetPoint("BOTTOMRIGHT", RIGHT + TEXT_WIDTH - 2 * SIDE, FOOT + 34)
    child:SetParent(scroll)
    child:SetWidth(TEXT_WIDTH)
    scroll:SetScrollChild(child)
    return scroll
end

local function textBox(maxBytes)
    local box = CreateFrame("EditBox")
    box:SetMultiLine(true)
    box:SetAutoFocus(false)
    box:SetFontObject(_G[TEXT])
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
    for _, row in ipairs(book.rows) do
        row.pick:SetChecked(picked[row.entry] == true)
        row.showTick()
    end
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

local PICK = 24 -- room for the box to tick, at the end of the line of the moment
local function entryRow(i)
    local row = CreateFrame("Button", nil, book.faces.page)
    row:SetWidth(TEXT_WIDTH)
    row.pick = tick(row, L.JOURNAL_PICK, function(on) picked[row.entry] = on end)
    row.pick:SetPoint("TOPRIGHT", 0, 3)
    -- Seen when it is ticked, or under the mouse; the row is left when the mouse goes to its box.
    function row.showTick() row.pick:SetAlpha((picked[row.entry] or row:IsMouseOver()) and 1 or 0) end
    row.pick:HookScript("OnEnter", row.showTick)
    row.pick:HookScript("OnLeave", row.showTick)
    row.moment, row.text = ink(row, PALE, TEXT_WIDTH - PICK, MOMENT), ink(row, INK, TEXT_WIDTH)
    row.moment:SetPoint("TOPLEFT")
    glow(row)
    row:SetScript("OnClick", function(self)
        writing = { day = self.day, entry = self.entry }
        show("write")
    end)
    row:SetScript("OnEnter", function(self)
        self.showTick()
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:AddLine(date((FRP.grammar().date or "%d/%m/%Y") .. " %H:%M", self.entry.at), 1, 1, 1)
        GameTooltip:AddLine(self.entry.draft and L.JOURNAL_DRAFT or L.JOURNAL_CLICK, 0.7, 0.7, 0.7, true)
        GameTooltip:Show()
    end)
    row:SetScript("OnLeave", function(self)
        self.showTick()
        GameTooltip:Hide()
    end)
    book.rows[i] = row
    return row
end

local function tall(measure, text)
    measure:SetText(text)
    return measure:GetStringHeight()
end

-- Where a text may go on overleaf: after a blank or, in Chinese, after any sign but before a full stop or a comma; anywhere: after any letter.
local function breaks(text, anywhere)
    local out = {}
    for at, sign in text:gmatch("()([\1-\127\194-\244][\128-\191]*)") do
        local stop = at + #sign - 1
        local following = text:sub(stop + 1, stop + 3)
        if anywhere or sign:find("^%s") or sign:find("^[\227-\233]") and not (following:find("^\227\128") or following:find("^\239\188")) then
            out[#out + 1] = stop
        end
    end
    return out
end

-- The longest beginning of a text that holds in a height, and what is left; nil when not even a line holds.
local function cut(text, room)
    if tall(book.measure, text) <= room then return text end
    for _, anywhere in ipairs({ false, true }) do -- a word longer than a line is cut too
        local stops = breaks(text, anywhere)
        local low, high = 0, #stops
        while low < high do
            local middle = math.ceil((low + high) / 2)
            if tall(book.measure, text:sub(1, stops[middle])) <= room then low = middle else high = middle - 1 end
        end
        if low > 0 then
            local rest = text:sub(stops[low] + 1):gsub("^%s+", "")
            return (text:sub(1, stops[low]):gsub("%s+$", "")), rest ~= "" and rest or nil
        end
    end
end

-- The entries of a day in pieces, laid from side to side: 1 and 2 are seen together, then 3 and 4.
local function flow(day)
    local pieces, side, y = {}, 1, 0
    for _, entry in ipairs(day and day.entries or {}) do
        local text, moment = entry.text, FRP.sentence(FRP.momentName(entry))
        while text do
            local top = side % 2 == 0 and TOP or day.title and TOP + 72 or TOP + 56 -- under the name and the title of the day
            local above = moment and tall(book.measureMoment, moment) + 3 or 0
            local here, rest = cut(text, HEIGHT - BOTTOM - top - y - above)
            if not here and y == 0 then here = text end -- never: a side holds more than a line
            if here then
                local height = above + tall(book.measure, here)
                pieces[#pieces + 1] = { entry = entry, moment = moment, text = here, side = side, top = top + y, above = above, height = height }
                text, moment, y = rest, nil, y + height + 14
            end
            if rest or not here then side, y = side + 1, 0 end
        end
    end
    return pieces, math.ceil(side / 2)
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
    local pieces
    pieces, leaves = flow(day)
    leaf = math.min(leaf, leaves)
    book.dayName:SetText(day and FRP.dayName(page) or "")
    book.dayTitle:SetText(day and day.title or "")
    book.blank:SetShown(not day)
    book.previous:SetEnabled(page > 1 or leaf > 1)
    book.next:SetEnabled(page < #journal or leaf < leaves)
    book.copy:SetEnabled(day ~= nil)
    book.share:SetEnabled(day ~= nil)
    book.others:SetEnabled(#FRP.shelf() > 0)
    local shown = 0
    for _, piece in ipairs(pieces) do
        if math.ceil(piece.side / 2) == leaf then
            shown = shown + 1
            local row, entry = book.rows[shown] or entryRow(shown), piece.entry
            row.day, row.entry = day, entry
            row.pick:SetShown(piece.moment ~= nil and not entry.draft)
            row.moment:SetText(piece.moment or "")
            row.text:SetText(piece.text)
            row.text:SetPoint("TOPLEFT", 0, -piece.above)
            local colour = entry.draft and PALE or INK
            row.text:SetTextColor(colour[1], colour[2], colour[3])
            row:SetHeight(piece.height)
            row:ClearAllPoints()
            row:SetPoint("TOPLEFT", piece.side % 2 == 1 and LEFT or RIGHT, -piece.top)
            row:Show()
        end
    end
    for i = shown + 1, #book.rows do book.rows[i]:Hide() end
    showPicked()
end

-- Through the sides of the day, then to the day before or after.
local function turnPage(by)
    if leaf + by >= 1 and leaf + by <= leaves then
        leaf = leaf + by
    elseif FRP.journal()[page + by] then
        page, leaf = page + by, by < 0 and math.huge or 1
    else
        return
    end
    showPage()
end

-- In the lower corners of the book.
local function pageButton(parent, by, onClick)
    local b, art = CreateFrame("Button", nil, parent), "Interface\\Buttons\\UI-SpellbookIcon-" .. (by < 0 and "Prev" or "Next") .. "Page-"
    b:SetSize(28, 28)
    b:SetPoint(by < 0 and "BOTTOMLEFT" or "BOTTOMRIGHT", by < 0 and 24 or -24, 20)
    b:SetNormalTexture(art .. "Up")
    b:SetPushedTexture(art .. "Down")
    b:SetDisabledTexture(art .. "Disabled")
    b:SetScript("OnClick", onClick or function() turnPage(by) end)
    return b
end

-- The contents, and the search.
local function indexButton(f)
    local b = CreateFrame("Button", nil, f)
    b:SetSize(18, 18)
    b:SetPoint("TOPLEFT", LEFT, -TOP - 2)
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
    book.previous, book.next = pageButton(f, -1), pageButton(f, 1)
    f:EnableMouseWheel(true)
    f:SetScript("OnMouseWheel", function(_, delta) turnPage(-delta) end)
    book.index = indexButton(f)
    book.dayName, book.dayTitle = heading(f), ink(f, PALE, TEXT_WIDTH, SUBTITLE)
    book.dayTitle:SetJustifyH("CENTER")
    book.dayTitle:SetWordWrap(false)
    book.dayTitle:SetPoint("TOP", book.dayName, "BOTTOM", 0, -20)
    book.blank = ink(f, PALE, TEXT_WIDTH)
    book.blank:SetPoint("TOPLEFT", LEFT, -TOP - 56)
    book.blank:SetText(L.JOURNAL_BLANK)
    book.rows = {}
    -- Never seen, nor hidden: the client may not measure what is hidden.
    book.measure, book.measureMoment = ink(f, INK, TEXT_WIDTH), ink(f, INK, TEXT_WIDTH - PICK, MOMENT)
    for _, measure in ipairs({ book.measure, book.measureMoment }) do
        measure:SetPoint("TOPLEFT")
        measure:SetAlpha(0)
    end
    book.write = button(f, 112, L.JOURNAL_WRITE, function()
        writing = { moment = FRP.journalMoment() }
        show("write")
    end)
    book.copy = button(f, 112, L.JOURNAL_COPY, function() show("copy") end)
    book.share = button(f, 112, L.JOURNAL_SHARE, function() show("share") end)
    book.others = button(f, 112, L.JOURNAL_OTHERS, function() show("others") end)
    band(book.write, book.copy, book.share, book.others)
    book.readPage = button(f, 190, L.JOURNAL_READ_PAGE, function()
        startReading((toRead()))
    end)
    book.readPage:SetPoint("TOPRIGHT", -44, -8) -- beside the cross
    book.pickPage = tick(f, L.JOURNAL_PICK_PAGE, function(on)
        for _, entry in ipairs(kept(FRP.journal()[page])) do picked[entry] = on end
    end)
    book.pickPage:SetPoint("RIGHT", book.readPage, "LEFT", -4, 0)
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
        page, leaf = self.n, 1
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
    book.newer, book.older = pageButton(f, -1, turn(-1)), pageButton(f, 1, turn(1))
    local title = heading(f, L.JOURNAL_INDEX)
    book.search = CreateFrame("EditBox", nil, f, "SearchBoxTemplate")
    book.search:SetSize(TEXT_WIDTH - 60, 20)
    book.search:SetPoint("TOP", title, "BOTTOM", 0, -30)
    book.search:SetAutoFocus(false)
    book.search:HookScript("OnTextChanged", function()
        listed = 1
        if not f:IsShown() then return end
        showIndex()
        scroll:SetVerticalScroll(0)
    end)
    book.pages, book.indexRows = CreateFrame("Frame"), {}
    scroll = scrolled(f, book.pages)
    book.none = ink(f, PALE, TEXT_WIDTH)
    book.none:SetPoint("TOPLEFT", RIGHT, -TOP)
    back(f)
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
        if entry then writing.day, writing.entry, page, leaf = day, entry, #FRP.journal(), math.huge end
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
    book.when = heading(f)
    book.text = textBox(FRP.JOURNAL_TEXT_BYTES)
    local scroll = scrolled(f, book.text)
    -- A click anywhere on the page writes, not only on the lines already there.
    scroll:EnableMouse(true)
    scroll:SetScript("OnMouseDown", function() book.text:SetFocus() end)
    local label = ink(f, PALE, TEXT_WIDTH)
    label:SetPoint("TOPLEFT", book.when, "BOTTOMLEFT", 0, -36)
    label:SetText(L.JOURNAL_TITLE)
    book.title = CreateFrame("EditBox", nil, f)
    book.title:SetSize(TEXT_WIDTH, 24)
    book.title:SetPoint("TOPLEFT", label, "BOTTOMLEFT", 0, -4)
    book.title:SetFontObject(_G[SUBTITLE])
    book.title:SetTextColor(INK[1], INK[2], INK[3])
    local line = book.title:CreateTexture(nil, "ARTWORK") -- to write on
    line:SetColorTexture(INK[1], INK[2], INK[3], 0.6)
    line:SetHeight(1)
    line:SetPoint("BOTTOMLEFT")
    line:SetPoint("BOTTOMRIGHT")
    book.title:SetAutoFocus(false)
    book.title:SetMaxBytes(FRP.JOURNAL_TITLE_BYTES + 1)
    book.title:SetScript("OnEscapePressed", book.title.ClearFocus)

    book.done = button(f, 130, L.SAVE, function()
        if writing.entry then FRP.keepDraft(writing.entry) end
        keep()
        show("page")
    end)
    book.cancel = button(f, 112, L.BACK, function(self)
        if typing() and not sure(self) then return end
        show("page")
    end)
    book.read = button(f, 110, L.JOURNAL_READ, function()
        keep()
        startReading({ writing.entry })
    end)
    book.delete = button(f, 110, L.DELETE, function(self)
        if not writing.entry.draft and not sure(self) then return end
        FRP.removeEntry(writing.day, writing.entry)
        show("page")
    end)
    band(book.cancel)
    book.delete:SetPoint("BOTTOMLEFT", RIGHT, FOOT) -- away from the one that saves
    book.done:SetPoint("BOTTOMLEFT", RIGHT + TEXT_WIDTH - 130, FOOT)
    book.read:SetPoint("RIGHT", book.done, "LEFT", -4, 0)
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
        if reading and not MUTE[key] and not closes(key) and not hindered() then sayNext("key") end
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
        if needsKey(mine.steps[mine.next]) then listen() else sayNext("timer") end
    end)
end

function sayNext(by) -- by: what made it go, "click", "key" or "timer"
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
        FRP.log("reading: line %d of %d refused, by %s", reading.next, #reading.steps, by)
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
    sayNext("click") -- before the page goes: a click seems not to count any more once its button is hidden (docs/design.md 14)
    show("read")
end

local function buildReading()
    local f = face("read")
    book.line = ink(f, INK, TEXT_WIDTH, LINE)
    book.line:SetPoint("TOPLEFT", RIGHT, -TOP)
    book.channel, book.keysHint = ink(f, PALE, TEXT_WIDTH), ink(f, PALE, TEXT_WIDTH)
    book.channel:SetPoint("TOPLEFT", heading(f, L.JOURNAL), "BOTTOMLEFT", 0, -34)
    book.keysHint:SetPoint("TOPLEFT", book.channel, "BOTTOMLEFT", 0, -10)
    book.keysHint:SetText(L.JOURNAL_KEYS)
    book.say = button(f, 180, "", function() sayNext("click") end)
    book.say:SetPoint("BOTTOMLEFT", RIGHT, FOOT)
    back(f)
end

---------------------------------------------------------------- To copy

local function buildCopy()
    local f = face("copy")
    local hint = ink(f, PALE, TEXT_WIDTH)
    hint:SetPoint("TOPLEFT", heading(f, L.JOURNAL_COPY), "BOTTOMLEFT", 0, -34)
    hint:SetText(L.JOURNAL_COPY_HINT)
    book.all = textBox()
    scrolled(f, book.all)
    back(f)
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
    heading(f, L.JOURNAL_SHARE)
    book.hint:SetPoint("TOPLEFT", RIGHT, -TOP)
    book.status:SetPoint("BOTTOMLEFT", RIGHT, FOOT + 34)
    book.scope = button(f, 150, "", function()
        latest = not latest
        showSharing()
    end)
    book.hand = button(f, 104, L.SHARE_HAND, function()
        local name, text = showSharing()
        if name and text ~= "" then FRP.offerPages(name, text) end
    end)
    book.letter = button(f, 108, L.SHARE_LETTER, function()
        if not letter then
            local subject, texts = FRP.letters(page)
            letter = { subject = subject, texts = texts, next = 1 }
        end
        local status, filled = FRP.fillLetter(letter.subject, letter.texts[letter.next])
        book.status:SetText(status)
        if filled then letter.next = letter.next % #letter.texts + 1 end
        showSharing()
    end)
    book.scope:SetPoint("BOTTOMLEFT", RIGHT, FOOT)
    book.hand:SetPoint("LEFT", book.scope, "RIGHT", 4, 0)
    book.letter:SetPoint("LEFT", book.hand, "RIGHT", 4, 0)
    back(f)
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
    book.back, book.forth = pageButton(f, -1, turn(-1)), pageButton(f, 1, turn(1))
    book.from, book.theirDay = heading(f), ink(f, PALE, TEXT_WIDTH, SUBTITLE)
    book.theirDay:SetJustifyH("CENTER")
    book.theirDay:SetPoint("TOP", book.from, "BOTTOM", 0, -20)
    book.theirPage = CreateFrame("Frame")
    book.theirs = ink(book.theirPage, INK, TEXT_WIDTH)
    book.theirs:SetPoint("TOPLEFT")
    scrolled(f, book.theirPage)
    book.forget = button(f, 110, L.DELETE, function(self)
        if not sure(self) then return end
        for i, item in ipairs(FRP.shelf()) do if item == self.item then table.remove(FRP.shelf(), i) break end end
        showOthers()
    end)
    book.forget:SetPoint("BOTTOMLEFT", RIGHT, FOOT)
    back(f)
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
    local unsaved = FRP.journalUnsaved and name ~= "write" -- one button that saves is enough there
    book.unsaved:SetShown(unsaved)
    book.reload:SetShown(unsaved)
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
    book = FRP.window("ForeverRPJournal", 2 * SIDE, HEIGHT)
    book:SetClampedToScreen(true) -- the place kept may be that of the narrow book of before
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
    for side, middle in pairs({ Left = "BOTTOMRIGHT", Right = "TOPLEFT" }) do
        local paper, art = book:CreateTexture(nil, "BACKGROUND"), "spellbook-Page-" .. side .. "-C60"
        paper:SetPoint(side == "Left" and "TOPLEFT" or "BOTTOMRIGHT")
        paper:SetPoint(middle, book, side == "Left" and "BOTTOM" or "TOP")
        paper:SetAtlas(C_Texture.GetAtlasInfo(art) and art or "QuestBG-Parchment") -- ink on nothing could not be read
    end
    buildPage()
    buildIndex()
    buildWriting()
    buildReading()
    buildCopy()
    buildSharing()
    buildOthers()
    book.unsaved = ink(book, INK, TEXT_WIDTH) -- not pale: the paper is dark there
    book.unsaved:SetPoint("BOTTOMLEFT", LEFT, FOOT + 28)
    book.unsaved:SetText(L.JOURNAL_UNSAVED)
    book.reload = button(book, 180, L.JOURNAL_RELOAD, function() -- what is being typed is kept on the way (PLAYER_LOGOUT)
        C_UI.Reload()
    end)
    book.reload:SetPoint("BOTTOMLEFT", LEFT, FOOT)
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
    icon:SetTexture("Interface\\AddOns\\ForeverRP\\Media\\Emblem.blp")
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
