local _, FRP = ...

-- What the addon's windows are made of.

-- A window one can drag and close.
function FRP.window(name, width, height, title)
    local f = CreateFrame("Frame", name, UIParent, "BasicFrameTemplateWithInset")
    f:SetSize(width, height)
    f:SetMovable(true)
    f:EnableMouse(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", f.StartMoving)
    f:SetScript("OnDragStop", f.StopMovingOrSizing)
    local heading = f:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    heading:SetPoint("TOP", 0, -5)
    heading:SetText(title)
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

-- What shows the legend or the identity, called when they change.
local views = {}
function FRP.showsLegend(fn) views[#views + 1] = fn end
function FRP.onLegend() for _, fn in ipairs(views) do fn() end end

function FRP.nextIn(list, value)
    for i, v in ipairs(list) do if v == value then return list[i % #list + 1] end end
    return list[1]
end
