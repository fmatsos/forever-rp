local _, FRP = ...
local L = FRP.L

-- Options > AddOns > Forever RP, with the game's own controls. Status and tone belong to the character (they are also
-- in the sheet); what is shown on screen is the same for every character: ForeverRPDB.settings, only what was changed.

local DEFAULTS = { row = true, npcPanel = true, bubble = true, bubbleTime = 20, legendTooltip = true, metTooltip = true, journalAsk = true, drafts = true }

function FRP.setting(key)
    local own = ForeverRPDB.settings and ForeverRPDB.settings[key]
    if own == nil then return DEFAULTS[key] end
    return own
end

local function refresh()
    if FRP.onLegend then FRP.onLegend() end
    FRP.updatePanel("target")
end

local category
local function register(key, kind, name, default, get, set)
    return Settings.RegisterProxySetting(category, "FOREVERRP_" .. key, kind, name, default, get, function(value)
        set(value)
        refresh()
    end)
end

-- A setting shared by the characters.
local function shared(key, kind, name)
    return register(key, kind, name, DEFAULTS[key], function() return FRP.setting(key) end, function(value)
        ForeverRPDB.settings = ForeverRPDB.settings or {}
        ForeverRPDB.settings[key] = value
    end)
end
local function checkbox(key, name, tooltip)
    Settings.CreateCheckbox(category, shared(key, Settings.VarType.Boolean, name), tooltip)
end

-- choices: { { value, label }, ... }
local function dropdown(key, name, tooltip, default, choices, get, set)
    Settings.CreateDropdown(category, register(key, Settings.VarType.String, name, default, get, set), function()
        local container = Settings.CreateControlTextContainer()
        for _, choice in ipairs(choices) do container:Add(choice[1], choice[2]) end
        return container:GetData()
    end, tooltip)
end

local function add(initializer) SettingsPanel:GetLayout(category):AddInitializer(initializer) end
local function header(text) add(CreateSettingsListSectionHeaderInitializer(text)) end
local function button(name, text, onClick) add(CreateSettingsButtonInitializer(name, text, onClick, nil, true)) end

-- A button that opens one of the addon's windows in place of the settings.
local function opens(name, window, toggle)
    button(name, L.OPT_OPEN, function()
        if InCombatLockdown() then return end
        HideUIPanel(SettingsPanel)
        if not (_G[window] and _G[window]:IsShown()) then toggle() end
    end)
end

local function build()
    category = Settings.RegisterVerticalLayoutCategory("Forever RP")

    header(L.OPT_CHARACTER)
    local statuses = {}
    for i, status in ipairs(FRP.STATUSES) do statuses[i] = { status, FRP.statusLabel(status) } end
    dropdown("status", L.OPT_STATUS, L.OPT_STATUS_TIP, "rp", statuses,
        function() return FRP.identity().status end, function(value) FRP.identity().status = value end)
    local tones = { { "auto", L.TONE_AUTO } }
    for _, tone in ipairs(FRP.TONES) do tones[#tones + 1] = { tone, FRP.tr(FRP.TONE_LABELS[tone]) } end
    dropdown("tone", L.OPT_TONE, L.OPT_TONE_TIP, "auto", tones,
        function() return FRP.identity().tone or "auto" end, function(value) FRP.identity().tone = value ~= "auto" and value or nil end)
    opens(L.OPT_SHEET, "ForeverRPSheet", FRP.toggleSheet)
    opens(L.JOURNAL, "ForeverRPJournal", FRP.toggleJournal)
    checkbox("drafts", L.OPT_DRAFTS, L.OPT_DRAFTS_TIP)
    checkbox("journalAsk", L.OPT_JOURNAL_ASK, L.OPT_JOURNAL_ASK_TIP)

    header(L.OPT_SCREEN)
    checkbox("row", L.OPT_ROW)
    checkbox("npcPanel", L.OPT_PANEL, L.OPT_PANEL_TIP)
    checkbox("bubble", L.OPT_BUBBLE, L.OPT_BUBBLE_TIP)
    local seconds = Settings.CreateSliderOptions(5, 60, 5)
    seconds:SetLabelFormatter(MinimalSliderWithSteppersMixin.Label.Right, function(value) return tostring(math.floor(value + 0.5)) end)
    Settings.CreateSlider(category, shared("bubbleTime", Settings.VarType.Number, L.OPT_BUBBLE_TIME), seconds)
    button(L.OPT_WINDOWS, L.RESET, FRP.resetWindows)

    header(L.OPT_TOOLTIPS)
    checkbox("legendTooltip", L.OPT_LEGEND)
    checkbox("metTooltip", L.OPT_MET)

    Settings.RegisterAddOnCategory(category)
end
FRP.on("PLAYER_LOGIN", build)

FRP.commands.options = function()
    if category and not InCombatLockdown() then Settings.OpenToCategory(category:GetID()) end
end
