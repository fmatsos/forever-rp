local _, FRP = ...
local L = FRP.L

-- Options > AddOns > Forever RP: a page per subject, with the game's own controls; the texts and the lists are in
-- OptionsPages.lua. Everything is set here, nothing in the sheet or the journal. Status, tone and texts belong to the
-- character; the rest is the same for every character: ForeverRPDB.settings, only what was changed.

local DEFAULTS = {
    -- Gestures: where. bar, chat, target, wheel: GestureViews.lua
    place = "bar", repliesAt = "bar",
    barSide = "center", barGap = 6, barLook = "names", barSize = 28, barRest = 100, barBack = true,
    chatSide = "top", chatLook = "icons", chatSize = 22, chatRest = 100, chatBack = true,
    targetSide = "right", targetSize = 26,
    wheelOpen = "hold", wheelAt = "mouse", wheelSize = 95,
    -- Gestures: when and which
    players = true, npcs = true, npcPanel = true, gestureTitle = true, bubble = true, bubbleTime = 20, alone = true, scenes = true,
    telling = "full", speech = "some", allusions = "few", tongue = "none",
    -- Players met: days they are kept after the latest time, 0 for always (Encounters.lua)
    keepMet = 60, keepGrouped = 365,
    -- Tooltips, journal
    legendTooltip = true, tooltipFacts = 2, metTooltip = true,
    drafts = true, draftsPrologue = true, draftsDeaths = true, draftsRegions = true, draftsPeople = true, draftsDeeds = true, draftsBooks = true,
    draftsChapters = true, draftsDreams = true,
    journalAsk = true, readChannel = "SAY", readGestures = "match", receivePages = true, minimap = true, minimapAngle = 200,
}
for _, gesture in ipairs(FRP.GESTURE_ORDER) do DEFAULTS["gesture_" .. gesture] = true end

function FRP.setting(key)
    local own = ForeverRPDB.settings and ForeverRPDB.settings[key]
    if own == nil then return DEFAULTS[key] end
    return own
end

---------------------------------------------------------------- Controls

local category, main -- the page being filled, the first one

local function register(key, name, default, get, set) -- Settings.VarType: the names type() gives
    return Settings.RegisterProxySetting(category, "FOREVERRP_" .. key, type(default), name, default, get, function(value)
        set(value)
        FRP.onLegend()
        FRP.updateGestures()
        FRP.updateMinimapButton()
    end)
end

-- A setting shared by the characters.
local function shared(key, name)
    return register(key, name, DEFAULTS[key], function() return FRP.setting(key) end, function(value)
        ForeverRPDB.settings = ForeverRPDB.settings or {}
        ForeverRPDB.settings[key] = value
    end)
end

-- Only there when it changes something: the list is drawn again after each change.
local function only(when, ...)
    for _, control in ipairs({ ... }) do control:AddShownPredicate(when) end
end

local function checkbox(key, name, tooltip)
    return Settings.CreateCheckbox(category, shared(key, name), tooltip)
end

-- choices: { { value, label, what it does }, ... }, or what gives them. get, set: for a setting of the character.
local function dropdown(key, name, tooltip, choices, default, get, set)
    local setting = get and register(key, name, default, get, set) or shared(key, name)
    return Settings.CreateDropdown(category, setting, function()
        local container = Settings.CreateControlTextContainer()
        for _, choice in ipairs(type(choices) == "function" and choices() or choices) do container:Add(choice[1], choice[2], choice[3]) end
        return container:GetData()
    end, tooltip)
end

local function slider(key, name, low, high, step, unit)
    local options = Settings.CreateSliderOptions(low, high, step)
    options:SetLabelFormatter(MinimalSliderWithSteppersMixin.Label.Right, function(value) return math.floor(value + 0.5) .. (unit or "") end)
    return Settings.CreateSlider(category, shared(key, name), options)
end

local function add(initializer)
    SettingsPanel:GetLayout(category):AddInitializer(initializer)
    return initializer
