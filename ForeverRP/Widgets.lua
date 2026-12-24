local _, FRP = ...

-- What the addon's windows are made of.

-- A window one can drag and close; without a title, it has no frame either: what it is made of is drawn by the caller.
function FRP.window(name, width, height, title)
    local f = CreateFrame("Frame", name, UIParent, title and "BasicFrameTemplateWithInset" or nil)
    f:SetSize(width, height)
    f:SetMovable(true)
    f:EnableMouse(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", f.StartMoving)
    f:SetScript("OnDragStop", f.StopMovingOrSizing)
    if title then
        local heading = f:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
        heading:SetPoint("TOP", 0, -5)
        heading:SetText(title)
    else
        CreateFrame("Button", nil, f, "UIPanelCloseButton"):SetPoint("TOPRIGHT", -8, -8)
    end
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

-- Hears the next key pressed while it is shown, whatever it is for: fn(key). To be made out of combat.
function FRP.keyListener(fn)
    local f = CreateFrame("Frame")
    f:Hide()
    f:SetPropagateKeyboardInput(true) -- first of all: the key also does what it is for
    f:EnableKeyboard(true)
    f:SetScript("OnKeyDown", function(_, key) fn(key) end)
    return f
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

-- What shows the legend or the identity, called when they change.
local views = {}
function FRP.showsLegend(fn) views[#views + 1] = fn end
function FRP.onLegend() for _, fn in ipairs(views) do fn() end end
