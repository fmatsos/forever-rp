local _, FRP = ...
local L = FRP.L

-- Where the gestures of GestureFrames.lua are shown, as the player chose (setting "place"):
--   bar     a strip above the action bars
--   chat    the same strip, against the chat window
--   target  one button on the target's frame, which opens a menu
--   wheel   nothing, until the key of the wheel is pressed
-- Replies, and an NPC who talks without being the target, have no target frame to hang on: with "target" and "wheel" they
-- go to a strip ("repliesAt"). So does everything when the wheel has no key, or the game's target frame is not there.

local sources = FRP.gestureSources

local function describe(tooltip, entry)
    tooltip:AddLine(entry.label, 1, 0.82, 0)
    if entry.preview then tooltip:AddLine(entry.preview, 1, 1, 1, true) end
    if entry.move then tooltip:AddLine(L.MOVE_SHOWN:format(FRP.emoteLabel(entry.move)), 0.7, 0.7, 0.7) end
end

local function lineTooltip(owner, entry, anchor)
    GameTooltip:SetOwner(owner, anchor)
    describe(GameTooltip, entry)
    GameTooltip:Show()
end

-- Where the strip stands, "bar" or "chat": the button and the wheel need one too, for the replies.
function FRP.stripPlace()
    local place = FRP.setting("place")
    return (place == "bar" or place == "chat") and place or FRP.setting("repliesAt")
end

-- A frame's edges, in UIParent's units.
local function edges(frame)
    if not frame then return nil end
    local left, bottom, width, height = frame:GetRect()
    if not left then return nil end
    local scale = frame:GetEffectiveScale() / UIParent:GetEffectiveScale()
    return { left = left * scale, bottom = bottom * scale, right = (left + width) * scale, top = (bottom + height) * scale }
end

-- Do these edges reach into the room asked for?
local function inTheWay(e, left, bottom, right, top) return e and e.left < right and e.right > left and e.bottom < top and e.top > bottom end

---------------------------------------------------------------- Strip: above the action bars, or against the chat

local PAD, SPACE, TITLE, LONGEST = 5, 4, 16, 640
local strip

-- Under the mouse the strip is opaque, and what happens to you changes nothing there until it leaves: a click never
-- reaches another gesture, or another person, than the one aimed at. Another target is the player's doing: shown at once.
local function hovered(self)
    if self:IsMouseOver() then return end
    self:SetScript("OnUpdate", nil)
    FRP.showGestures()
end

local function stripButton(i)
    local b = CreateFrame("Button", nil, strip)
    b.icon = b:CreateTexture(nil, "ARTWORK")
    b.icon:SetPoint("LEFT")
    b.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    b.edge = b:CreateTexture(nil, "OVERLAY")
    b.edge:SetAtlas("UI-HUD-ActionBar-IconFrame")
    b.edge:SetAllPoints(b.icon)
    b.label = FRP.text(b, "GameFontHighlightSmall")
    b.label:SetPoint("LEFT", b.icon, "RIGHT", 5, 0)
    local glow = b:CreateTexture(nil, "HIGHLIGHT")
    glow:SetAllPoints()
    glow:SetColorTexture(1, 0.82, 0, 0.25)
    b:SetScript("OnEnter", function(self)
        lineTooltip(self, self.entry, "ANCHOR_TOP")
        strip:SetAlpha(1)
        strip:SetScript("OnUpdate", hovered)
    end)
    b:SetScript("OnLeave", function() GameTooltip:Hide() end)
    b:SetScript("OnClick", function(self)
        FRP.playGesture(strip.source, self.entry)
        if strip:IsShown() then lineTooltip(self, self.entry, "ANCHOR_TOP") else GameTooltip:Hide() end
    end)
    strip.buttons[i] = b
    return b
end

-- What the strip must not cover: the game's bars, the chat with its tabs and the line one types in, and the cast bar, above
-- the middle of the bars unless it was moved.
local BARS = { "MainActionBar", "MultiBarBottomLeft", "MultiBarBottomRight", "MultiBarLeft", "MultiBarRight", "MultiBar5", "MultiBar6",
    "MultiBar7", "StanceBar", "PetActionBar", "PossessActionBar", "MainMenuBarVehicleLeaveButton", "MultiCastActionBarFrame",
    "MainStatusTrackingBarContainer", "SecondaryStatusTrackingBarContainer", "MicroMenuContainer", "BagsBar" }
