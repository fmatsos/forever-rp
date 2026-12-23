local _, FRP = ...
local L = FRP.L

-- Character sheet (/frp) and the lines added to one's own tooltip (docs/conception.md 8). The legend is computed by
-- Engine.lua; this file only shows it. The "Why?" view is out of character: sources, dates and numbers.

local GOLD, TEXT, GREY = { 1, 0.82, 0 }, { 0.9, 0.9, 0.9 }, { 0.7, 0.7, 0.7 }
local WIDTH, ROW_HEIGHT = 560, 46

local function quoted(look)
    local grammar = FRP.grammar()
    return FRP.filled(look) and grammar.open:gsub("^[ :%.]+", ""):gsub("^：", "") .. look .. grammar.close
end

-- Lines for the tooltip: title, epithet, first sight, at most two facts, character.
function FRP.tooltipLines()
    local legend, identity, lines = FRP.legend, FRP.identity(), {}
    if not legend then return lines end
    local function add(line, colour) if line then lines[#lines + 1] = { line, colour } end end
    add(FRP.filled(identity.title), TEXT)
    add(legend.epithet, GOLD)
    add(quoted(identity.look), GREY)
    for i = 1, 2 do add(legend.shown[i], TEXT) end
    add(legend.character, GREY)
    add(legend.unknown, GREY)
    return lines
end

if TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall and Enum.TooltipDataType then
    TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Unit, function(tooltip)
        if tooltip ~= GameTooltip or not FRP.legend then return end
        local ok, _, unit = pcall(tooltip.GetUnit, tooltip)
        if not ok or not unit or FRP.isSecret(unit) then return end
        local guid = UnitGUID(unit)
        if FRP.isSecret(guid) then return end
        if guid ~= FRP.legend.guid then
            local line = FRP.setting("metTooltip") and UnitIsPlayer(unit) and FRP.encounterLine(guid, UnitSex(unit))
            if line then tooltip:AddLine(line, GREY[1], GREY[2], GREY[3], true) end
            return
        end
        if not FRP.setting("legendTooltip") then return end
        for _, line in ipairs(FRP.tooltipLines()) do
            tooltip:AddLine(line[1], line[2][1], line[2][2], line[2][3], true)
        end
    end)
end

---------------------------------------------------------------- Sheet

local sheet

local function text(parent, font, width)
    local fs = parent:CreateFontString(nil, "OVERLAY", font)
    fs:SetJustifyH("LEFT")
    if width then
        fs:SetWidth(width)
        fs:SetWordWrap(true)
    end
    return fs
end

local function dateText(since)
    if not since then return L.BEFORE_INSTALL end
    return L.SINCE:format(date(FRP.grammar().date or "%d/%m/%Y", since))
end

local function statusText(entry)
    if entry.notoriety < 1 then return L.TOO_COMMON end
    if entry.capped then return L.TOO_EARLY end
    return L.NOTORIETY:format(entry.notoriety)
end

local function axesText(fact)
    local axes = fact.axes or {}
    if not axes.good and not axes.law then return nil end
    return L.FACT_AXES:format(axes.good or 0, axes.law or 0)
end

local function factRow(i)
    local row = CreateFrame("Frame", nil, sheet.child)
    row:SetSize(WIDTH - 60, ROW_HEIGHT)
    row:SetPoint("TOPLEFT", 0, -40 - (i - 1) * ROW_HEIGHT)
    row.check = CreateFrame("CheckButton", nil, row, "UICheckButtonTemplate")
    row.check:SetPoint("TOPLEFT", 0, 2)
    row.check:SetScript("OnClick", function(self) FRP.setHidden(row.id, not self:GetChecked()) end)
    row.phrase = text(row, "GameFontHighlightSmall", WIDTH - 100)
    row.phrase:SetPoint("TOPLEFT", 32, -2)
    row.source = text(row, "GameFontDisableSmall", WIDTH - 100)
    row.source:SetPoint("TOPLEFT", row.phrase, "BOTTOMLEFT", 0, -2)
    return row
end

