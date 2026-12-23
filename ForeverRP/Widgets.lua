local _, FRP = ...

-- What the addon's windows are made of.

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

-- Every window back where it first opens.
function FRP.resetWindows()
    ForeverRPDB.positions = {}
    for _, f in ipairs(windows) do
        f:ClearAllPoints()
        f:SetPoint(unpack(f.place))
    end
end

-- What shows the legend or the identity, called when they change.
local views = {}
function FRP.showsLegend(fn) views[#views + 1] = fn end
function FRP.onLegend() for _, fn in ipairs(views) do fn() end end

function FRP.nextIn(list, value)
    for i, v in ipairs(list) do if v == value then return list[i % #list + 1] end end
    return list[1]
end