end
local function header(text, tooltip) return add(CreateSettingsListSectionHeaderInitializer(text, tooltip)) end
local function button(name, text, onClick, tooltip) return add(CreateSettingsButtonInitializer(name, text, onClick, tooltip, true)) end

-- A button that opens one of the addon's windows in place of the settings.
local function opens(name, window, toggle)
    button(name, L.OPT_OPEN, function()
        if InCombatLockdown() then return end
        HideUIPanel(SettingsPanel)
        if not (_G[window] and _G[window]:IsShown()) then toggle() end
    end)
end

---------------------------------------------------------------- Pages

local function general()
    header(L.OPT_CHARACTER)
    local statuses = {}
    for i, status in ipairs(FRP.STATUSES) do statuses[i] = { status, FRP.statusLabel(status) } end
    dropdown("status", L.OPT_STATUS, L.OPT_STATUS_TIP, statuses, "rp",
        function() return FRP.identity().status end, function(value) FRP.identity().status = value end)
    local tones = { { "auto", L.TONE_AUTO } }
    for _, tone in ipairs(FRP.TONES) do tones[#tones + 1] = { tone, FRP.tr(FRP.TONE_LABELS[tone]) } end
    dropdown("tone", L.OPT_TONE, L.OPT_TONE_TIP, tones, "auto",
        function() return FRP.identity().tone or "auto" end, function(value) FRP.identity().tone = value ~= "auto" and value or nil end)
    local function ways()
        local choices = { { "auto", L.WAY_AUTO }, unpack(FRP.wayNames()) }
        choices[#choices + 1] = { "none", L.WAY_NONE }
        return choices
    end
    if FRP.WAY_TEXTS[FRP.lang] then
        only(function() return #FRP.wayNames() > 0 end, dropdown("way", L.OPT_WAY, L.OPT_WAY_TIP, ways, "auto",
            function() return FRP.charTable("way").chosen or "auto" end, function(value)
                FRP.charTable("way").chosen = value ~= "auto" and value or nil
                FRP.scheduleRefresh()
            end))
    end
    if FRP.TRAIT_TEXTS[FRP.lang] then
        for i, name in ipairs({ L.OPT_TRAIT, L.OPT_TRAIT_2 }) do
            local function traits()
                local choices, suggested = { { "none", L.TRAIT_NONE } }, FRP.suggestedTraits()
                for _, trait in ipairs(FRP.TRAITS) do
                    local label = FRP.TRAIT_TEXTS[FRP.lang][trait].label
                    choices[#choices + 1] = { trait, suggested[trait] and L.TRAIT_SUGGESTED:format(label) or label }
                end
                return choices
            end
            dropdown("trait" .. i, name, L.OPT_TRAIT_TIP, traits, "none", function() return FRP.charTable("traits")[i] or "none" end,
                function(value) FRP.charTable("traits")[i] = value ~= "none" and value or nil end)
        end
    end
    header(L.OPT_WINDOWS)
    opens(L.OPT_SHEET, "ForeverRPSheet", FRP.toggleSheet)
    opens(L.JOURNAL, "ForeverRPJournal", FRP.toggleJournal)
    button(L.OPT_JOURNAL_PLACE, L.RESET, FRP.resetJournalPlace)
end

local function gestures()
    header(L.OPT_PLACE_HEADER)
    dropdown("place", L.OPT_PLACE, nil, { { "bar", L.PLACE_BAR, L.PLACE_BAR_TIP }, { "chat", L.PLACE_CHAT, L.PLACE_CHAT_TIP },
        { "target", L.PLACE_TARGET, L.PLACE_TARGET_TIP }, { "wheel", L.PLACE_WHEEL, L.PLACE_WHEEL_TIP } })
    button(L.OPT_KEYS, L.OPT_OPEN, function()
        if not InCombatLockdown() then Settings.OpenToCategory(Settings.KEYBINDINGS_CATEGORY_ID, BINDING_HEADER_FOREVERRP) end
    end, L.OPT_KEYS_TIP)

    local function target() return FRP.setting("place") == "target" end
    local function wheel() return FRP.setting("place") == "wheel" end
    only(target, header(L.PLACE_TARGET),
        dropdown("targetSide", L.OPT_SIDE, nil, { { "right", L.SIDE_PORTRAIT }, { "left", L.SIDE_NAME_LEFT }, { "top", L.SIDE_NAME } }),
        slider("targetSize", L.OPT_SIZE, 18, 40, 2))
    only(wheel, header(L.PLACE_WHEEL),
        dropdown("wheelOpen", L.OPT_WHEEL_OPEN, nil, { { "hold", L.WHEEL_HOLD }, { "press", L.WHEEL_PRESS } }),
        dropdown("wheelAt", L.OPT_SIDE, nil, { { "mouse", L.WHEEL_MOUSE }, { "center", L.WHEEL_CENTER } }),
        slider("wheelSize", L.OPT_SIZE, 70, 160, 5))
    only(function() return target() or wheel() end,
        dropdown("repliesAt", L.OPT_REPLIES_AT, L.OPT_REPLIES_AT_TIP, { { "bar", L.PLACE_BAR }, { "chat", L.PLACE_CHAT } }))
    local function strip(at, label, sides)
        only(function() return FRP.stripPlace() == at end, header(label),
            dropdown(at .. "Side", L.OPT_SIDE, nil, sides),
            dropdown(at .. "Look", L.OPT_LOOK, nil, { { "names", L.LOOK_NAMES }, { "icons", L.LOOK_ICONS } }),
            slider(at .. "Size", L.OPT_SIZE, 18, 44, 2),
            slider(at .. "Rest", L.OPT_REST, 10, 100, 10, "%"),
            checkbox(at .. "Back", L.OPT_BACK))
    end
    strip("bar", L.PLACE_BAR, { { "left", L.SIDE_LEFT }, { "center", L.SIDE_CENTER }, { "right", L.SIDE_RIGHT } })
    only(function() return FRP.stripPlace() == "bar" end, slider("barGap", L.OPT_GAP, 0, 200, 2))
    strip("chat", L.PLACE_CHAT, { { "top", L.SIDE_TOP }, { "bottom", L.SIDE_BOTTOM }, { "right", L.SIDE_RIGHT } })
    checkbox("gestureTitle", L.OPT_GESTURE_TITLE) -- of the strip, wherever it is

    header(L.OPT_WHEN)
    checkbox("players", L.OPT_PLAYERS)
    checkbox("npcs", L.OPT_NPCS)
    checkbox("npcPanel", L.OPT_PANEL)
    checkbox("bubble", L.OPT_BUBBLE)
    only(function() return FRP.setting("bubble") end, slider("bubbleTime", L.OPT_BUBBLE_TIME, 5, 60, 5))

    if FRP.SOLO[FRP.lang] then checkbox("alone", L.OPT_ALONE, L.OPT_ALONE_TIP) end
    if FRP.SCENES[FRP.lang] then checkbox("scenes", L.OPT_SCENES, L.OPT_SCENES_TIP) end

    header(L.OPT_WHICH, L.OPT_WHICH_TIP)
    for _, gesture in ipairs(FRP.GESTURE_ORDER) do
        if gesture ~= "npc" then checkbox("gesture_" .. gesture, FRP.gestureLabel(gesture)) end -- NPCs are greeted like the others
    end

    header(L.OPT_WORDS)
    dropdown("telling", L.OPT_TELLING, L.OPT_TELLING_TIP,
        { { "full", L.TELL_FULL, L.TELL_FULL_TIP }, { "words", L.TELL_WORDS, L.TELL_WORDS_TIP }, { "text", L.TELL_TEXT, L.TELL_TEXT_TIP } })
    dropdown("speech", L.OPT_SPEECH, L.OPT_SPEECH_TIP,
        { { "none", L.OFTEN_NEVER }, { "few", L.OFTEN_FEW }, { "some", L.OFTEN_SOME }, { "many", L.OFTEN_MANY } })
    if FRP.ALLUSIONS and FRP.ALLUSIONS[FRP.lang] then
        dropdown("allusions", L.OPT_ALLUSIONS, L.OPT_ALLUSIONS_TIP, { { "none", L.OFTEN_NEVER }, { "few", L.OFTEN_FEW }, { "many", L.OFTEN_MANY } })
    end
    only(function() return FRP.tongue() ~= nil end, dropdown("tongue", L.OPT_TONGUE, L.OPT_TONGUE_TIP,
        { { "none", L.OFTEN_NEVER }, { "few", L.OFTEN_FEW }, { "some", L.OFTEN_SOME }, { "many", L.OFTEN_MANY } }))
end

local function tooltips()
    checkbox("legendTooltip", L.OPT_LEGEND)
    only(function() return FRP.setting("legendTooltip") end, slider("tooltipFacts", L.OPT_FACTS, 0, 3, 1))
    checkbox("metTooltip", L.OPT_MET)
end

local function journal()
    if FRP.DRAFTS and FRP.DRAFTS[FRP.lang] then
        header(L.OPT_DRAFTS)
        checkbox("drafts", L.OPT_DRAFTS_ON, L.OPT_DRAFTS_TIP)
        only(function() return FRP.setting("drafts") end, checkbox("draftsPrologue", L.OPT_PROLOGUE), checkbox("draftsDeaths", L.OPT_DEATHS),
            checkbox("draftsRegions", L.OPT_REGIONS), checkbox("draftsPeople", L.OPT_PEOPLE), checkbox("draftsDeeds", L.OPT_DEEDS), checkbox("draftsBooks", L.OPT_BOOKS))
        if FRP.DRAFTS[FRP.lang].chapter then
            only(function() return FRP.setting("drafts") end, checkbox("draftsChapters", L.OPT_CHAPTERS, L.OPT_CHAPTERS_TIP), checkbox("draftsDreams", L.OPT_DREAMS, L.OPT_DREAMS_TIP))
        end
    end
    header(L.JOURNAL)
    checkbox("receivePages", L.OPT_RECEIVE, L.OPT_RECEIVE_TIP)
    checkbox("minimap", L.OPT_MINIMAP, L.MINIMAP_HINT)
    checkbox("journalAsk", L.OPT_JOURNAL_ASK, L.OPT_JOURNAL_ASK_TIP)
    local channels = {}
    for i, channel in ipairs(FRP.CHANNELS) do channels[i] = { channel, FRP.channelName(channel) } end
    dropdown("readChannel", L.OPT_READ, nil, channels)
    dropdown("readGestures", L.OPT_READ_GESTURES, L.OPT_READ_GESTURES_TIP, { { "match", L.READ_MATCH }, { "tell", L.READ_TELL }, { "none", L.READ_NONE } })
end

FRP.on("PLAYER_LOGIN", function()
    main = Settings.RegisterVerticalLayoutCategory("Forever RP")
    category = main
    general()
    local function list(name, fill)
        category = Settings.RegisterVerticalLayoutSubcategory(main, name)
        fill()
    end
    local function canvas(page) Settings.RegisterCanvasLayoutSubcategory(main, page, page.title) end
    local pages = FRP.optionPages
    canvas(pages.identity)
    list(L.GESTURES, gestures)
    canvas(pages.lines)
    canvas(pages.moves)
    canvas(pages.replies)
    canvas(pages.legend)
    canvas(pages.people)
    list(L.OPT_TOOLTIPS, tooltips)
    list(L.JOURNAL, journal)
    Settings.RegisterAddOnCategory(main)
end)

FRP.commands.options = function()
    if main and not InCombatLockdown() then Settings.OpenToCategory(main:GetID()) end
end