local function updateRows()
    local legend = FRP.legend
    sheet.header:SetText(L.WHY_AXES:format(legend.good, legend.law, legend.confidence) .. "\n" .. L.WHY_HINT)
    for i, entry in ipairs(legend.all) do
        local row = sheet.rows[i] or factRow(i)
        sheet.rows[i] = row
        row.id = entry.fact.group
        row.check:SetChecked(not entry.hidden)
        row.phrase:SetText(entry.text)
        local details = { FRP.source(entry.fact, FRP.lastSnapshot), dateText(entry.since), statusText(entry) }
        details[#details + 1] = axesText(entry.fact)
        row.source:SetText(table.concat(details, " · "))
        row:Show()
    end
    for i = #legend.all + 1, #sheet.rows do sheet.rows[i]:Hide() end
    sheet.child:SetHeight(40 + #legend.all * ROW_HEIGHT)
end

local function update()
    if not sheet or not sheet:IsShown() or not FRP.legend then return end
    local legend, identity = FRP.legend, FRP.identity()
    sheet.name:SetText(FRP.filled(identity.name) or FRP.fullName("player") or UnitName("player"))
    sheet.titleLine:SetText(identity.title or "")
    sheet.epithet:SetText(legend.epithet or "")
    sheet.look:SetText(quoted(identity.look) or "")
    sheet.status:SetText(L["STATUS_" .. identity.status:upper()])
    sheet.body:SetText(legend.unknown or table.concat(legend.shown, "\n"))
    sheet.character:SetText(legend.character or "")
    if sheet.mode == "why" then updateRows() end
end
FRP.onLegend = update

-- Lower part of the sheet: nothing or one of these, by height. Its button reads "Back" while it is open, else its name
-- (L.WHY, L.REPLIES...).
local PARTS = { "why", "replies", "gestures", "identity" }
local HEIGHTS = { why = 560, replies = 680, gestures = 680, identity = 560 }
local function setMode(mode)
    if sheet.mode == mode then mode = nil end
    sheet.mode = mode
    for _, name in ipairs(PARTS) do
        sheet[name]:SetShown(name == mode)
        sheet[name .. "Button"]:SetText(name == mode and L.BACK or L[name:upper()])
    end
    sheet:SetHeight(HEIGHTS[mode] or 300)
    if mode and sheet[mode].load then sheet[mode].load() end
    update()
end

---------------------------------------------------------------- Parts

local function part(f)
    local p = CreateFrame("Frame", nil, f)
    p:SetPoint("TOPLEFT", f.character, "BOTTOMLEFT", 0, -14)
    p:SetPoint("BOTTOMRIGHT", -16, 44)
    p:Hide()
    return p
end

local function button(parent, width, x, y, label)
    local b = FRP.textButton(parent, width)
    b:SetPoint("TOPLEFT", x, y)
    if label then b:SetText(label) end
    return b
end

local function caption(parent, y, label)
    local fs = text(parent, "GameFontNormalSmall")
    fs:SetPoint("TOPLEFT", 0, y)
    fs:SetText(label)
end

local function input(parent, width, y, maxBytes)
    local box = CreateFrame("EditBox", nil, parent, "InputBoxTemplate")
    box:SetSize(width, 22)
    box:SetPoint("TOPLEFT", 6, y)
    box:SetAutoFocus(false)
    box:SetMaxBytes(maxBytes + 1)
    box:SetScript("OnEscapePressed", box.ClearFocus)
    return box
end

local function scrollFrame(parent, y, height)
    local scroll = CreateFrame("ScrollFrame", nil, parent, "UIPanelScrollFrameTemplate")
    scroll:SetPoint("TOPLEFT", 0, y)
    scroll:SetSize(WIDTH - 80, height)
    return scroll
end

-- A checkbox per item, in three columns: { [item] = check }. onClick(item, checked).
local function grid(parent, items, y, width, onClick)
    local checks = {}
    for i, item in ipairs(items) do
        local check = CreateFrame("CheckButton", nil, parent, "UICheckButtonTemplate")
        check:SetSize(20, 20)
        check:SetPoint("TOPLEFT", ((i - 1) % 3) * width, y - math.floor((i - 1) / 3) * 19)
        check.label = text(check, "GameFontHighlightSmall")
        check.label:SetPoint("LEFT", check, "RIGHT", 2, 0)
        check:SetScript("OnClick", function(self) onClick(item, self:GetChecked() == true) end)
        checks[item] = check
    end
    return checks
end
-- The labels cut at the width of their column.
local function cutLabels(checks, width)
    for _, check in pairs(checks) do
        check.label:SetWidth(width - 26)
        check.label:SetWordWrap(false)
    end
end

local STATUSES = { "rp", "open", "hrp" }
local TONE_CHOICES = { false, "noble", "rustre", "mysterious", "jovial" }
local function nextIn(list, value)
    for i, v in ipairs(list) do if v == value then return list[i % #list + 1] end end
    return list[1]
end

local function buildIdentity(f)
    local p = part(f)
    caption(p, 0, L.ID_NAME)
    local name = input(p, WIDTH - 80, -14, 40)
    caption(p, -44, L.ID_TITLE)
    local title = input(p, WIDTH - 80, -58, 60)
    caption(p, -88, L.ID_LOOK)
    local look = input(p, WIDTH - 80, -102, 120)
    local tone = button(p, 200, 0, -140)
    local choice
    local function showTone()
        tone:SetText(L.TONE .. (choice and FRP.tr(FRP.TONE_LABELS[choice]) or L.TONE_AUTO))
    end
    tone:SetScript("OnClick", function() choice = nextIn(TONE_CHOICES, choice) showTone() end)
    button(p, 110, 210, -140, L.SAVE):SetScript("OnClick", function()
        local identity = FRP.identity()
        identity.name, identity.title = FRP.cleanText(name:GetText(), 40), FRP.cleanText(title:GetText(), 60)
        identity.look, identity.tone = FRP.cleanText(look:GetText(), 120), choice or nil
        setMode(nil)
        FRP.updatePanel("target")
    end)
    p.load = function()
        local identity = FRP.identity()
        name:SetText(identity.name or "")
        title:SetText(identity.title or "")
        look:SetText(identity.look or "")
        choice = identity.tone or false
        showTone()
    end
    return p
end

-- Replies part: for a kind of received emote, or one received emote of it, the game emotes and the gestures
-- offered in the reply bubble. The finer level wins; "Reset" goes back to the level above.
local function buildReplies(f)
    local p = part(f)
    local kind, token = FRP.RESPONSE_ORDER[1], nil -- no token: the whole kind
    local function tokensOf(k)
        local list, texts = { false }, {}
        for _, row in ipairs(FRP.EMOTE_AT_ME) do
            local t = row[2]
            -- Two emotes may have the same text: only the first is ever recognised.
            if FRP.EMOTE_KIND[t] == k and not list[t] and not texts[row[1]] then list[t], list[#list + 1] = true, t end
            texts[row[1]] = true
        end
        return list
    end
    local kindPick = button(p, 200, 0, 0)
    local tokenPick = button(p, WIDTH - 250, 206, 0)
    local current = text(p, "GameFontHighlightSmall", WIDTH - 60)
    current:SetPoint("TOPLEFT", 0, -28)
    local reset = button(p, 110, 0, -50, L.RESET)
    caption(p, -80, L.REPLY_EMOTES:format(FRP.MAX_REPLY_EMOTES))
    local scroll = scrollFrame(p, -96, 150)
    local child = CreateFrame("Frame", nil, scroll)
    child:SetSize(WIDTH - 80, 20)
    scroll:SetScrollChild(child)
    caption(p, -254, L.REPLY_GESTURES)

    local emoteChecks, gestureChecks, built, load = {}, {}, nil, nil
    local function buildEmoteChecks()
        if next(emoteChecks) then return end
        emoteChecks = grid(child, FRP.EMOTES, 0, 150, function(emote, checked)
            if not FRP.setReplyEmote(kind, token, emote, checked) then FRP.print(L.REPLY_FULL, FRP.MAX_REPLY_EMOTES) end
            load()
        end)
        cutLabels(emoteChecks, 150)
        for emote, check in pairs(emoteChecks) do check.label:SetText(FRP.emoteLabel(emote)) end
        child:SetHeight(20 + math.ceil(#FRP.EMOTES / 3) * 19)
    end
    local function buildGestureChecks() -- again only when the player's gestures have changed
        local ids = table.concat(FRP.allGestures(), " ")
        if ids == built then return end
        built = ids
        for _, check in pairs(gestureChecks) do check:Hide() end
        gestureChecks = grid(p, FRP.allGestures(), -270, 170, function(gesture, checked)
            if token then FRP.setTokenGesture(token, gesture, checked) else FRP.setReply(gesture, kind, checked) end
            load()
        end)
        cutLabels(gestureChecks, 170)
    end

    load = function()
        buildEmoteChecks()
        buildGestureChecks()
        kindPick:SetText(FRP.tr(FRP.RESPONSE_KINDS[kind].label) .. "  >")
        tokenPick:SetText((token and FRP.receivedLabel(token) or L.TOKEN_ALL) .. "  >")
        local emotes, level = FRP.replyEmotes(kind, token)
        local names, chosen = {}, {}
        for i, emote in ipairs(emotes) do names[i], chosen[emote] = FRP.emoteLabel(emote), true end
        current:SetText(L.REPLY_CURRENT:format(table.concat(names, FRP.grammar().list or ", "), L["REPLY_FROM_" .. level:upper()]))
        for emote, check in pairs(emoteChecks) do check:SetChecked(chosen[emote] == true) end
        for gesture, check in pairs(gestureChecks) do
            check.label:SetText(FRP.gestureLabel(gesture))
            local library, ofKind = FRP.RESPONSE_KINDS[kind].gesture == gesture, FRP.isReply(gesture, kind)
            check:SetChecked(library or ofKind or FRP.isTokenGesture(token, gesture))
            -- Inherited gestures (the library's choice, the kind's when a single emote is shown) are fixed here.
            check:SetEnabled(not (library or token and ofKind))
        end
    end
    kindPick:SetScript("OnClick", function() kind, token = nextIn(FRP.RESPONSE_ORDER, kind), nil load() end)
    tokenPick:SetScript("OnClick", function() token = nextIn(tokensOf(kind), token or false) or nil load() end)
    reset:SetScript("OnClick", function() FRP.resetReplies(kind, token) load() end)
    p.load = load
    f.replyControls = { kindPick = kindPick, tokenPick = tokenPick, reset = reset,
        emoteChecks = function() return emoteChecks end, gestureChecks = function() return gestureChecks end }
    return p
end

-- Gestures part: lines of a library gesture or of the player's own gestures, and the kinds of received emote
-- each one is also offered for in the reply bubble.
local function buildGestures(f)
    local p = part(f)
    local gesture = FRP.GESTURE_ORDER[1]
    local pick = button(p, 200, 0, 0)
    local add = button(p, 90, 206, 0, L.NEW_GESTURE)
    local remove = button(p, 90, 300, 0, L.DELETE)
    local label = input(p, 200, -28, 40)
    local hint = text(p, "GameFontDisableSmall", WIDTH - 60)
    hint:SetPoint("TOPLEFT", 0, -54)
    local scroll = scrollFrame(p, -104, 80)
    local box = CreateFrame("EditBox", nil, scroll)
    box:SetMultiLine(true)
    box:SetAutoFocus(false)
    box:SetFontObject(ChatFontNormal or GameFontHighlight)
    box:SetWidth(WIDTH - 90)
    box:SetScript("OnEscapePressed", box.ClearFocus)
    scroll:SetScrollChild(box)
    caption(p, -192, L.REPLY_TO)
    local checks = grid(p, FRP.RESPONSE_ORDER, -208, 140, function(kind, checked) FRP.setReply(gesture, kind, checked) end)
    for kind, check in pairs(checks) do check.label:SetText(FRP.tr(FRP.RESPONSE_KINDS[kind].label)) end

    local function load()
        local builtin = FRP.GESTURES[gesture]
        pick:SetText(FRP.gestureLabel(gesture) .. "  >")
        remove:SetShown(not builtin)
        label:SetShown(not builtin)
        label:SetText(builtin and "" or FRP.gestureLabel(gesture))
        if builtin then
            hint:SetText(L.GESTURE_HINT:format(FRP.tr(FRP.TONE_LABELS[FRP.tone()]), table.concat(FRP.exampleLines(gesture, 3), "\n")))
        else
            hint:SetText(L.CUSTOM_HINT)
        end
        local own = ForeverRPCharDB.lines and ForeverRPCharDB.lines[gesture]
        box:SetText(own and table.concat(own, "\n") or "")
        for kind, check in pairs(checks) do
            -- The library's own reply is always offered: shown ticked and fixed.
            local fixed = builtin and FRP.RESPONSE_KINDS[kind].gesture == gesture
            check:SetChecked(fixed or FRP.isReply(gesture, kind))
            check:SetEnabled(not fixed)
        end
    end
    pick:SetScript("OnClick", function() gesture = nextIn(FRP.allGestures(), gesture) load() end)
    add:SetScript("OnClick", function()
        local id = FRP.addCustomGesture(L.NEW_GESTURE_NAME:format(#FRP.customGestures() + 1))
        if id then gesture = id load() end
    end)
    remove:SetScript("OnClick", function()
        FRP.removeCustomGesture(gesture)
        gesture = FRP.GESTURE_ORDER[1]
        load()
        FRP.updatePanel("target")
    end)
    local save = FRP.textButton(p, 110)
    save:SetPoint("BOTTOMLEFT", 0, 0)
    save:SetText(L.SAVE)
    save:SetScript("OnClick", function()
        local lines = {}
        for line in (box:GetText() .. "\n"):gmatch("([^\n]*)\n") do
            line = FRP.cleanText(line, 200)
            if line ~= "" then lines[#lines + 1] = line end
        end
        FRP.charTable("lines")[gesture] = #lines > 0 and lines or nil
        for _, custom in ipairs(FRP.customGestures()) do
            if custom.id == gesture then custom.label = FRP.filled(FRP.cleanText(label:GetText(), 40)) or custom.label end
        end
        box:ClearFocus()
        label:ClearFocus()
        load()
        FRP.updatePanel("target")
    end)
    p.load = load
    f.gestureControls = { pick = pick, add = add, remove = remove, label = label, box = box, save = save, checks = checks }
    return p
end

local function build()
    local f = FRP.window("ForeverRPSheet", WIDTH, 300)
    f:SetPoint("CENTER")
    if UISpecialFrames then table.insert(UISpecialFrames, "ForeverRPSheet") end -- Escape closes it

    local title = text(f, "GameFontHighlight")
    title:SetPoint("TOP", 0, -5)
    title:SetText(L.SHEET_TITLE)
    f.name = text(f, "GameFontHighlightLarge")
    f.name:SetPoint("TOPLEFT", 18, -34)
    f.titleLine = text(f, "GameFontHighlightSmall")
    f.titleLine:SetPoint("TOPLEFT", f.name, "BOTTOMLEFT", 0, -3)
    f.epithet = text(f, "GameFontNormal")
    f.epithet:SetPoint("TOPLEFT", f.titleLine, "BOTTOMLEFT", 0, -4)
    f.look = text(f, "GameFontHighlightSmall", WIDTH - 40)
    f.look:SetPoint("TOPLEFT", f.epithet, "BOTTOMLEFT", 0, -6)
    f.look:SetTextColor(GREY[1], GREY[2], GREY[3])
    f.body = text(f, "GameFontHighlight", WIDTH - 40)
    f.body:SetPoint("TOPLEFT", f.look, "BOTTOMLEFT", 0, -10)
    f.body:SetSpacing(4)
    f.character = text(f, "GameFontHighlightSmall", WIDTH - 40)
    f.character:SetPoint("TOPLEFT", f.body, "BOTTOMLEFT", 0, -10)
    f.character:SetTextColor(GREY[1], GREY[2], GREY[3])

    f.journalButton = FRP.textButton(f, 88, 24)
    f.journalButton:SetPoint("TOPRIGHT", -12, -30)
    f.journalButton:SetText(L.JOURNAL)
    f.journalButton:SetScript("OnClick", FRP.toggleJournal)

    local previous
    for _, mode in ipairs(PARTS) do
        local b = FRP.textButton(f, 88, 24)
        if previous then b:SetPoint("RIGHT", previous, "LEFT", -6, 0) else b:SetPoint("BOTTOMRIGHT", -12, 12) end
        b:SetText(L[mode:upper()])
        b:SetScript("OnClick", function() setMode(mode) end)
        f[mode .. "Button"], previous = b, b
    end
    f.status = FRP.textButton(f, 160, 24)
    f.status:SetPoint("BOTTOMLEFT", 12, 12)
    f.status:SetScript("OnClick", function()
        local identity = FRP.identity()
        identity.status = nextIn(STATUSES, identity.status)
        update()
        FRP.updatePanel("target")
    end)

    f.why = CreateFrame("ScrollFrame", nil, f, "UIPanelScrollFrameTemplate")
    f.why:SetPoint("TOPLEFT", f.character, "BOTTOMLEFT", -2, -14) -- right under the legend, whatever its length
    f.why:SetPoint("BOTTOMRIGHT", -34, 44)
    f.child = CreateFrame("Frame", nil, f.why)
    f.child:SetSize(WIDTH - 60, 40)
    f.why:SetScrollChild(f.child)
    f.header = text(f.child, "GameFontNormalSmall", WIDTH - 60)
    f.header:SetPoint("TOPLEFT", 0, 0)
    f.why:Hide()
    f.rows = {}
    f.identity = buildIdentity(f)
    f.gestures = buildGestures(f)
    f.replies = buildReplies(f)
    f:SetScript("OnShow", update)
    sheet = f
end

function FRP.toggleSheet()
    if not sheet then build() sheet:Hide() end
    if sheet:IsShown() then return sheet:Hide() end
    FRP.refresh()
    sheet:Show()
    update()
end
