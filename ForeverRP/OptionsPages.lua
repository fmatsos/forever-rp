local _, FRP = ...
local L = FRP.L

-- The pages of the options that the game's own list of settings cannot hold: texts, lists that change. Each is built the
-- first time it is shown. What is typed is saved when one leaves the box or the page: no button for it.

local WIDTH = 560
local text = FRP.text

-- build(p, page) fills the frame p; it returns load(), called each time the page is shown, and save(), if it has any, when
-- it is left.
local function page(title, build)
    local f = CreateFrame("Frame")
    f:Hide()
    f.title = title
    f:SetScript("OnShow", function()
        if not f.load then
            local heading = text(f, "GameFontHighlightHuge")
            heading:SetPoint("TOPLEFT", 7, -22)
            heading:SetText(f.title)
            local p = CreateFrame("Frame", nil, f)
            p:SetPoint("TOPLEFT", 12, -62)
            p:SetPoint("BOTTOMRIGHT", -30, 10)
            f.load, f.save = build(p, f)
        end
        f.load()
    end)
    f:SetScript("OnHide", function() if f.save then f.save() end end)
    FRP.on("PLAYER_LOGOUT", function() if f.save and f:IsShown() then f.save() end end) -- reloading with the page open
    return f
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
    scroll:SetSize(WIDTH - 20, height)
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

local function nextIn(list, value)
    for i, v in ipairs(list) do if v == value then return list[i % #list + 1] end end
    return list[1]
end

-- A button that goes through a list, and says so.
local function picker(parent, width, x)
    local b = button(parent, width, x, 0)
    b:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_TOP")
        GameTooltip:AddLine(L.OPT_NEXT, 1, 1, 1, true)
        GameTooltip:Show()
    end)
    b:SetScript("OnLeave", function() GameTooltip:Hide() end)
    return b
end

-- NPCs are greeted with lines of their own, under the same name.
local function listed(gesture) return FRP.gestureLabel(gesture) .. (gesture == "npc" and " (" .. L.NPC .. ")" or "") end

---------------------------------------------------------------- Pages