local CAST_BAR, CAST_BAR_HALF = 42, 110
local CHAT_TABS, CHAT_LINE, CHAT_SIDE = 30, 36, 24

local function chatEdges()
    local e = edges(ChatFrame1)
    return e and { left = e.left, right = e.right + CHAT_SIDE, top = e.top + CHAT_TABS, bottom = e.bottom - CHAT_LINE }
end

-- The top of what is piled up between two edges, from a height up, until there is the room asked for: one storey at a time,
-- whatever the order of the bars.
local function pile(top, left, right, room, clear)
    local before
    repeat
        before = top
        for _, name in ipairs(BARS) do
            local bar = _G[name]
            local e = bar and bar:IsVisible() and edges(bar)
            if inTheWay(e, left, top, right, top + room) then top = e.top end
        end
    until top == before
    if clear then return top end -- of the cast bar
    local cast, middle = PlayerCastingBarFrame, UIParent:GetWidth() / 2
    local there = cast and cast.IsInDefaultPosition and cast:IsInDefaultPosition()
    if not there or left >= middle + CAST_BAR_HALF or right <= middle - CAST_BAR_HALF then return top end
    return pile(top + CAST_BAR, left, right, room, true)
end

local function overBars()
    local gap, side = FRP.setting("barGap"), FRP.setting("barSide")
    local main = MainActionBar and MainActionBar:IsVisible() and edges(MainActionBar)
    if not main then return strip:SetPoint("BOTTOM", UIParent, "BOTTOM", 0, 130 + gap) end
    local width, height, screen, right = strip:GetWidth(), strip:GetHeight(), UIParent:GetWidth(), main.right
    -- Where the game puts it, the main bar only opens a row centred on the screen, with the menu and the bags.
    if MainActionBar.IsInDefaultPosition and MainActionBar:IsInDefaultPosition() then right = math.max(right, screen - main.left) end
    local left = side == "left" and main.left or side == "right" and right - width or (main.left + right - width) / 2
    left = math.max(0, math.min(left, screen - width))
    local function overPile() return pile(main.top, left, left + width, gap + height) + gap end
    local bottom, chat = overPile(), chatEdges()
    if inTheWay(chat, left, bottom, left + width, bottom + height) then
        if chat.right + width <= screen then left = chat.right elseif chat.left >= width then left = chat.left - width end
        bottom = overPile()
    end
    strip:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", left, bottom)
end

local function byChat()
    local chat, side = chatEdges(), FRP.setting("chatSide")
    if not chat then return overBars() end
    local left, bottom, width, height = chat.left, chat.top, strip:GetWidth(), strip:GetHeight()
    local below = chat.bottom - height
    if side == "right" then
        bottom = chat.bottom + CHAT_LINE
        left = chat.right + width <= UIParent:GetWidth() and chat.right or chat.left - width -- the other side when there is no room
    elseif bottom + height > UIParent:GetHeight() -- no room above
        or side == "bottom" and below >= 0 and pile(below, left, left + width, height) == below then -- free of the game's bars
        bottom = below
    end
    strip:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", left, bottom)
end

-- Lays the buttons out in rows, or in one column; returns the size they take.
local function layOut(entries, size, named, column)
    local x, y, widest = 0, 0, 0
    for i, entry in ipairs(entries) do
        local b = strip.buttons[i] or stripButton(i)
        b.entry = entry
        b.icon:SetSize(size, size)
        b.icon:SetTexture(entry.icon)
        b.label:SetText(named and entry.label or "")
        local width = named and size + 13 + math.ceil(b.label:GetStringWidth()) or size
        if i > 1 and (column or x + width > LONGEST) then x, y = 0, y + size + SPACE end
        b:SetSize(width, size)
        b:ClearAllPoints()
        b:SetPoint("TOPLEFT", PAD + x, -strip.head - y)
        b:Show()
        x = x + width + SPACE
        widest = math.max(widest, x - SPACE)
    end
    if column then for i = 1, #entries do strip.buttons[i]:SetWidth(widest) end end
    for i = #entries + 1, #strip.buttons do strip.buttons[i]:Hide() end
    return widest, y + size
end

