local _, FRP = ...
local L = FRP.L

-- Character sheet (/frp) and the lines added to one's own tooltip (docs/conception.md 8). The legend is computed by
-- Engine.lua; this file only shows it. The "Why?" view is out of character: sources, dates and numbers.

local GOLD, TEXT, GREY = { 1, 0.82, 0 }, { 0.9, 0.9, 0.9 }, { 0.7, 0.7, 0.7 }
local WIDTH, ROW_HEIGHT = 560, 46

-- Lines for the tooltip: epithet, at most two facts, character.
function FRP.tooltipLines()
    local legend, lines = FRP.legend, {}
    if not legend then return lines end
    local identity = FRP.identity()
    if identity.title and identity.title ~= "" then lines[#lines + 1] = { identity.title, TEXT } end
    if legend.epithet then lines[#lines + 1] = { legend.epithet, GOLD } end
    if identity.look and identity.look ~= "" then lines[#lines + 1] = { "« " .. identity.look .. " »", GREY } end
    for i = 1, math.min(2, #legend.shown) do lines[#lines + 1] = { legend.shown[i], TEXT } end
    if legend.character then lines[#lines + 1] = { legend.character, GREY } end
    if legend.unknown then lines[#lines + 1] = { legend.unknown, GREY } end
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
            local line = UnitIsPlayer(unit) and FRP.encounterLine(guid, UnitSex(unit))
            if line then tooltip:AddLine(line, GREY[1], GREY[2], GREY[3], true) end
            return
        end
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
    return L.SINCE:format(date("%d/%m/%Y", since))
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

local function buildRows()
    local child, legend = sheet.child, FRP.legend
    sheet.header:SetText(L.WHY_AXES:format(legend.good, legend.law, legend.confidence) .. "\n" .. L.WHY_HINT)
    for i, entry in ipairs(legend.all) do
        local row = sheet.rows[i]
        if not row then
            row = CreateFrame("Frame", nil, child)
            row:SetSize(WIDTH - 60, ROW_HEIGHT)
            row:SetPoint("TOPLEFT", 0, -40 - (i - 1) * ROW_HEIGHT)
            row.check = CreateFrame("CheckButton", nil, row, "UICheckButtonTemplate")
            row.check:SetPoint("TOPLEFT", 0, 2)
            row.check:SetScript("OnClick", function(self) FRP.setHidden(row.id, not self:GetChecked()) end)
            row.phrase = text(row, "GameFontHighlightSmall", WIDTH - 100)
            row.phrase:SetPoint("TOPLEFT", 32, -2)
            row.source = text(row, "GameFontDisableSmall", WIDTH - 100)
            row.source:SetPoint("TOPLEFT", row.phrase, "BOTTOMLEFT", 0, -2)
            sheet.rows[i] = row
        end
        row.id = entry.fact.group
        row.check:SetChecked(not entry.hidden)
        row.phrase:SetText(entry.text)
        local details = { FRP.source(entry.fact, FRP.lastSnapshot), dateText(entry.since), statusText(entry) }
        details[#details + 1] = axesText(entry.fact)
        row.source:SetText(table.concat(details, " · "))
        row:Show()
    end
    for i = #legend.all + 1, #sheet.rows do sheet.rows[i]:Hide() end
    child:SetHeight(40 + #legend.all * ROW_HEIGHT)
end

local function update()
    if not sheet or not sheet:IsShown() or not FRP.legend then return end
    local legend = FRP.legend
    local identity = FRP.identity()
    sheet.name:SetText(identity.name and identity.name ~= "" and identity.name or FRP.fullName("player") or UnitName("player"))
    sheet.titleLine:SetText(identity.title or "")
    sheet.epithet:SetText(legend.epithet or "")
    sheet.look:SetText(identity.look and identity.look ~= "" and ("« " .. identity.look .. " »") or "")
    sheet.status:SetText(L["STATUS_" .. identity.status:upper()])
    local lines = {}
    for _, line in ipairs(legend.shown) do lines[#lines + 1] = line end
    if legend.unknown then lines[#lines + 1] = legend.unknown end
    sheet.body:SetText(table.concat(lines, "\n"))
    sheet.character:SetText(legend.character or "")
    if sheet.mode == "why" then buildRows() end
end
FRP.onLegend = update

-- Lower part of the sheet: nothing, "why", "identity" or "gestures". The button of the open part reads "Back".
local MODES = { why = "WHY", identity = "IDENTITY", gestures = "GESTURES", replies = "REPLIES" }
local function setMode(mode)
    if sheet.mode == mode then mode = nil end
    sheet.mode = mode
    for name, key in pairs(MODES) do
        sheet[name]:SetShown(name == mode)
        sheet[name .. "Button"]:SetText(name == mode and L.BACK or L[key])
    end
    sheet:SetHeight((mode == "gestures" or mode == "replies") and 680 or mode and 560 or 300)
    if mode == "identity" then sheet.loadIdentity() elseif mode == "gestures" then sheet.loadGestures()
    elseif mode == "replies" then sheet.loadReplies() end
    update()
end

local function input(parent, label, maxBytes, y)
    local caption = text(parent, "GameFontNormalSmall")
    caption:SetPoint("TOPLEFT", 0, y)
    caption:SetText(label)
    local box = CreateFrame("EditBox", nil, parent, "InputBoxTemplate")
    box:SetSize(WIDTH - 80, 22)
    box:SetPoint("TOPLEFT", 6, y - 14)
    box:SetAutoFocus(false)
    box:SetMaxBytes(maxBytes + 1)
    box:SetScript("OnEscapePressed", box.ClearFocus)
    return box
end

local STATUSES = { "rp", "open", "hrp" }
local TONE_CHOICES = { false, "noble", "rustre", "mysterious", "jovial" }
local function nextIn(list, value)
    for i, v in ipairs(list) do if v == value then return list[i % #list + 1] end end
    return list[1]
end

local function buildIdentity(f)
    local p = CreateFrame("Frame", nil, f)
    p:SetPoint("TOPLEFT", f.character, "BOTTOMLEFT", 0, -14)
    p:SetPoint("BOTTOMRIGHT", -16, 44)
    local name = input(p, L.ID_NAME, 40, 0)
    local title = input(p, L.ID_TITLE, 60, -44)
    local look = input(p, L.ID_LOOK, 120, -88)
    local tone = FRP.textButton(p, 200, 22)
    tone:SetPoint("TOPLEFT", 0, -140)
    local choice
    local function showTone()
        tone:SetText(L.TONE .. (choice and FRP.TONE_LABELS[choice][FRP.lang] or L.TONE_AUTO))
    end
    tone:SetScript("OnClick", function() choice = nextIn(TONE_CHOICES, choice) or false showTone() end)
    local save = FRP.textButton(p, 110, 22)
    save:SetPoint("TOPLEFT", 210, -140)
    save:SetText(L.SAVE)
    save:SetScript("OnClick", function()
        local identity = FRP.identity()
        identity.name, identity.title = FRP.cleanText(name:GetText(), 40), FRP.cleanText(title:GetText(), 60)
        identity.look, identity.tone = FRP.cleanText(look:GetText(), 120), choice or nil
        setMode(nil)
    end)
    f.loadIdentity = function()
        local identity = FRP.identity()
        name:SetText(identity.name or "")
        title:SetText(identity.title or "")
        look:SetText(identity.look or "")
        choice = identity.tone or false
        showTone()
    end
    p:Hide()
    return p
end

-- Replies part: for a kind of received emote, or one received emote of it, the game emotes and the gestures
-- offered in the reply bubble. The finer level wins; "Reset" goes back to the level above.
local function grid(parent, items, columns, y, width, onClick)
    local checks = {}
    for i, item in ipairs(items) do
        local check = CreateFrame("CheckButton", nil, parent, "UICheckButtonTemplate")
        check:SetSize(20, 20)
        check:SetPoint("TOPLEFT", ((i - 1) % columns) * width, y - math.floor((i - 1) / columns) * 19)
        check.label = text(check, "GameFontHighlightSmall")
        check.label:SetPoint("LEFT", check, "RIGHT", 2, 0)
        check.label:SetWidth(width - 26)
        check.label:SetWordWrap(false)
        check:SetScript("OnClick", function(self) onClick(item, self) end)
        checks[item] = check
    end
    return checks
end

local function buildReplies(f)
    local p = CreateFrame("Frame", nil, f)
    p:SetPoint("TOPLEFT", f.character, "BOTTOMLEFT", 0, -14)
    p:SetPoint("BOTTOMRIGHT", -16, 44)
    local kind, token = FRP.RESPONSE_ORDER[1], nil
    local function tokensOf(k)
        local list = { false }
        for _, row in ipairs(FRP.EMOTE_AT_ME or {}) do
            local t = row[2]
            if FRP.EMOTE_KIND[t] == k and not list[t] then list[t], list[#list + 1] = true, t end
        end
        return list
    end
    local kindPick = FRP.textButton(p, 200, 22)
    kindPick:SetPoint("TOPLEFT", 0, 0)
    local tokenPick = FRP.textButton(p, WIDTH - 250, 22)
    tokenPick:SetPoint("TOPLEFT", 206, 0)
    local current = text(p, "GameFontHighlightSmall", WIDTH - 60)
    current:SetPoint("TOPLEFT", 0, -28)
    local reset = FRP.textButton(p, 110, 22)
    reset:SetPoint("TOPLEFT", 0, -50)
    reset:SetText(L.RESET)
    local emotesCaption = text(p, "GameFontNormalSmall")
    emotesCaption:SetPoint("TOPLEFT", 0, -80)
    emotesCaption:SetText(L.REPLY_EMOTES:format(FRP.MAX_REPLY_EMOTES))
    local scroll = CreateFrame("ScrollFrame", nil, p, "UIPanelScrollFrameTemplate")
    scroll:SetPoint("TOPLEFT", 0, -96)
    scroll:SetSize(WIDTH - 80, 150)
    local child = CreateFrame("Frame", nil, scroll)
    child:SetSize(WIDTH - 80, 20)
    scroll:SetScrollChild(child)
    local gesturesCaption = text(p, "GameFontNormalSmall")
    gesturesCaption:SetPoint("TOPLEFT", 0, -254)
    gesturesCaption:SetText(L.REPLY_GESTURES)

    local emoteChecks, gestureChecks, load = {}, {}, nil
    local function buildEmoteChecks()
        if next(emoteChecks) then return end
        emoteChecks = grid(child, FRP.EMOTES, 3, 0, 150, function(emote, check)
            if not FRP.setReplyEmote(kind, token or nil, emote, check:GetChecked() == true) then
                check:SetChecked(false)
                FRP.print(L.REPLY_FULL, FRP.MAX_REPLY_EMOTES)
            end
            load()
        end)
        for emote, check in pairs(emoteChecks) do check.label:SetText(FRP.emoteLabel(emote)) end
        child:SetHeight(20 + math.ceil(#FRP.EMOTES / 3) * 19)
    end
    local function gestureIds()
        local list = {}
        for _, id in ipairs(FRP.GESTURE_ORDER) do list[#list + 1] = id end
        for _, custom in ipairs(FRP.customGestures()) do list[#list + 1] = custom.id end
        return list
    end
    local function buildGestureChecks()
        for _, check in pairs(gestureChecks) do check:Hide() end
        gestureChecks = grid(p, gestureIds(), 3, -270, 170, function(gesture, check)
            if token then FRP.setTokenGesture(token, gesture, check:GetChecked() == true)
            else FRP.setReply(gesture, kind, check:GetChecked() == true) end
            load()
        end)
    end

    load = function()
        buildEmoteChecks()
        buildGestureChecks()
        kindPick:SetText(FRP.RESPONSE_KINDS[kind].label[FRP.lang] .. "  >")
        tokenPick:SetText((token and FRP.receivedLabel(token) or L.TOKEN_ALL) .. "  >")
        local emotes, level = FRP.replyEmotes(kind, token or nil)
        local names = {}
        for _, e in ipairs(emotes) do names[#names + 1] = FRP.emoteLabel(e) end
        current:SetText(L.REPLY_CURRENT:format(table.concat(names, ", "), L["REPLY_FROM_" .. level:upper()]))
        local chosen = {}
        for _, e in ipairs(emotes) do chosen[e] = true end
        for emote, check in pairs(emoteChecks) do check:SetChecked(chosen[emote] == true) end
        for gesture, check in pairs(gestureChecks) do
            check.label:SetText(FRP.gestureLabel(gesture))
            -- Inherited gestures (the library's choice, the kind's when a single emote is shown) are fixed here.
            local inherited = FRP.RESPONSE_KINDS[kind].gesture == gesture or (token and FRP.isReply(gesture, kind))
            check:SetChecked(inherited or (token and FRP.isTokenGesture(token, gesture)) or (not token and FRP.isReply(gesture, kind)) or false)
            check:SetEnabled(not inherited)
        end
    end
    kindPick:SetScript("OnClick", function() kind, token = nextIn(FRP.RESPONSE_ORDER, kind), nil load() end)
    tokenPick:SetScript("OnClick", function() token = nextIn(tokensOf(kind), token or false) or nil load() end)
    reset:SetScript("OnClick", function() FRP.resetReplies(kind, token) load() end)
    f.loadReplies = load
    f.replyControls = { kindPick = kindPick, tokenPick = tokenPick, reset = reset,
        emoteChecks = function() return emoteChecks end, gestureChecks = function() return gestureChecks end }
    p:Hide()
    return p
end

-- Gestures part: lines of a library gesture or of the player's own gestures, and the kinds of received emote
-- each one is also offered for in the reply bubble.
local function buildGestures(f)
    local p = CreateFrame("Frame", nil, f)
    p:SetPoint("TOPLEFT", f.character, "BOTTOMLEFT", 0, -14)
    p:SetPoint("BOTTOMRIGHT", -16, 44)
    local gesture = FRP.GESTURE_ORDER[1]
    local function all()
        local list = {}
        for _, id in ipairs(FRP.GESTURE_ORDER) do list[#list + 1] = id end
        for _, custom in ipairs(FRP.customGestures()) do list[#list + 1] = custom.id end
        return list
    end
    local pick = FRP.textButton(p, 200, 22)
    pick:SetPoint("TOPLEFT", 0, 0)
    local add = FRP.textButton(p, 90, 22)
    add:SetPoint("TOPLEFT", 206, 0)
    add:SetText(L.NEW_GESTURE)
    local remove = FRP.textButton(p, 90, 22)
    remove:SetPoint("TOPLEFT", 300, 0)
    remove:SetText(L.DELETE)
    local label = CreateFrame("EditBox", nil, p, "InputBoxTemplate")
    label:SetSize(200, 22)
    label:SetPoint("TOPLEFT", 6, -28)
    label:SetAutoFocus(false)
    label:SetMaxBytes(41)
    label:SetScript("OnEscapePressed", label.ClearFocus)
    local hint = text(p, "GameFontDisableSmall", WIDTH - 60)
    hint:SetPoint("TOPLEFT", 0, -54)
    local scroll = CreateFrame("ScrollFrame", nil, p, "UIPanelScrollFrameTemplate")
    scroll:SetPoint("TOPLEFT", 0, -104)
    scroll:SetSize(WIDTH - 80, 80)
    local box = CreateFrame("EditBox", nil, scroll)
    box:SetMultiLine(true)
    box:SetAutoFocus(false)
    box:SetFontObject(ChatFontNormal or GameFontHighlight)
    box:SetWidth(WIDTH - 90)
    box:SetScript("OnEscapePressed", box.ClearFocus)
    scroll:SetScrollChild(box)
    local caption = text(p, "GameFontNormalSmall")
    caption:SetPoint("TOPLEFT", 0, -192)
    caption:SetText(L.REPLY_TO)
    local checks = {}
    for i, kind in ipairs(FRP.RESPONSE_ORDER) do
        local check = CreateFrame("CheckButton", nil, p, "UICheckButtonTemplate")
        check:SetSize(20, 20)
        check:SetPoint("TOPLEFT", ((i - 1) % 3) * 140, -208 - math.floor((i - 1) / 3) * 19)
        local name = text(check, "GameFontHighlightSmall")
        name:SetPoint("LEFT", check, "RIGHT", 2, 0)
        name:SetText(FRP.RESPONSE_KINDS[kind].label[FRP.lang])
        check:SetScript("OnClick", function(self) FRP.setReply(gesture, kind, self:GetChecked() == true) end)
        checks[kind] = check
    end

    local function load()
        local builtin = FRP.GESTURES[gesture]
        pick:SetText(FRP.gestureLabel(gesture) .. "  >")
        remove:SetShown(not builtin)
        label:SetShown(not builtin)
        label:SetText(builtin and "" or FRP.gestureLabel(gesture))
        if builtin then
            local defaults = builtin.lines[FRP.tone()][FRP.lang]
            hint:SetText(L.GESTURE_HINT:format(FRP.TONE_LABELS[FRP.tone()][FRP.lang], table.concat(defaults, "\n")))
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
    pick:SetScript("OnClick", function() gesture = nextIn(all(), gesture) load() end)
    add:SetScript("OnClick", function()
        local id = FRP.addCustomGesture(L.NEW_GESTURE_NAME:format(#FRP.customGestures() + 1))
        if id then gesture = id load() end
    end)
    remove:SetScript("OnClick", function()
        FRP.removeCustomGesture(gesture)
        gesture = FRP.GESTURE_ORDER[1]
        load()
    end)
    local save = FRP.textButton(p, 110, 22)
    save:SetPoint("BOTTOMLEFT", 0, 0)
    save:SetText(L.SAVE)
    save:SetScript("OnClick", function()
        local lines = {}
        for line in (box:GetText() .. "\n"):gmatch("([^\n]*)\n") do
            line = FRP.cleanText(line, 200)
            if line ~= "" then lines[#lines + 1] = line end
        end
        ForeverRPCharDB.lines = ForeverRPCharDB.lines or {}
        ForeverRPCharDB.lines[gesture] = #lines > 0 and lines or nil
        if not FRP.GESTURES[gesture] then
            for _, custom in ipairs(FRP.customGestures()) do
                if custom.id == gesture then custom.label = FRP.cleanText(label:GetText(), 40) ~= "" and FRP.cleanText(label:GetText(), 40) or custom.label end
            end
        end
        box:ClearFocus()
        label:ClearFocus()
        load()
    end)
    f.loadGestures = load
    f.gestureControls = { pick = pick, add = add, remove = remove, label = label, box = box, save = save, checks = checks }
    p:Hide()
    return p
end

local function build()
    local f = CreateFrame("Frame", "ForeverRPSheet", UIParent, "BasicFrameTemplateWithInset")
    f:SetSize(WIDTH, 300)
    f:SetPoint("CENTER")
    f:SetMovable(true)
    f:EnableMouse(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", f.StartMoving)
    f:SetScript("OnDragStop", f.StopMovingOrSizing)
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

    local previous
    for _, mode in ipairs({ "why", "replies", "gestures", "identity" }) do
        local b = FRP.textButton(f, 88, 24)
        if previous then b:SetPoint("RIGHT", previous, "LEFT", -6, 0) else b:SetPoint("BOTTOMRIGHT", -12, 12) end
        b:SetText(L[MODES[mode]])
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
