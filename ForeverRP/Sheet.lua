local _, FRP = ...
local L = FRP.L

-- Character sheet (/frp) and the lines added to one's own tooltip (docs/design.md 8). The legend is computed by
-- Engine.lua; this file only shows it. The "Why?" view is out of character: sources, dates and numbers.

local GOLD, TEXT, GREY = { 1, 0.82, 0 }, { 0.9, 0.9, 0.9 }, { 0.7, 0.7, 0.7 }
local WIDTH, ROW_HEIGHT = 560, 46

local function quoted(look)
    local grammar = FRP.grammar()
    return FRP.filled(look) and grammar.open:gsub("^[ :%.]+", ""):gsub("^：", "") .. look .. grammar.close
end

-- What is said of the way one follows (Ways.lua), unless hidden; nothing of somebody unknown.
function FRP.toldWay(legend) return legend.way and not legend.way.hidden and not legend.unknown and legend.way.text or nil end

-- Lines for the tooltip: title, epithet, first sight, the best facts, the way, character.
function FRP.tooltipLines()
    local legend, identity, lines = FRP.legend, FRP.identity(), {}
    if not legend then return lines end
    local function add(line, colour) if line then lines[#lines + 1] = { line, colour } end end
    add(FRP.filled(identity.title), TEXT)
    add(legend.epithet, GOLD)
    add(quoted(identity.look), GREY)
    for i = 1, FRP.setting("tooltipFacts") do add(legend.shown[i], TEXT) end
    add(FRP.toldWay(legend), TEXT)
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
            if line then
                tooltip:AddLine(line, GREY[1], GREY[2], GREY[3], true)
                local opinion = FRP.opinionLine(FRP.encounter(guid))
                if opinion then tooltip:AddLine(opinion, 1, 1, 1, true) end
            end
            return
        end
        if not FRP.setting("legendTooltip") then return end
        for _, line in ipairs(FRP.tooltipLines()) do
            tooltip:AddLine(line[1], line[2][1], line[2][2], line[2][3], true)
        end
    end)
end

---------------------------------------------------------------- Facts

local text = FRP.text

local function dateText(since)
    if not since then return L.BEFORE_INSTALL end
    return L.SINCE:format(date(FRP.grammar().date or "%d/%m/%Y", since))
end

local function statusText(entry)
    if entry.hidden then return L.HIDDEN_FACT end
    if entry.notoriety < 1 then return L.TOO_COMMON end
    if entry.capped then return L.TOO_EARLY end
    return L.NOTORIETY:format(entry.notoriety)
end

local function axesText(fact)
    local axes = fact.axes or {}
    if not axes.good and not axes.law then return nil end
    return L.FACT_AXES:format(axes.good or 0, axes.law or 0)
end