local function buildStrip()
    strip = CreateFrame("Frame", "ForeverRPBar", UIParent)
    strip:SetClampedToScreen(true)
    strip.back = strip:CreateTexture(nil, "BACKGROUND")
    strip.back:SetAllPoints()
    strip.back:SetColorTexture(0, 0, 0, 0.55)
    strip.title = FRP.text(strip, "GameFontNormalSmall")
    strip.title:SetPoint("TOPLEFT", PAD + 2, -PAD)
    strip.title:SetWordWrap(false)
    strip.buttons = {}
    strip:Hide()
end

local function underMouse() return strip and strip:IsShown() and strip:IsMouseOver() end

local function showStrip(source, chosen)
    local atOnce = chosen or FRP.hasAnswered() or InCombatLockdown()
    if underMouse() and strip.source ~= source and not atOnce then return strip:SetScript("OnUpdate", hovered) end
    if not source then
        if strip then strip:Hide() end
        return
    end
    if not strip then buildStrip() end
    strip.source = source
    local at = FRP.stripPlace()
    -- Who it is about can be left out; what was done to you cannot.
    local titled = source.reply or FRP.setting("gestureTitle")
    strip.title:SetText(titled and source.title or "")
    strip.head = PAD + (titled and TITLE or 0)
    local column = at == "chat" and FRP.setting("chatSide") == "right"
    local width, height = layOut(source.entries, FRP.setting(at .. "Size"), FRP.setting(at .. "Look") == "names", column)
    if titled then width = math.max(width, math.min(strip.title:GetUnboundedStringWidth() + 4, 300)) end
    strip.title:SetWidth(width)
    strip:SetSize(width + 2 * PAD, height + strip.head + PAD)
    strip.back:SetShown(FRP.setting(at .. "Back"))
    strip:ClearAllPoints()
    if at == "chat" then byChat() else overBars() end
    strip:Show()
    strip:SetAlpha(underMouse() and 1 or FRP.setting(at .. "Rest") / 100)
    if not underMouse() then return end
    strip:SetScript("OnUpdate", hovered)
    for _, b in ipairs(strip.buttons) do -- the tooltip tells the line of the new entry
        if b:IsShown() and b:IsMouseOver() then lineTooltip(b, b.entry, "ANCHOR_TOP") end
    end
end

---------------------------------------------------------------- Button on the target's frame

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

local function roundButton(parent)
    local b = CreateFrame("Button", nil, parent)
    b.ring = disc(b, "BACKGROUND", 2)
    b.ring:SetColorTexture(1, 0.82, 0)
    b.icon = disc(b, "ARTWORK", 0)
    b.glow = disc(b, "HIGHLIGHT", 0) -- the icon added to itself, brighter; this layer only shows under the mouse
    b.glow:SetBlendMode("ADD")
    b.glow:SetAlpha(0.25)
    function b.picture(icon)
        b.icon:SetTexture(icon)
        b.glow:SetTexture(icon)
    end
    return b
end

local targetButton

local function openMenu(self)
    local source = self.source
    MenuUtil.CreateContextMenu(self, function(_, root)
        root:CreateTitle(source.title)
        for _, entry in ipairs(source.entries) do
            root:CreateButton(entry.label, function() FRP.playGesture(source, entry) end)
                :SetTooltip(function(tooltip) describe(tooltip, entry) end)
        end
    end)
end

-- The bar under the target's name, nil when the game's target frame is not there.
local function targetNameBar()
    local nameBar = FRP.resolve("TargetFrame.TargetFrameContent.TargetFrameContentMain.ReputationColor")
    return nameBar and TargetFrame:IsShown() and nameBar or nil
end

local function showTargetButton(source)
    if not source then
        if targetButton then targetButton:Hide() end
        return
    end
    local nameBar = targetNameBar()
    if not targetButton then
        targetButton = roundButton(TargetFrame)
        targetButton.picture(FRP.EMOTE_ICONS.TALK)
        targetButton:SetScript("OnClick", openMenu)
        targetButton:SetScript("OnEnter", function(self) lineTooltip(self, { label = L.GESTURES }, "ANCHOR_RIGHT") end)
        targetButton:SetScript("OnLeave", function() GameTooltip:Hide() end)
        FRP.targetButton = targetButton
    end
    local size, side = FRP.setting("targetSize"), FRP.setting("targetSide")
    targetButton.source = source
    targetButton:SetSize(size, size)
    targetButton:SetFrameLevel(TargetFrame:GetFrameLevel() + 10)
    targetButton:ClearAllPoints()
    if side == "top" and TargetFrame.buffsOnTop then side = "right" end -- Edit Mode option: the buffs are there
    if side == "right" then -- of the portrait
        targetButton:SetPoint("LEFT", TargetFrame, "TOPRIGHT", -20, -48)
    elseif side == "left" then
        targetButton:SetPoint("RIGHT", nameBar, "LEFT", 4, -10)
    else -- above the name, higher when the group leader's crown is there
        targetButton:SetPoint("BOTTOMLEFT", nameBar, "TOPLEFT", 10, UnitIsGroupLeader("target") and 20 or 6)
    end
    targetButton:Show()