local identity = page(L.IDENTITY, function(p, f)
    local fields = { { "name", L.ID_NAME, 40 }, { "title", L.ID_TITLE, 60 }, { "look", L.ID_LOOK, 120 } }
    local boxes = {}
    f.controls = boxes
    local function save()
        for _, field in ipairs(fields) do FRP.identity()[field[1]] = FRP.cleanText(boxes[field[1]]:GetText(), field[3]) end
        FRP.onLegend()
        FRP.updateGestures()
    end
    caption(p, -#fields * 48 - 4, L.SAVED_ALONE)
    for i, field in ipairs(fields) do
        caption(p, -(i - 1) * 48, field[2])
        local box = input(p, WIDTH - 20, -(i - 1) * 48 - 14, field[3])
        box:SetScript("OnEnterPressed", box.ClearFocus)
        box:SetScript("OnEditFocusLost", save)
        boxes[field[1]] = box
    end
    return function()
        for key, box in pairs(boxes) do box:SetText(FRP.identity()[key] or "") end
    end, save
end)

-- Lines of a library gesture or of the player's own gestures, and the kinds of received emote each one is also offered
-- in reply to.
local lines = page(L.OPT_LINES, function(p, f)
    local gesture = FRP.GESTURE_ORDER[1]
    local pick = picker(p, 200, 0)
    local add = button(p, 90, 206, 0, L.NEW_GESTURE)
    local remove = button(p, 90, 300, 0, L.DELETE)
    local label = input(p, 200, -28, 40)
    local hint = text(p, "GameFontDisableSmall", WIDTH - 10)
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

    local load, save
    local below = -216 - math.ceil(#FRP.RESPONSE_ORDER / 3) * 19
    local inOrder = grid(p, { "scene" }, below, WIDTH, function(_, checked)
        save() -- the box may still have the cursor
        FRP.customGesture(gesture).scene = checked or nil
        FRP.updateGestures()
        load()
    end).scene
    inOrder.label:SetText(L.OPT_IN_ORDER)
    local onBar = grid(p, { "bar" }, below - 19, WIDTH, function(_, checked)
        FRP.customGesture(gesture).bar = checked or nil
        FRP.updateGestures()
    end).bar
    onBar.label:SetText(L.OPT_ON_BAR)
    local saved = text(p, "GameFontNormalSmall")
    saved:SetPoint("TOPRIGHT", 0, -6)
    saved:SetText(L.SAVED_ALONE)

    function load()
        local custom = FRP.customGesture(gesture) -- nil: the library's
        local scene = custom ~= nil and custom.scene == true
        pick:SetText(listed(gesture) .. "  >")
        for _, control in ipairs({ remove, label, onBar, inOrder }) do control:SetShown(custom ~= nil) end
        inOrder:SetChecked(scene)
        label:SetText(custom and custom.label or "")
        if custom then
            onBar:SetChecked(custom.bar)
            hint:SetText(scene and L.SCENE_HINT or L.CUSTOM_HINT)
        else
            hint:SetText(L.GESTURE_HINT:format(FRP.tr(FRP.TONE_LABELS[FRP.tone()]), table.concat(FRP.exampleLines(gesture, 1), "\n")))
        end
        box:SetText(table.concat(FRP.ownLines(gesture) or {}, "\n"))
        for kind, check in pairs(checks) do
            -- The library's own reply is always offered: shown ticked and fixed.
            local fixed = FRP.RESPONSE_KINDS[kind].gesture == gesture
            check:SetChecked(fixed or FRP.isReply(gesture, kind))
            check:SetEnabled(not fixed and not scene) -- a scene is no reply
        end
    end
    function save() -- what is typed for the gesture shown
        local own = {}
        for line in (box:GetText() .. "\n"):gmatch("([^\n]*)\n") do
            line = FRP.cleanText(line, 200)
            if line ~= "" then own[#own + 1] = line end
        end
        FRP.charTable("lines")[gesture] = #own > 0 and own or nil
        local custom = FRP.customGesture(gesture)
        if custom then custom.label = FRP.filled(FRP.cleanText(label:GetText(), 40)) or custom.label end
        FRP.updateGestures()
    end
    box:SetScript("OnEditFocusLost", save)
    label:SetScript("OnEditFocusLost", save)
    local function leave() -- before showing another gesture: a box hidden with the focus would be saved under the new one
        box:ClearFocus()
        label:ClearFocus()
        save()
    end
    pick:SetScript("OnClick", function() leave() gesture = nextIn(FRP.allGestures(), gesture) load() end)
    add:SetScript("OnClick", function()
        leave()
        local n, taken = 1, {}
        for _, custom in ipairs(FRP.customGestures()) do taken[custom.label] = true end
        while taken[L.NEW_GESTURE_NAME:format(n)] do n = n + 1 end
        local id = FRP.addCustomGesture(L.NEW_GESTURE_NAME:format(n))
        if id then gesture = id load() end
    end)
    remove:SetScript("OnClick", function()
        leave()
        FRP.removeCustomGesture(gesture)
        gesture = FRP.GESTURE_ORDER[1]
        load()
        FRP.updateGestures()
    end)
    f.controls = { pick = pick, add = add, remove = remove, label = label, box = box, checks = checks, onBar = onBar, inOrder = inOrder }
    return load, save
end)

-- Replies: for a kind of received emote, or one received emote of it, the game emotes and the gestures offered. The finer
-- level wins; "Reset" goes back to the level above.
local replies = page(L.REPLIES, function(p, f)
    local kind, token = FRP.RESPONSE_ORDER[1], nil -- no token: the whole kind
    local function tokens() -- the received emotes of the kind, after the whole of it
        local list, texts = { false }, {}
        for _, row in ipairs(FRP.EMOTE_AT_ME) do
            local t = row[2]
            -- Two emotes may have the same text: only the first is ever recognised.
            if FRP.EMOTE_KIND[t] == kind and not list[t] and not texts[row[1]] then list[t], list[#list + 1] = true, t end
            texts[row[1]] = true
        end
        return list
    end
    local kindPick = picker(p, 200, 0)
    local tokenPick = picker(p, WIDTH - 250, 206)
    local current = text(p, "GameFontHighlightSmall", WIDTH - 60)
    current:SetPoint("TOPLEFT", 0, -28)
    local reset = button(p, 110, 0, -50, L.RESET)
    caption(p, -80, L.REPLY_EMOTES:format(FRP.MAX_REPLY_EMOTES))
    local scroll = scrollFrame(p, -96, 150)
    local child = CreateFrame("Frame", nil, scroll)
    child:SetSize(WIDTH - 80, 20 + math.ceil(#FRP.EMOTES / 3) * 19)
    scroll:SetScrollChild(child)
    caption(p, -254, L.REPLY_GESTURES)

    local load
    local emoteChecks = grid(child, FRP.EMOTES, 0, 150, function(emote, checked)
        if not FRP.setReplyEmote(kind, token, emote, checked) then FRP.print(L.REPLY_FULL, FRP.MAX_REPLY_EMOTES) end
        load()
    end)
    cutLabels(emoteChecks, 150)
    for emote, check in pairs(emoteChecks) do check.label:SetText(FRP.emoteLabel(emote)) end
    local gestureChecks, built = {}, nil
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

    function load()
        buildGestureChecks()
        kindPick:SetText(FRP.tr(FRP.RESPONSE_KINDS[kind].label) .. "  >")
        tokenPick:SetText((token and FRP.receivedLabel(token) or L.TOKEN_ALL) .. "  >")
        local emotes, level = FRP.replyEmotes(kind, token)
        local names, chosen = {}, {}
        for i, emote in ipairs(emotes) do names[i], chosen[emote] = FRP.emoteLabel(emote), true end
        current:SetText(L.REPLY_CURRENT:format(table.concat(names, FRP.grammar().list or ", "), L["REPLY_FROM_" .. level:upper()]))
        for emote, check in pairs(emoteChecks) do check:SetChecked(chosen[emote] == true) end
        for gesture, check in pairs(gestureChecks) do
            check.label:SetText(listed(gesture))
            local library, ofKind = FRP.RESPONSE_KINDS[kind].gesture == gesture, FRP.isReply(gesture, kind)
            check:SetChecked(library or ofKind or FRP.isTokenGesture(token, gesture))
            -- Inherited gestures (the library's choice, the kind's when a single emote is shown) are fixed here.
            local custom = FRP.customGesture(gesture)
            check:SetEnabled(not (library or token and ofKind or custom and custom.scene)) -- nor is a scene a reply
        end
    end
    kindPick:SetScript("OnClick", function() kind, token = nextIn(FRP.RESPONSE_ORDER, kind), nil load() end)
    tokenPick:SetScript("OnClick", function() token = nextIn(tokens(), token or false) or nil load() end)
    reset:SetScript("OnClick", function() FRP.resetReplies(kind, token) load() end)
    f.controls = { kindPick = kindPick, tokenPick = tokenPick, reset = reset,
        emoteChecks = function() return emoteChecks end, gestureChecks = function() return gestureChecks end }
    return load
end)

-- Movements: for a gesture, what is written in the chat, and the game emotes that move the character. As long as none is
-- ticked, the addon picks the one that suits the line.
local moves = page(L.OPT_MOVES, function(p, f)
    local gesture = FRP.GESTURE_ORDER[1]
    local pick = picker(p, 200, 0)
    local tell = picker(p, WIDTH - 206, 206)
    local current = text(p, "GameFontHighlightSmall", WIDTH - 20)
    current:SetPoint("TOPLEFT", 0, -30)
    local reset = button(p, 110, 0, -62, L.RESET)
    caption(p, -94, L.MOVES_PICK)
    local offered = {}
    for _, token in ipairs(FRP.MOVES) do if FRP.canEmote(token) then offered[#offered + 1] = token end end
    table.sort(offered, function(a, b) return FRP.emoteLabel(a) < FRP.emoteLabel(b) end)
    local scroll = scrollFrame(p, -110, 330)
    local child = CreateFrame("Frame", nil, scroll)
    child:SetSize(WIDTH - 20, 20 + math.ceil(#offered / 3) * 19)
    scroll:SetScrollChild(child)
    local load
    local checks = grid(child, offered, 0, 175, function(token, checked)
        FRP.setMove(gesture, token, checked)
        FRP.updateGestures()
        load()
    end)
    cutLabels(checks, 175)
    for token, check in pairs(checks) do check.label:SetText(FRP.emoteLabel(token)) end

    function load()
        local own, telling = FRP.ownMoves(gesture), ForeverRPCharDB.telling and ForeverRPCharDB.telling[gesture]
        pick:SetText(listed(gesture) .. "  >")
        tell:SetText((telling and L["TELL_" .. telling:upper()] or L.TELL_DEFAULT:format(L["TELL_" .. FRP.telling(gesture):upper()])) .. "  >")
        local names, ticked, usual = {}, {}, FRP.usualMove(gesture)
        for i, token in ipairs(own or {}) do names[i], ticked[token] = FRP.emoteLabel(token), true end
        if FRP.telling(gesture) == "text" then
            current:SetText(L.MOVES_NONE)
        elseif own then
            current:SetText(L.MOVES_CHOSEN:format(table.concat(names, FRP.grammar().list or ", ")))
        else
            current:SetText(usual and L.MOVES_AUTO:format(FRP.emoteLabel(usual)) or L.MOVES_AUTO_OWN)
        end
        for token, check in pairs(checks) do check:SetChecked(ticked[token] == true) end
    end
    local function change(value)
        FRP.charTable("telling")[gesture] = value or nil
        FRP.updateGestures()
        load()
    end
    pick:SetScript("OnClick", function() gesture = nextIn(FRP.allGestures(), gesture) load() end)
    tell:SetScript("OnClick", function() change(nextIn({ false, unpack(FRP.TELLINGS) }, FRP.charTable("telling")[gesture] or false)) end)
    reset:SetScript("OnClick", function()
        FRP.forgetMoves(gesture)
        change(nil)
    end)
    f.controls = { pick = pick, tell = tell, reset = reset, current = current, checks = checks }
    return function()
        if not FRP.GESTURES[gesture] and not FRP.customGesture(gesture) then gesture = FRP.GESTURE_ORDER[1] end -- deleted since
        load()
    end
end)

-- Legend: which facts may be told.
local facts = page(L.LEGEND, function(p, f)
    f.list = FRP.factList(p, WIDTH, true)
    f.list:SetPoint("TOPLEFT", 0, 0)
    f.list:SetPoint("BOTTOMRIGHT", 0, 0)
    return function()
        FRP.refresh() -- does nothing in combat
        f.list.fill()
    end
end)
FRP.showsLegend(function() if facts:IsShown() and facts.list then facts.list.fill() end end)

-- Five stars, each of two halves to click: onPick(0.5 to 5). set(value) fills them, nil for none.
local function stars(parent, y, onPick)
    local SIZE, STAR = 26, "Interface\\TargetingFrame\\UI-RaidTargetingIcon_1"
    local row = { halves = {}, full = {} }
    for n = 1, 5 do
        local empty = parent:CreateTexture(nil, "BACKGROUND")
        empty:SetSize(SIZE, SIZE)
        empty:SetPoint("TOPLEFT", (n - 1) * (SIZE + 4), y)
        empty:SetTexture(STAR)
        empty:SetDesaturated(true)
        empty:SetAlpha(0.35)
        local full = parent:CreateTexture(nil, "ARTWORK")
        full:SetPoint("TOPLEFT", empty, "TOPLEFT")
        full:SetTexture(STAR)
        row.full[n] = full
        for half = 1, 2 do
            local b = CreateFrame("Button", nil, parent)
            b:SetSize(SIZE / 2, SIZE)
            b:SetPoint("TOPLEFT", empty, "TOPLEFT", (half - 1) * SIZE / 2, 0)
            b:SetScript("OnClick", function() onPick(n - 1 + half / 2) end)
            row.halves[(n - 1) * 2 + half] = b
        end
    end
    function row.set(value)
        for n, full in ipairs(row.full) do
            local part = math.min(math.max((value or 0) - n + 1, 0), 1)
            full:SetShown(part > 0)
            full:SetSize(math.max(part, 0.5) * SIZE, SIZE)
            full:SetTexCoord(0, math.max(part, 0.5), 0, 1)
        end
    end
    return row
end

-- The players met: looked for, or all forgotten, which takes a second click on the same button. A click on one opens their card, to rate
-- them, to write about them, or to forget them alone.
local people = page(L.PEOPLE, function(p, f)
    local SHOWN = 30 -- the search is for the others
    local hint = text(p, "GameFontHighlightSmall", WIDTH - 20)
    hint:SetPoint("TOPLEFT", 0, 0)
    hint:SetText(L.PEOPLE_HINT)
    local search = CreateFrame("EditBox", nil, p, "SearchBoxTemplate")
    search:SetSize(300, 20)
    search:SetPoint("TOPLEFT", 6, -48)
    search:SetAutoFocus(false)
    local forget = button(p, 200, WIDTH - 220, -47)
    local count = text(p, "GameFontNormalSmall")
    count:SetPoint("TOPLEFT", 0, -108)
    local scroll = scrollFrame(p, -126, 310)
    local child = CreateFrame("Frame", nil, scroll)
    local none = text(child, "GameFontHighlightSmall", WIDTH - 50)
    none:SetPoint("TOPLEFT", 0, 0)
    scroll:SetScrollChild(child)

    local NOTE_BYTES = 500
    local load, person, guid -- whose card is open
    local card = CreateFrame("Frame", nil, p)
    card:SetPoint("TOPLEFT", 0, -108)
    card:SetSize(WIDTH, 330)
    local back = button(card, 90, 0, 0, L.BACK)
    local forgetOne, sure = button(card, 200, WIDTH - 220, 0), false
    local about = text(card, "GameFontHighlightSmall", WIDTH - 20)
    about:SetPoint("TOPLEFT", 0, -30)
    local rated = text(card, "GameFontNormalSmall")
    rated:SetPoint("TOPLEFT", 160, -146)
    local rating
    local function showRating()
        rating.set(person.rating)
        rated:SetText(person.rating and FRP.ratingText(person.rating) or L.PEOPLE_UNRATED)
    end
    rating = stars(card, -138, function(value) -- the same again: no rating any more
        person.rating = value ~= person.rating and value or nil
        showRating()
    end)
    caption(card, -174, L.PEOPLE_NOTE)
    local noteScroll = scrollFrame(card, -190, 80)
    local note = CreateFrame("EditBox", nil, noteScroll)
    note:SetMultiLine(true)
    note:SetAutoFocus(false)
    note:SetFontObject(ChatFontNormal or GameFontHighlight)
    note:SetWidth(WIDTH - 40)
    note:SetMaxBytes(NOTE_BYTES + 1)
    note:SetScript("OnEscapePressed", note.ClearFocus)
    note:SetScript("OnCursorChanged", ScrollingEdit_OnCursorChanged) -- the line being typed stays in sight
    note:SetScript("OnUpdate", function(self, elapsed) ScrollingEdit_OnUpdate(self, elapsed, noteScroll) end)
    noteScroll:SetScrollChild(note)
    noteScroll:EnableMouse(true) -- the box is only as high as its text
    noteScroll:SetScript("OnMouseDown", function() note:SetFocus() end)
    local kept = text(card, "GameFontDisableSmall", WIDTH - 20)
    kept:SetPoint("TOPLEFT", 0, -282)
    kept:SetText(L.PEOPLE_NOTE_KEPT)
    local function save()
        if person then person.note = FRP.filled(FRP.cleanText(note:GetText(), NOTE_BYTES)) end
    end
    note:SetScript("OnEditFocusLost", save)
    back:SetScript("OnClick", function() load() end)
    forgetOne:SetScript("OnClick", function()
        if not sure then
            sure = true
            return forgetOne:SetText(L.JOURNAL_SURE)
        end
        FRP.forgetPerson(guid)
        load()
    end)
    local function open(one)
        person, guid, sure = one.e, one.guid, false
        forgetOne:SetText(L.PEOPLE_FORGET_ONE)
        about:SetText((FRP.aboutPerson(person)))
        note:SetText(person.note or "")
        note:SetCursorPosition(0) -- else one would see its end
        noteScroll:SetVerticalScroll(0)
        showRating()
        scroll:Hide()
        count:Hide()
        forget:Hide() -- everybody: not next to the one of this card
        card:Show()
    end

    local rows = {}
    local function row(i)
        local b = CreateFrame("Button", nil, child)
        b:SetWidth(WIDTH - 50)
        b.label = text(b, "GameFontHighlightSmall", WIDTH - 54)
        b.label:SetPoint("TOPLEFT", 2, -3)
        b.label:SetSpacing(4)
        local light = b:CreateTexture(nil, "HIGHLIGHT")
        light:SetAllPoints()
        light:SetColorTexture(1, 1, 1, 0.08)
        b:SetScript("OnClick", function(self) open(self.one) end)
        rows[i] = b
        return b
    end
    local asked = false
    local keep = {}
    for i, one in ipairs({ { "keepMet", L.PEOPLE_KEEP_MET }, { "keepGrouped", L.PEOPLE_KEEP_GROUPED } }) do
        local key, label = one[1], one[2]
        local b = picker(p, 270, 0)
        b:ClearAllPoints()
        b:SetPoint("TOPLEFT", (i - 1) * 276, -76)
        function b.show()
            local days = FRP.setting(key)
            b:SetText(label:format(days > 0 and L.KEEP_DAYS:format(days) or L.KEEP_ALWAYS) .. "  >")
        end
        b:SetScript("OnClick", function()
            ForeverRPDB.settings = ForeverRPDB.settings or {}
            ForeverRPDB.settings[key] = nextIn(FRP.KEEP_CHOICES, FRP.setting(key))
            b.show()
        end)
        keep[key] = b
    end

    function load()
        note:ClearFocus()
        save()
        person = nil
        card:Hide()
        scroll:Show()
        count:Show()
        forget:Show()
        for _, b in pairs(keep) do b.show() end
        local found, all = FRP.findPeople(search:GetText())
        local shown, top = math.min(#found, SHOWN), 0
        asked = false
        forget:SetText(L.PEOPLE_FORGET)
        forget:SetEnabled(all > 0)
        count:SetText(L.PEOPLE_COUNT:format(shown, all) .. (shown > 0 and " - " .. L.PEOPLE_CLICK or ""))
        none:SetText(all == 0 and L.PEOPLE_NONE or L.PEOPLE_NOT_FOUND)
        none:SetShown(shown == 0)
        for i = 1, math.max(shown, #rows) do
            local b, one = rows[i] or row(i), i <= shown and found[i] or nil
            b:SetShown(one ~= nil)
            if one then
                b.one = one
                b.label:SetText((select(2, FRP.aboutPerson(one.e))))
                b:SetHeight(b.label:GetStringHeight() + 6)
                b:SetPoint("TOPLEFT", 0, -top)
                top = top + b.label:GetStringHeight() + 14
            end
        end
        child:SetSize(WIDTH - 40, math.max(top, 20))
        scroll:SetVerticalScroll(0)
    end
    search:HookScript("OnTextChanged", load)
    forget:SetScript("OnClick", function()
        if not asked then
            asked = true
            return forget:SetText(L.JOURNAL_SURE)
        end
        FRP.forgetPeople()
        load()
    end)
    f.controls = { search = search, forget = forget, count = count, none = none, rows = rows, keep = keep, card = card, back = back, forgetOne = forgetOne, about = about, rating = rating, rated = rated, note = note }
    return load, save
end)

FRP.optionPages = { people = people, identity = identity, lines = lines, moves = moves, replies = replies, legend = facts }