-- Every fact with its sources, to scroll. choosing: a checkbox each, unticked for a fact no longer told (options); without,
-- it is only read (sheet). Returns the scroll frame, whose fill() shows the present legend.
function FRP.factList(parent, width, choosing)
    local scroll = CreateFrame("ScrollFrame", nil, parent, "UIPanelScrollFrameTemplate")
    local child, inset = CreateFrame("Frame", nil, scroll), choosing and 32 or 0
    child:SetSize(width, 40)
    scroll:SetScrollChild(child)
    scroll.header = text(child, "GameFontNormalSmall", width)
    scroll.header:SetPoint("TOPLEFT", 0, 0)
    scroll.rows = {}
    local function row(i)
        local r = CreateFrame("Frame", nil, child)
        r:SetSize(width, ROW_HEIGHT)
        r:SetPoint("TOPLEFT", 0, -40 - (i - 1) * ROW_HEIGHT)
        if choosing then
            r.check = CreateFrame("CheckButton", nil, r, "UICheckButtonTemplate")
            r.check:SetPoint("TOPLEFT", 0, 2)
            r.check:SetScript("OnClick", function(self) FRP.setHidden(r.id, not self:GetChecked()) end)
        end
        r.phrase = text(r, "GameFontHighlightSmall", width - inset)
        r.phrase:SetPoint("TOPLEFT", inset, -2)
        r.source = text(r, "GameFontDisableSmall", width - inset)
        r.source:SetPoint("TOPLEFT", r.phrase, "BOTTOMLEFT", 0, -2)
        scroll.rows[i] = r
        return r
    end
    function scroll.fill()
        local legend = FRP.legend
        if not legend then return end
        scroll.header:SetText(choosing and L.WHY_HINT or L.WHY_AXES:format(legend.good, legend.law, legend.confidence))
        local entries = { unpack(legend.all) }
        entries[#entries + 1] = legend.way
        for i, entry in ipairs(entries) do
            local r = scroll.rows[i] or row(i)
            r.id = entry.fact.group
            if choosing then r.check:SetChecked(not entry.hidden) end
            r.phrase:SetText(entry.text)
            local details = entry.way and { FRP.waySource(), entry.hidden and L.HIDDEN_FACT or nil }
                or { FRP.source(entry.fact, FRP.lastSnapshot), dateText(entry.since), statusText(entry) }
            details[#details + 1] = axesText(entry.fact)
            r.source:SetText(table.concat(details, " · "))
            r:Show()
        end
        for i = #entries + 1, #scroll.rows do scroll.rows[i]:Hide() end
        child:SetHeight(40 + #entries * ROW_HEIGHT)
    end
    return scroll
end

---------------------------------------------------------------- Sheet

-- Only read here: everything is set in Options > AddOns (Options.lua).
local sheet

local function update()
    if not sheet or not sheet:IsShown() or not FRP.legend then return end
    local legend, identity = FRP.legend, FRP.identity()
    sheet.name:SetText(FRP.filled(identity.name) or FRP.fullName("player") or UnitName("player"))
    sheet.titleLine:SetText(identity.title or "")
    sheet.epithet:SetText(legend.epithet or "")
    sheet.look:SetText(quoted(identity.look) or "")
    sheet.status:SetText(FRP.statusLabel(identity.status))
    local told = { unpack(legend.shown) }
    told[#told + 1] = FRP.toldWay(legend)
    sheet.body:SetText(legend.unknown or table.concat(told, "\n"))
    sheet.character:SetText(legend.character or "")
    if sheet.why:IsShown() then sheet.why.fill() end
end
FRP.showsLegend(update)

local function showWhy(shown)
    sheet.why:SetShown(shown)
    sheet.whyButton:SetText(shown and L.BACK or L.WHY)
    sheet:SetHeight(shown and 560 or 300)
    update()
end

local function build()
    local f = FRP.window("ForeverRPSheet", WIDTH, 300, L.SHEET_TITLE)
    f:SetPoint("CENTER")
    table.insert(UISpecialFrames, "ForeverRPSheet") -- Escape closes it

    f.name = text(f, "GameFontHighlightLarge")
    f.name:SetPoint("TOPLEFT", 18, -34)
    f.titleLine = text(f, "GameFontHighlightSmall")
    f.titleLine:SetPoint("TOPLEFT", f.name, "BOTTOMLEFT", 0, -3)
    f.epithet = text(f, "GameFontNormal")
    f.epithet:SetPoint("TOPLEFT", f.titleLine, "BOTTOMLEFT", 0, -4)
    f.look = text(f, "GameFontHighlightSmall", WIDTH - 40, GREY)
    f.look:SetPoint("TOPLEFT", f.epithet, "BOTTOMLEFT", 0, -6)
    f.body = text(f, "GameFontHighlight", WIDTH - 40)
    f.body:SetPoint("TOPLEFT", f.look, "BOTTOMLEFT", 0, -10)
    f.body:SetSpacing(4)
    f.character = text(f, "GameFontHighlightSmall", WIDTH - 40, GREY)
    f.character:SetPoint("TOPLEFT", f.body, "BOTTOMLEFT", 0, -10)
    f.status = text(f, "GameFontDisableSmall")
    f.status:SetPoint("BOTTOMLEFT", 18, 18)

    local previous
    local function button(label, onClick)
        local b = FRP.textButton(f, 100, 24)
        if previous then b:SetPoint("RIGHT", previous, "LEFT", -6, 0) else b:SetPoint("BOTTOMRIGHT", -12, 12) end
        b:SetText(label)
        b:SetScript("OnClick", onClick)
        previous = b
        return b
    end
    f.whyButton = button(L.WHY, function() showWhy(not f.why:IsShown()) end)
    f.journalButton = button(L.JOURNAL, FRP.toggleJournal)
    f.optionsButton = button(L.OPTIONS, function() FRP.commands.options() end)

    f.why = FRP.factList(f, WIDTH - 60)
    f.why:SetPoint("TOPLEFT", f.character, "BOTTOMLEFT", -2, -14) -- right under the legend, whatever its length
    f.why:SetPoint("BOTTOMRIGHT", -34, 44)
    f.why:Hide()
    sheet = f
end

function FRP.toggleSheet()
    if not sheet then build() sheet:Hide() end
    if sheet:IsShown() then return sheet:Hide() end
    FRP.refresh()
    sheet:Show()
    update()
end