end

---------------------------------------------------------------- Wheel

local DEAD_ZONE, WHEEL_ICON, LINE_ROOM = 28, 38, 70
local wheel

local function pick(i)
    if wheel.picked == i then return end
    wheel.picked = i
    for n, b in ipairs(wheel.buttons) do b.ring:SetShown(n == i) end
    local entry = wheel.source.entries[i]
    wheel.name:SetText(entry and entry.label or wheel.source.title)
    local told = {}
    if entry then
        told[1] = entry.preview
        if entry.move then told[#told + 1] = "|cffb3b3b3" .. L.MOVE_SHOWN:format(FRP.emoteLabel(entry.move)) .. "|r" end
    end
    wheel.line:SetText(table.concat(told, "\n"))
    wheel.back:SetShown(#told > 0)
end

-- The gesture the mouse points at: the direction counts, not the distance. It is taken from the place of the mouse when the
-- key was pressed, else from the middle of the wheel, where the buttons are to be clicked.
local function point(self)
    local scale = self:GetEffectiveScale()
    local x, y = GetCursorPosition()
    x, y = x / scale - self.fromX, y / scale - self.fromY
    if x * x + y * y < DEAD_ZONE * DEAD_ZONE then return pick(nil) end
    local count = #self.source.entries
    pick(math.floor(math.atan2(x, y) / (2 * math.pi) * count + 0.5) % count + 1)
end

local function buildWheel()
    wheel = CreateFrame("Frame", "ForeverRPWheel", UIParent)
    wheel:SetFrameStrata("DIALOG")
    wheel:Hide()
    wheel.buttons = {}
    wheel.name = wheel:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    wheel.name:SetPoint("CENTER")
    wheel.name:SetWidth(110)
    wheel.back = wheel:CreateTexture(nil, "BACKGROUND")
    wheel.back:SetColorTexture(0, 0, 0, 0.65)
    wheel.line = wheel:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    wheel.line:SetPoint("TOP", wheel, "BOTTOM", 0, -30)
    wheel.line:SetWidth(380)
    wheel.back:SetPoint("TOPLEFT", wheel.line, -8, 6)
    wheel.back:SetPoint("BOTTOMRIGHT", wheel.line, 8, -6)
    wheel:SetScript("OnUpdate", point)
    table.insert(UISpecialFrames, "ForeverRPWheel") -- Escape closes it
end

local function playPicked()
    local source, entry = wheel.source, wheel.source.entries[wheel.picked]
    wheel:Hide()
    if entry then FRP.playGesture(source, entry) end
end

local function wheelButton(i)
    local b = roundButton(wheel)
    b:SetSize(WHEEL_ICON, WHEEL_ICON)
    b:SetScript("OnClick", function()
        pick(i)
        playPicked()
    end)
    wheel.buttons[i] = b
    return b
end

local function openWheel()
    local source = FRP.currentGestures() or not FRP.hasAnswered() and FRP.aloneGestures() or nil
    if not source then
        if not InCombatLockdown() and not FRP.hasAnswered() then FRP.print("%s", L.NO_GESTURE) end
        return
    end
    if not wheel then buildWheel() end
    -- Wide enough for the icons to stand side by side.
    local radius = math.max(FRP.setting("wheelSize"), #source.entries * (WHEEL_ICON + 6) / (2 * math.pi))
    local scale, x, y = UIParent:GetEffectiveScale(), GetCursorPosition()
    x, y = x / scale, y / scale
    local centerX, centerY = x, y
    local width, height, half = UIParent:GetWidth(), UIParent:GetHeight(), radius + WHEEL_ICON / 2
    if FRP.setting("wheelAt") == "center" then centerX, centerY = width / 2, height / 2 end
    -- Whole on the screen, with the line it tells below.
    centerX = math.max(half, math.min(centerX, width - half))
    centerY = math.max(half + LINE_ROOM, math.min(centerY, height - half))
    if FRP.setting("wheelOpen") == "press" then x, y = centerX, centerY end
    wheel.fromX, wheel.fromY = x, y
    wheel:SetSize(2 * radius + WHEEL_ICON, 2 * radius + WHEEL_ICON)
    wheel:ClearAllPoints()
    wheel:SetPoint("CENTER", UIParent, "BOTTOMLEFT", centerX, centerY)
    wheel.source = source
    for i, entry in ipairs(source.entries) do
        local b = wheel.buttons[i] or wheelButton(i)
        b.picture(entry.icon)
        local angle = 2 * math.pi * (i - 1) / #source.entries -- the first at the top, then clockwise
        b:ClearAllPoints()
        b:SetPoint("CENTER", wheel, "CENTER", radius * math.sin(angle), radius * math.cos(angle))
        b:Show()
    end
    for i = #source.entries + 1, #wheel.buttons do wheel.buttons[i]:Hide() end
    wheel.picked = false
    pick(nil)
    wheel:Show()
end

---------------------------------------------------------------- Who goes where

-- The source the keys and the wheel act on: the one in sight.
function FRP.currentGestures()
    if FRP.hasAnswered() or InCombatLockdown() then return nil end
    return strip and strip:IsShown() and strip.source or sources.reply or sources.scene or sources.npc or sources.target or sources.alone
end

-- chosen: the player has just taken another target, or a fight starts. A reply never comes under the mouse that way.
function FRP.showGestures(chosen)
    local any = next(sources) ~= nil or wheel and wheel.source and wheel.source.alone -- opened with nobody there
    if wheel and (chosen or InCombatLockdown() or not any) then wheel:Hide() end
    if FRP.hasAnswered() then
        showStrip(nil)
        return showTargetButton(nil)
    end
    local place = FRP.setting("place")
    local others, onTarget = sources.npc or sources.target or sources.alone, nil
    if place == "wheel" and GetBindingKey("FOREVERRP_WHEEL") then
        if others and (others.atTarget or others.alone) then others = nil end -- else an NPC who talks without being the target
    elseif place == "target" and targetNameBar() then
        if others and others.atTarget then
            others, onTarget = nil, others
        else -- an NPC who talks: the target keeps its button
            onTarget = sources.target
        end
    end
    others = sources.scene or others -- under way: in sight wherever the gestures are
    local source = sources.reply or others
    -- The new target is what the mouse is on: a reply that was waiting for it to leave still waits.
    if chosen and others and underMouse() and not strip.source.reply then source = others end
    showStrip(source, chosen and source == others)
    showTargetButton(onTarget)
end
FRP.on("PLAYER_LOGIN", function() FRP.on("UPDATE_BINDINGS", function() FRP.updateGestures() end) end) -- not before the settings are read
if EventRegistry then EventRegistry:RegisterCallback("EditMode.Exit", function() FRP.updateGestures() end, FRP) end

---------------------------------------------------------------- Keys (Bindings.xml), set in the game's own page

BINDING_HEADER_FOREVERRP = "Forever RP"
BINDING_NAME_FOREVERRP_WHEEL = L.KEY_WHEEL
for i = 1, 6 do _G["BINDING_NAME_FOREVERRP_GESTURE" .. i] = L.KEY_GESTURE:format(i) end
BINDING_NAME_FOREVERRP_SHEET = L.OPT_SHEET
BINDING_NAME_FOREVERRP_JOURNAL = L.JOURNAL

function ForeverRP_Wheel(down)
    local holding = FRP.setting("wheelOpen") == "hold"
    if wheel and wheel:IsShown() then
        if down then wheel:Hide() elseif holding then playPicked() end
    elseif down then
        openWheel()
    end
end
function ForeverRP_Gesture(i)
    local source = FRP.currentGestures()
    if source and source.entries[i] then FRP.playGesture(source, source.entries[i]) end
end
function ForeverRP_Sheet() FRP.toggleSheet() end
function ForeverRP_Journal() FRP.toggleJournal() end
