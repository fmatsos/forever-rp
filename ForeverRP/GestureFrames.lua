local _, FRP = ...
local L = FRP.L

-- The windows of the gestures (docs/conception.md 3.4, 8): reply in one click to an emote aimed at you, gestures for the
-- target or a talking NPC. Plain buttons only: the probe showed that one click sends an emote or an /e line without a
-- secure button (out of combat, out of instances).

---------------------------------------------------------------- Windows and buttons

-- A window one can drag and close.
function FRP.window(name, width, height, onDragStop)
    local f = CreateFrame("Frame", name, UIParent, "BasicFrameTemplateWithInset")
    f:SetSize(width, height)
    f:SetMovable(true)
    f:EnableMouse(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", f.StartMoving)
    f:SetScript("OnDragStop", onDragStop or f.StopMovingOrSizing)
    return f
end

-- A red button whose text stays inside: too long, it is cut with "..." (the template lets it run over the edges).
function FRP.textButton(parent, width, height)
    local b = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
    b:SetSize(width, height or 22)
    b:SetText(" ") -- the font string must exist to be bounded
    local label = b:GetFontString()
    label:SetWidth(width - 14)
    label:SetWordWrap(false)
    return b
end

-- A text on the left, on several lines when it has a width.
function FRP.text(parent, font, width, colour)
    local fs = parent:CreateFontString(nil, "OVERLAY", font)
    if colour then fs:SetTextColor(colour[1], colour[2], colour[3]) end
    fs:SetJustifyH("LEFT")
    if width then
        fs:SetWidth(width)
        fs:SetWordWrap(true)
    end
    return fs
end

local BUTTON_WIDTH, COLUMN = 160, 164 -- three columns
local WINDOW_WIDTH = 16 + 3 * COLUMN

local function button(parent)
    local b = FRP.textButton(parent, BUTTON_WIDTH)
    b:SetScript("OnEnter", function(self)
        if not self.preview then return end
        GameTooltip:SetOwner(self, "ANCHOR_TOP")
        GameTooltip:AddLine(self.preview, 1, 1, 1, true)
        GameTooltip:Show()
    end)
    b:SetScript("OnLeave", function() GameTooltip:Hide() end)
    return b
end

-- A window that opens hidden, where the player left it, else at the point given.
local windows = {}
function FRP.placedWindow(name, width, height, ...)
    local f = FRP.window(name, width, height, function(self)
        self:StopMovingOrSizing()
        local point, _, relative, x, y = self:GetPoint()
        ForeverRPDB.positions[name] = { point, relative, x, y }
    end)
    f:Hide()
    f.place = { ... }
    windows[#windows + 1] = f
    local saved = ForeverRPDB.positions[name]
    if saved then f:SetPoint(saved[1], UIParent, saved[2], saved[3], saved[4]) else f:SetPoint(...) end
    return f
end

local function buttonWindow(name, ...)
    local f = FRP.placedWindow(name, WINDOW_WIDTH, 64, ...)
    f.title = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    f.title:SetPoint("TOP", 0, -5)
    f.title:SetWidth(WINDOW_WIDTH - 60) -- clear of the close button
    f.title:SetWordWrap(false)
    f.buttons = {}
    return f
end

-- Every window back where it first opens.
function FRP.resetWindows()
    ForeverRPDB.positions = {}
    for _, f in ipairs(windows) do
        f:ClearAllPoints()
        f:SetPoint(unpack(f.place))
    end
end

-- Fills a window's buttons, in rows of three. An entry: { label, preview = the line it will say, click, icon }.
local function fill(f, entries)
    for i, entry in ipairs(entries) do
        local b = f.buttons[i] or button(f)
        f.buttons[i] = b
        b:ClearAllPoints()
        b:SetPoint("TOPLEFT", 10 + ((i - 1) % 3) * COLUMN, -28 - math.floor((i - 1) / 3) * 26)
        b:SetText(entry.label)
        b.preview = entry.preview
        b:SetScript("OnClick", function()
            entry.click()
            b.preview = entry.preview
            if f.closeOnClick then f:Hide() end
        end)
        b:Show()
    end
    for i = #entries + 1, #f.buttons do f.buttons[i]:Hide() end
    f:SetHeight(38 + math.ceil(#entries / 3) * 26)
end

local function gestureEntry(gesture, target)
    local entry, line, raw = { label = FRP.gestureLabel(gesture), icon = FRP.gestureIcon(gesture) }, nil, nil
    local function choose()
        line, raw = FRP.chooseLine(gesture, target)
        entry.preview = line and FRP.sentence(line)
    end
    entry.click = function()
        if not line then return end
        FRP.sendGesture(target, line, raw)
        choose() -- the button stays: another line for the next click
    end
    choose()
    return entry
end

---------------------------------------------------------------- Reply bubble (usage 2)

local bubble, bubbleID = nil, 0

local function showBubble(target, text, kind, token)
    if not bubble then
        bubble = buttonWindow("ForeverRPBubble", "BOTTOMLEFT", UIParent, "BOTTOMLEFT", 40, 260)
        bubble.closeOnClick = true
    end
    local entries = {}
    for _, emote in ipairs((FRP.replyEmotes(kind, token))) do
        if FRP.canEmote(emote) then
            entries[#entries + 1] = { label = FRP.emoteLabel(emote), click = function() FRP.sendEmote(emote, target) end }
        end
    end
    for _, gesture in ipairs(FRP.replyGestures(kind, token)) do
        local entry = gestureEntry(gesture, target)
        entry.label = entry.label .. " …" -- a line said with /e, not the game emote of the same name
        entries[#entries + 1] = entry
    end
    entries[#entries + 1] = { label = L.IGNORE, click = function() end }
    bubble.title:SetText(text)
    fill(bubble, entries)
    bubble:Show()
    bubbleID = bubbleID + 1
    local id = bubbleID
    C_Timer.After(FRP.setting("bubbleTime"), function() if bubbleID == id then bubble:Hide() end end)
end

-- Who made the emote: name and sex from the GUID (the chat event gives "Name Surname" and the GUID).
local function sender(full, guid)
    local _, class, _, race, sex = GetPlayerInfoByGUID(guid)
    return { name = (full:match("^(%S+)")) or full, full = full, sex = sex, guid = guid, class = class, race = race }
end

-- Someone addressed you: recorded, and the bubble offers replies when the moment allows.
local function addressed(full, guid, title, token)
    FRP.meet(guid, full)
    FRP.gestureReceived(guid, full, token)
    if not FRP.inCharacter() or not FRP.setting("bubble") or InCombatLockdown() then return end
    showBubble(sender(full, guid), title, FRP.EMOTE_KIND[token] or "other", token)
end

-- fn(text, "Name Surname", guid) for someone else's emotes, when they can be read.
local function onOthersEmote(event, fn)
    FRP.on(event, function(_, text, full, ...)
        local guid = select(10, ...)
        if FRP.isSecret(text) or FRP.isSecret(full) or FRP.isSecret(guid) or not guid or guid == UnitGUID("player") then return end
        fn(text, full, guid)
    end)
end
onOthersEmote("CHAT_MSG_TEXT_EMOTE", function(text, full, guid)
    for _, row in ipairs(FRP.EMOTE_AT_ME) do
        if text:match(row[1]) then return addressed(full, guid, text, row[2]) end
    end
end)
onOthersEmote("CHAT_MSG_EMOTE", function(text, full, guid)
    if FRP.namesMe(text) then addressed(full, guid, full .. " " .. text) end
end)

---------------------------------------------------------------- Gesture panel (usages 1 and 4)

local panel

-- Gestures that suit the moment: how well you know the target, the inn, the group (docs/conception.md 3.4).
local function panelGestures(unit, target)
    if unit == "npc" or not UnitIsPlayer(unit) then return { "npc", "thanks", "farewell" } end
    local e = FRP.encounter(target.guid)
    local list = { not e and "present" or e.days >= FRP.COMPANION_DAYS and "friend" or "greet" }
    if IsResting() then list[#list + 1] = "toast" end
    if UnitInParty(unit) or UnitInRaid(unit) then
        list[#list + 1] = "battle"
        list[#list + 1] = "victory"
    end
    list[#list + 1] = "thanks"
    list[#list + 1] = "farewell"
    return list
end

---------------------------------------------------------------- Row of gestures above the target's name

-- One icon per gesture, left to right, above the name bar of Blizzard's target frame, with a tooltip giving the
-- line it will say. The floating panel stays for what the row cannot show: an NPC talking to you that is not your
-- target, or replaced unit frames.
local ROW_ICON, ROW_GAP = 20, 3 -- six icons, the most there can be, end before the raid target icon, on top of the portrait
-- The bars' textures start left of the edge one sees: offsets to line up with the buffs, 25 from the frame's left.
local NAME_BAR_INSET, MANA_BAR_INSET = 10, 8
local row

-- A round texture, with the mask Blizzard's unit frames use on Forever.
local function disc(b, layer, outset)
    local texture, mask = b:CreateTexture(nil, layer), b:CreateMaskTexture()
    texture:SetPoint("TOPLEFT", -outset, outset)
    texture:SetPoint("BOTTOMRIGHT", outset, -outset)
    mask:SetAllPoints(texture)
    mask:SetAtlas("CircleMask", false, nil, nil, "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
    texture:AddMaskTexture(mask)
    return texture
end

local function showLine(b)
    GameTooltip:SetOwner(b, "ANCHOR_RIGHT")
    GameTooltip:AddLine(b.label, 1, 0.82, 0)
    if b.preview then GameTooltip:AddLine(b.preview, 1, 1, 1, true) end
    GameTooltip:Show()
end

local function rowButton(parent)
    local b = CreateFrame("Button", nil, parent)
    b:SetSize(ROW_ICON, ROW_ICON)
    b.icon = disc(b, "ARTWORK", 0)
    -- Under the mouse: a gold ring (a disc behind the icon) and the icon added to itself, brighter.
    b.ring = disc(b, "BACKGROUND", 2)
    b.ring:SetColorTexture(1, 0.82, 0)
    b.ring:Hide()
    b.glow = disc(b, "HIGHLIGHT", 0) -- this layer only shows under the mouse
    b.glow:SetBlendMode("ADD")
    b.glow:SetAlpha(0.25)
    b:SetScript("OnEnter", function(self)
        self.ring:Show()
        showLine(self)
    end)
    b:SetScript("OnLeave", function(self)
        self.ring:Hide()
        GameTooltip:Hide()
    end)
    b:SetScript("OnHide", function(self) self.ring:Hide() end) -- target lost under the mouse
    return b
end

-- Shows the entries above the target's name; false when Blizzard's target frame is not there.
local function showRow(entries)
    local nameBar = FRP.resolve("TargetFrame.TargetFrameContent.TargetFrameContentMain.ReputationColor")
    local manaBar = FRP.resolve("TargetFrame.TargetFrameContent.TargetFrameContentMain.ManaBar")
    if not nameBar or not manaBar then return false end
    if not row then
        row = CreateFrame("Frame", "ForeverRPRow", TargetFrame)
        row:SetSize(1, ROW_ICON)
        row.buttons = {}
    end
    row:SetFrameLevel(TargetFrame:GetFrameLevel() + 10)
    row:ClearAllPoints()
    if TargetFrame.buffsOnTop then -- Edit Mode option: the buffs take the place above, the row goes below
        row:SetPoint("TOPLEFT", manaBar, "BOTTOMLEFT", MANA_BAR_INSET, -6)
    else -- higher when the group leader's crown is there
        row:SetPoint("BOTTOMLEFT", nameBar, "TOPLEFT", NAME_BAR_INSET, UnitIsGroupLeader("target") and 20 or 6)
    end
    for i, entry in ipairs(entries) do
        local b = row.buttons[i] or rowButton(row)
        row.buttons[i] = b
        b:ClearAllPoints()
        b:SetPoint("LEFT", row, "LEFT", (i - 1) * (ROW_ICON + ROW_GAP), 0)
        b.icon:SetTexture(entry.icon)
        b.glow:SetTexture(entry.icon)
        b.label, b.preview = entry.label, entry.preview
        b:SetScript("OnClick", function(self)
            entry.click()
            self.preview = entry.preview
            showLine(self)
        end)
        b:Show()
    end
    for i = #entries + 1, #row.buttons do row.buttons[i]:Hide() end
    row:Show()
    return true
end

-- Gestures for a unit: above its name when it is the target, else in the floating panel.
function FRP.updatePanel(unit)
    if InCombatLockdown() then return end -- hidden when the fight starts; nothing touched during it
    if unit == "npc" and FRP.setting("row") and UnitIsUnit("npc", "target") then unit = "target" end
    local target = FRP.setting(unit == "npc" and "npcPanel" or "row") and UnitExists(unit) and FRP.inCharacter() and UnitIsFriend("player", unit)
        and not UnitIsUnit(unit, "player") and FRP.unitTarget(unit)
    if not target then
        if unit == "target" and row then row:Hide() end
        if panel and panel.unit == unit then panel:Hide() end
        return
    end
    local entries = {}
    for _, gesture in ipairs(panelGestures(unit, target)) do entries[#entries + 1] = gestureEntry(gesture, target) end
    if unit == "target" and showRow(entries) then
        if panel then panel:Hide() end
        return
    end
    panel = panel or buttonWindow("ForeverRPGestures", "TOP", UIParent, "TOP", 0, -150)
    panel.unit = unit
    panel.title:SetText(target.name)
    fill(panel, entries)
    panel:Show()
end

FRP.on("PLAYER_TARGET_CHANGED", function()
    FRP.updatePanel("target") -- before recording the encounter, so that a first meeting is offered "Introduce"
    if UnitExists("target") and UnitIsPlayer("target") then FRP.meetUnit("target") end
end)
for _, event in ipairs({ "GOSSIP_SHOW", "QUEST_DETAIL", "QUEST_GREETING" }) do
    FRP.on(event, function() FRP.updatePanel("npc") end)
end
for _, event in ipairs({ "GOSSIP_CLOSED", "QUEST_FINISHED" }) do
    FRP.on(event, function() if panel and panel.unit == "npc" then panel:Hide() end end)
end
FRP.on("PLAYER_REGEN_DISABLED", function()
    if panel then panel:Hide() end
    if row then row:Hide() end
    if bubble then bubble:Hide() end
end)
FRP.on("PLAYER_REGEN_ENABLED", function() FRP.updatePanel("target") end)
