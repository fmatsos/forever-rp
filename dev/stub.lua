-- Minimal WoW Forever API for Forever RP's offline tests. Lua 5.3 (fengari) stands in for the game's 5.1.
FRP_NS = {}
unpack = table.unpack
math.atan2 = math.atan2 or math.atan
function GetLocale() return LOCALE end -- set by addon.mjs
C_AddOns = { GetAddOnMetadata = function() return "0.1.0" end }
function GetBuildInfo() return "1.60.1", "71542", "Dec 2026", 16001 end
printed = {}
function print(s) printed[#printed + 1] = s end
function date() return "2026-12-21 12:00:00" end
local osTime = os.time
function time(at) return at and osTime(at) or now_ end
now_ = 1797850000
function GetCurrentRegion() return 3 end
clock = 100
function GetTimePreciseSec() return clock end
timers = {}
lastDelay = nil -- of the last timer
C_Timer = { After = function(seconds, fn) lastDelay = seconds timers[#timers + 1] = fn end }
-- One round of the timers. Outside instances the client wants a key or a click for /say, /e and the emotes: refused here, by its event.
local fromTimer = false
function tick() local t = timers; timers = {}; fromTimer = true; for _, fn in ipairs(t) do fn() end fromTimer = false end
function runTimers() while #timers > 0 do tick() end end
local function refused()
    if not (fromTimer and instanceType == "none") then return false end
    fire("ADDON_ACTION_BLOCKED", "ForeverRP", "UNKNOWN()")
    return true
end
-- Settings: the forced chat restriction acts like a real chat lockdown.
cvars = { addonChatRestrictionsForced = "0", addonEncounterRestrictionsForced = "0", addonCombatRestrictionsForced = "0" }
C_CVar = { GetCVar = function(n) return cvars[n] end, SetCVar = function(n, v) cvars[n] = tostring(v) end }
C_Secrets = { ShouldUnitIdentityBeSecret = function() return cvars.addonCombatRestrictionsForced == "1" end }

-- Secrets: secretwrap(v) boxes a value the addon may store but must not save or compare.
local secretMeta = {}
function secretwrap(v) return setmetatable({ v = v }, secretMeta) end
function issecretvalue(v) return getmetatable(v) == secretMeta end

-- Widgets: a method missing from the Forever client is nil, and calling it fails the test.
local widget = { __index = function(t, k)
    if WIDGET_METHODS[k] then return function() return t end end
end }
local frames = {}
function CreateFrame(_, name)
    local f = setmetatable({ events = {}, attributes = {}, scripts = {}, hooks = {} }, widget)
    function f:RegisterEvent(e) self.events[e] = true end
    function f:SetScript(k, h) if k == "OnEvent" then self.handler = h end self.scripts[k] = h end
    function f:HookScript(k, h) self.hooks[k] = h end
    function f:SetAttribute(k, v) self.attributes[k] = v end
    function f:GetAttribute(k) return self.attributes[k] end
    function f:CreateFontString() return CreateFrame("FontString") end
    function f:CreateTexture() return CreateFrame("Texture") end
    function f:GetStringHeight() return 14 end
    function f:SetEnabled(v) self.enabled = v and true or false end
    function f:SetText(t) self.text = t end
    function f:SetPoint(...) self.point = { ... } end
    function f:SetChecked(v) self.checked = v and true or false end
    function f:GetChecked() return self.checked == true end
    function f:Show() self.shown = true end
    function f:SetFocus() self.focused = true end
    function f:ClearFocus() -- also when it is hidden, like the client
        if not self.focused then return end
        self.focused = false
        if self.scripts.OnEditFocusLost then self.scripts.OnEditFocusLost(self) end
    end
    function f:Hide() self.shown = false self:ClearFocus() end
    function f:SetShown(v) if v then self:Show() else self:Hide() end end
    function f:IsVisible() return self:IsShown() end
    function f:GetRect() if self.rect then return unpack(self.rect) end end
    function f:GetEffectiveScale() return self.scale or 1 end
    function f:IsMouseOver() return self.mouse == true end
    function f:SetSize(w, h) self.width, self.height = w, h end
    function f:SetWidth(w) self.width = w end
    function f:SetHeight(h) self.height = h end
    function f:SetAlpha(a) self.alpha = a end
    function f:SetTexture(t) self.texture = t end
    function f:GetWidth() return self.width or 0 end
    function f:GetHeight() return self.height or 0 end
    function f:GetStringWidth() return 6 * #(self.text or "") end
    f.GetUnboundedStringWidth = f.GetStringWidth
    function f:IsShown() return self.shown ~= false end
    function f:SetPropagateKeyboardInput(v) self.propagates = v end
    function f:EnableKeyboard(v) self.keyboard = v end
    function f:GetText() return self.text end
    if name then _G[name] = f end
    frames[#frames + 1] = f
    return f
end
function allFrames() return frames end
UIParent = CreateFrame("Frame")
UIParent.width, UIParent.height = 1600, 900
-- The game's bars and chat window: { left, bottom, width, height }.
MainActionBar, MultiBarBottomLeft, StanceBar, ChatFrame1, PlayerCastingBarFrame = CreateFrame("Frame"), CreateFrame("Frame"), CreateFrame("Frame"), CreateFrame("Frame"), CreateFrame("Frame")
MainActionBar.rect, MultiBarBottomLeft.rect, StanceBar.rect, ChatFrame1.rect = { 500, 10, 500, 40 }, { 500, 55, 500, 40 }, { 1200, 60, 100, 30 }, { 30, 100, 400, 200 }
MainStatusTrackingBarContainer = CreateFrame("Frame")
MainStatusTrackingBarContainer.rect = { 500, -4, 500, 12 }
castBarMoved = true
function PlayerCastingBarFrame:IsInDefaultPosition() return not castBarMoved end
function fire(event, ...)
    for _, f in ipairs(frames) do if f.events[event] and f.handler then f.handler(f, event, ...) end end
end
SlashCmdList = {}

Enum = {
    SendAddonMessageResult = { Success = 0, AddonMessageThrottle = 3, NotInGroup = 5, AddOnMessageLockdown = 11 },
    GameRule = { HardcoreRuleset = 10, PvPRuleset = 213, RPRuleset = 214 },
    AddOnRestrictionType = { Combat = 0, Chat = 5 },
}
C_GameRules = { IsGameRuleActive = function(rule) return rule == 214 end }
C_RestrictedActions = { IsAddOnRestrictionActive = function() return false end }

-- Addon messages: every send is recorded; whispers to "Borin Stonehand" come back like the real client.
sent, lockdown, throttleAfter = {}, false, 1000
C_ChatInfo = {
    RegisterAddonMessagePrefix = function() return 0 end,
    InChatMessagingLockdown = function() return lockdown or cvars.addonChatRestrictionsForced == "1" end,
    AreOutgoingAddonChatMessagesRestricted = function() return false end,
    SendAddonMessage = function(prefix, text, chatType, target)
        if C_ChatInfo.InChatMessagingLockdown() then return 11 end
        sent[#sent + 1] = { prefix = prefix, text = text, chatType = chatType, target = target }
        if #sent > throttleAfter then return 3 end
        return 0
    end,
}
function deliver() -- loops the queued whispers to oneself back as CHAT_MSG_ADDON
    local queue = sent; sent = {}
    for _, m in ipairs(queue) do
        if m.chatType == "WHISPER" and m.target == "Borin Stonehand" then
            fire(m.logged and "CHAT_MSG_ADDON_LOGGED" or "CHAT_MSG_ADDON", m.prefix, m.text, "WHISPER", "Borin Stonehand", "Borin Stonehand")
        end
    end
end

function UnitNameUnmodified(unit) if unit == "player" then return "Borin", "Stonehand" end return unitName, "Ventegris" end
function UnitName(unit) if unit == "player" then return "Borin" end return unitName end
function UnitFullName() return "Borin", "Stonehand" end
function UnitGUID(unit) if unit == "player" then return "Player-1-0001" end return unitGUID end
unitName, unitGUID = "Aldric", "Player-1-0002"
playerSex, playerRace, playerLevel, playerClass = 2, "Dwarf", 20, "PALADIN"
function UnitSex(unit) if unit == "player" then return playerSex end return 2 end
targetRace, targetClass, targetLevel, targetReaction, npcTitle = "Human", "WARRIOR", 20, 5, nil
if LOCALE == "ruRU" then -- a crude declension: a letter per case
    function DeclineName(name) return name .. "а", name .. "у", name .. "а", name .. "ом", name .. "е" end
end
function UnitRace(unit) if unit == "player" then return "Nain", playerRace, 3 end return "x", targetRace, 1 end
function UnitClass(unit) return "x", unit == "player" and playerClass or targetClass, 2 end
function UnitReaction() return targetReaction end
function UnitIsInMyGuild() return false end
mounted, indoors = false, false
moving, swimming = false, false
function GetMaxPlayerLevel() return 60 end
function IsSwimming() return swimming end
function IsPlayerMoving() return moving end
function IsMounted() return mounted end
function IsIndoors() return indoors end
C_TooltipInfo = { GetUnit = function() return { lines = { { leftText = unitName }, { leftText = npcTitle or "Niveau 20" } } } end }
function UnitFactionGroup() return "Alliance", "Alliance" end
function UnitLevel(unit) if unit == "player" then return playerLevel end return targetLevel end
function UnitIsPlayer() return true end
function UnitIsUnit(a, b) return a == b end
function UnitExists() return true end
function GetRealmName() return "Stonehand" end
function GetNormalizedRealmName() return "Stonehand" end
function RegionalUniqueNamesEnabled() return true end
function IsTrialAccount() return false end
function IsInGuild() return false end
LE_PARTY_CATEGORY_INSTANCE, UNKNOWNOBJECT = 2, "Inconnu"
instanceGroup = false -- a group the game has put together
function IsInGroup(category) return category == LE_PARTY_CATEGORY_INSTANCE and instanceGroup end
absent = {} -- units out of sight
function UnitIsVisible(unit) return not absent[unit] end
function RequestBattlefieldScoreData() end
function InCombatLockdown() return false end
zoneName = "Dun Morogh"
function GetZoneText() return zoneName end
-- French names in every language: only their being the same as the zone's counts.
local AREAS = { [1537] = "Forgefer", [1519] = "Hurlevent", [1657] = "Darnassus", [1637] = "Orgrimmar", [1638] = "Thunder Bluff", [1497] = "Fossoyeuse", [1] = "Dun Morogh", [618] = "Berceau-de-l’Hiver", [36] = "Montagnes d'Alterac", [2597] = "Vallée d'Alterac", [440] = "Tanaris", [1377] = "Silithus", [14] = "Durotar", [17] = "Les Tarides", [3] = "Terres ingrates", [405] = "Désolace", [46] = "Steppes ardentes", [51] = "Gorge des Vents brûlants", [10] = "Bois de la Pénombre", [85] = "Clairières de Tirisfal", [28] = "Maleterres de l’ouest", [139] = "Maleterres de l'est", [4] = "Terres foudroyées", [8] = "Marais des Chagrins", [141] = "Teldrassil", [148] = "Sombrivage", [331] = "Orneval", [493] = "Reflet-de-Lune", [357] = "Feralas" }
C_Map = { GetAreaInfo = function(id) return AREAS[id] end }
instanceType = "none"
function IsInInstance() return instanceType ~= "none", instanceType end
function GetInstanceInfo() return "Eastern Kingdoms", instanceType, 0, "", 5, 0, false, 0 end
honorKills, sessionDK = 12, 0
function GetQuestID() return questShown or 0 end -- the quest whose window is open
function GetPVPLifetimeStats() return honorKills, 3 end
function GetPVPSessionStats() return 1, sessionDK end
function GetProfessions() return 1, 2 end

-- Reputation panel: one collapsed header (Steamwheedle) hiding Booty Bay.
unlistedFactions = {}
factions = {
    { factionID = 469, name = "Alliance", isHeader = true },
    { factionID = 72, name = "Stormwind", reaction = 5, currentStanding = 3000 },
    { factionID = 169, name = "Steamwheedle Cartel", isHeader = true, isCollapsed = true },
    { factionID = 21, name = "Booty Bay", reaction = 2, currentStanding = -5000, atWarWith = true, isChild = true },
}
local function visible()
    local rows, hidden = {}, false
    for _, f in ipairs(factions) do
        if f.isHeader then hidden = false end
        if not hidden or f.isHeader then rows[#rows + 1] = f end
        if f.isHeader and f.isCollapsed then hidden = true end
    end
    return rows
end
C_Reputation = {
    GetNumFactions = function() return #visible() end,
    GetFactionDataByIndex = function(i) return visible()[i] end,
    ExpandAllFactionHeaders = function() for _, f in ipairs(factions) do f.isCollapsed = false end end,
    CollapseFactionHeader = function(i) visible()[i].isCollapsed = true end,
    -- Like the client: also answers for factions the player never met, with a default reaction.
    GetFactionDataByID = function(id)
        for _, f in ipairs(factions) do if f.factionID == id then return f end end
        return unlistedFactions[id]
    end,
}
completedQuests = { 783, 7, 33 }
C_QuestLog = { GetAllCompletedQuestIDs = function() return completedQuests end,
    GetTitleForQuestID = function(id) return id == 6661 and "Rassemblement des rats" or nil end }
C_SkillInfo = {
    GetNumSkillLines = function() return 1 end,
    GetSkillLineInfo = function() return { skillName = "Forge", skillRank = 75 } end,
    GetSkillLineInfoByID = function(id) return skillsByID[id] end,
}
skillsByID = {}

-- Tooltips: post-call hooks recorded; GameTooltip collects its added lines.
Enum.TooltipDataType = { Unit = 2 }
tooltipHooks = {}
TooltipDataProcessor = { AddTooltipPostCall = function(kind, fn) tooltipHooks[kind] = fn end }
GameTooltip = { lines = {}, unit = "player" }
function GameTooltip:SetOwner() end
function GameTooltip:Show() end
function GameTooltip:Hide() end
function GameTooltip:GetUnit() return "Borin", self.unit end
function GameTooltip:AddLine(text) self.lines[#self.lines + 1] = text end
UISpecialFrames = {}

-- Gestures: place, time, group, emote tokens (a few of the client's EMOTEn_TOKEN), chat sends recorded.
resting, gameHour, inParty = false, 21, false
function IsResting() return resting end
function GetGameTime() return gameHour, 0 end
function GetSubZoneText() return "Le Puits de la forge" end
function UnitInParty() return inParty end
function UnitInRaid() return nil end
function IsInRaid() return false end
function GetNumGroupMembers() return inParty and 2 or 0 end
function GetPlayerInfoByGUID() return "Paladin", "PALADIN", "Humain", "Human", 3, "Aldric" end
LOCALIZED_CLASS_NAMES_MALE = { WARRIOR = "Guerrier", PALADIN = "Paladin", MAGE = "Mage" }
-- The table of scores of a battleground: who is on it stays secret until the match is over.
matchState, scores = 0, {}
Enum.PvPMatchState = { Inactive = 0, Waiting = 1, StartUp = 2, Engaged = 3, PostRound = 4, Complete = 5 }
C_PvP = { GetActiveMatchState = function() return matchState end,
    GetScoreInfo = function(i) local s = scores[i] return s and { name = s.name, classToken = s.class or "WARRIOR", guid = matchState == 5 and s.guid or secretwrap(s.guid) } end }
function GetNumBattlefieldScores() return #scores end
ChatFontNormal = {}
-- No TOAST: missing on Forever, as the 0.4.0 log showed.
local TOKENS = { "WAVE", "BOW", "SALUTE", "SMILE", "BLUSH", "LAUGH", "GRIN", "ROLLEYES", "SHRUG", "THANK", "YW",
    "COMFORT", "PAT", "DANCE", "GLARE", "CALM", "NOD", "AGREE", "SIGH", "NO", "CONFUSED", "CHEER", "KNEEL", "HUG",
    "HAIL", "HELLO", "DRINK", "VICTORY", "BYE", "CLAP", "KISS", "PRAY", "TALKEX", "MOURN", "CRY", "ANGRY", "GASP", "PONDER" }
MAXEMOTEINDEX = #TOKENS
for i, token in ipairs(TOKENS) do
    _G["EMOTE" .. i .. "_TOKEN"] = token
    _G["EMOTE" .. i .. "_CMD1"] = token == "CHEER" and "/acclamer" or "/" .. token:lower() -- one in French
end
chatSent, emotesDone = {}, {}
C_ChatInfo.SendChatMessage = function(text, kind) if (kind == "SAY" or kind == "EMOTE") and refused() then return end chatSent[#chatSent + 1] = { text = text, kind = kind } end
C_ChatInfo.PerformEmote = function(token, target) if refused() then return false end emotesDone[#emotesDone + 1] = { token = token, target = target } return false end

-- Target frame of Forever (Blizzard_UnitFrame/Mainline/TargetFrame.xml) and its name bar.
friendly = true
function UnitIsFriend() return friendly end
leader = false
function UnitIsGroupLeader() return leader end
TargetFrame = CreateFrame("Button", "TargetFrame")
function TargetFrame:GetFrameLevel() return 5 end
TargetFrame.TargetFrameContent = { TargetFrameContentMain = { ReputationColor = CreateFrame("Frame") } }

-- What the probe looks at: gear, weather, maps uncovered, statistics, instances. Health is secret, as documented.
-- gear[slot] = class * 100 + subclass, which also stands for the item's id: 401 is made of cloth, 205 a two-handed mace.
gear = { [15] = 401 }
function GetInventoryItemID(_, slot) return gear[slot] end
C_Item = { GetItemInfo = function(id) return "Item " .. id, "link", 5 end, GetItemInfoInstant = function(id) return id, "x", "x", "x", 1, math.floor(id / 100), id % 100 end }
now = 1000
function GetTime() return now end
function ShowingHelm() return true end
function ShowingCloak() return false end
function GetSheathState() return 1 end
weather = { type = 0, intensity = 0 }
C_Weather = { GetCurrentWeather = function() return weather end }
function UnitHealth() return secretwrap(100) end
function UnitHealthMax() return 200 end
dead = false
function UnitIsDeadOrGhost() return dead end
C_Map.GetFallbackWorldMapID = function() return 947 end
C_Map.GetMapChildrenInfo = function() return { { mapID = 1426, name = "Dun Morogh", mapType = 3 }, { mapID = 1446, name = "Tanaris", mapType = 3 } } end
explored = { [1426] = { {}, {}, {} }, [1446] = { {} } }
Enum.UIMapType = { Zone = 3 }
currentMap, onTaxi = 1426, false
C_Map.GetBestMapForUnit = function() return currentMap end
C_Map.GetMapInfo = function(id) return { name = ({ [1426] = "Dun Morogh", [1446] = "Tanaris", [1455] = "Forgefer", [1454] = "Orgrimmar", [1451] = "Silithus" })[id] or "?", mapType = 3 } end
function UnitOnTaxi() return onTaxi end
C_MapExplorationInfo = { GetExploredMapTextures = function(id) return explored[id] end }
function GetStatisticsCategoryList() return { 130 } end
function GetCategoryNumAchievements() return 1 end
function GetAchievementInfo() return 60, "Total deaths" end
statistics = { [60] = "7", [98] = "94" }
function GetStatistic(id) return statistics[id] or "--" end
function GetNumSavedInstances() return 0 end
function GetSavedInstanceInfo() end
C_EventUtils = { IsEventValid = function(event) return event ~= "BOSS_KILL" end }

-- Options panel: the settings registered, by variable, and the rows of the page.
optionSettings, optionRows, optionPages = {}, {}, {}
local function page(name, parent, frame)
    optionPages[#optionPages + 1] = { name = name, parent = parent, frame = frame, GetID = function() return 7 end }
    return optionPages[#optionPages]
end
Settings = {
    RegisterVerticalLayoutCategory = function(name) return page(name) end,
    RegisterVerticalLayoutSubcategory = function(parent, name) assert(parent.name and name) return page(name, parent) end,
    RegisterCanvasLayoutSubcategory = function(parent, frame, name) assert(parent.name and frame and name) return page(name, parent, frame) end,
    KEYBINDINGS_CATEGORY_ID = 99,
    RegisterAddOnCategory = function(category) optionCategory = category end,
    OpenToCategory = function(id) openedCategory = id end,
    RegisterProxySetting = function(_, variable, kind, name, default, get, set)
        assert(type(default) == kind and type(get()) == kind and type(name) == "string", variable)
        optionSettings[variable] = { name = name, default = default, get = get, set = set }
        return optionSettings[variable]
    end,
    CreateControlTextContainer = function()
        local data = {}
        return { Add = function(_, value, label) data[#data + 1] = { value = value, label = label } end, GetData = function() return data end }
    end,
    CreateSliderOptions = function() return { SetLabelFormatter = function(_, _, format) assert(format(20):find("^20")) end } end,
}
-- A row of a page: what is shown is asked again each time, like the game does.
local function control(row)
    row.shownWhen = {}
    function row:AddShownPredicate(fn) self.shownWhen[#self.shownWhen + 1] = fn end
    function row:shown() for _, fn in ipairs(self.shownWhen) do if not fn() then return false end end return true end
    return row
end
for _, kind in ipairs({ "Checkbox", "Dropdown", "Slider" }) do
    Settings["Create" .. kind] = function(_, setting, options)
        setting.options = options
        setting.row = control({ name = setting.name })
        optionRows[#optionRows + 1] = setting.row
        return setting.row
    end
end
MinimalSliderWithSteppersMixin = { Label = { Right = 2 } }
function CreateSettingsListSectionHeaderInitializer(name) return control({ name = name }) end
function CreateSettingsButtonInitializer(name, text, click) return control({ name = name, text = text, click = click }) end
SettingsPanel = CreateFrame("Frame")
function SettingsPanel:GetLayout() return { AddInitializer = function(_, row) optionRows[#optionRows + 1] = row end } end
function HideUIPanel(f) f:Hide() end

-- Journal: the book's font, the reload it asks for.
local function gameFont(file, height)
    return { GetFontObjectForAlphabet = function(self) return self end, GetFont = function() return file, height, "" end }
end
QuestFont, Fancy16Font = gameFont("Fonts\\FRIZQT__.TTF", 13), gameFont("Fonts\\MORPHEUS.TTF", 16)
Fancy18Font, Fancy22Font = gameFont("Fonts\\MORPHEUS.TTF", 18), gameFont("Fonts\\MORPHEUS.TTF", 22)
function CreateFont(name)
    local read -- NO_FONT: how the client refuses it, which is not known: "error", "silent" or "family"
    _G[name] = { GetFont = function() return read, 12, "" end,
        SetFont = function(_, file) if NO_FONT == "error" then error("invalid font asset " .. file) end read = NO_FONT ~= "silent" and file or nil end }
    return _G[name]
end
function CreateFontFamily(name, members)
    if NO_FONT == "family" then error("no family") end
    for _, m in ipairs(members) do assert(m.alphabet and type(m.file) == "string" and m.height > 0 and type(m.flags) == "string") end
    _G[name] = { members = members }
    return _G[name]
end
C_Texture = { GetAtlasInfo = function() return { width = 810, height = 682 } end }
function ScrollingEdit_OnCursorChanged() end
function ScrollingEdit_OnUpdate() end
SAY, EMOTE, GUILD = "Dire", "Emote", "Guilde"
C_UI = { Reload = function() reloaded = true fire("PLAYER_LOGOUT") end }
YES, StaticPopupDialogs = "Oui", {}
function StaticPopup_Show(name) popup = StaticPopupDialogs[name] end
ERR_NOT_IN_GROUP, ERR_GUILD_PLAYER_NOT_IN_GUILD = "Vous n'êtes pas dans un groupe.", "Vous n'êtes pas dans une guilde."

-- Keys, mouse, menus, Edit Mode.
bindings = {}
function GetBindingKey(name) return bindings[name] end
cursor = { 800, 450 }
function GetCursorPosition() return cursor[1], cursor[2] end
EventRegistry = { RegisterCallback = function(_, event, fn) registered = registered or {} registered[event] = fn end }
MenuUtil = { CreateContextMenu = function(owner, fill)
    menu = { rows = {} }
    fill(owner, { CreateTitle = function(_, text) menu.title = text end, CreateButton = function(_, text, click)
        local row = { text = text, click = click, SetTooltip = function(self, fn) self.tooltip = fn end }
        menu.rows[#menu.rows + 1] = row
        return row
    end })
end }

function ItemTextGetItem() return "The Last Guardian" end
function ItemTextGetText() return ("x"):rep(300) end
function ItemTextGetPage() return 1 end
function ItemTextHasNextPage() return true end
function ItemTextGetCreator() return nil end
function ItemTextGetMaterial() return "Parchment" end
C_TooltipInfo.GetWorldCursor = function() return { type = 6, id = 175725 } end
Minimap = CreateFrame("Frame")
function Minimap:GetWidth() return 140 end
function Minimap:GetCenter() return 100, 100 end
deathBlows = {}
C_DeathRecap = { HasRecapEvents = function() return #deathBlows > 0 end, GetRecapEvents = function() return deathBlows end }
function C_ChatInfo.SendAddonMessageLogged(...)
    local result = C_ChatInfo.SendAddonMessage(...)
    if sent[#sent] then sent[#sent].logged = true end
    return result
end
C_FriendList = { IsIgnored = function(name) return name == "Zed Lefourbe" end }
function CanInspect() return false end
function UnitTokenFromGUID() return nil end
function hooksecurefunc(name, fn) local real = _G[name] _G[name] = function(...) local result = real(...) fn(...) return result end end
inspections = 0
function NotifyInspect() inspections = inspections + 1 end
bags = {}
C_Container = { GetContainerNumSlots = function(bag) return bag == 0 and #bags or 0 end, GetContainerItemID = function(_, slot) return bags[slot] end }
C_Item.GetItemCount = function() return 0 end
-- The tongues of a dwarf, the inn, the mounts, the ruleset, the end of a duel.
languages = { { "Commun", 7 }, { "Nain", 6 } }
function GetDefaultLanguage() return unpack(languages[1]) end
function GetNumLanguages() return #languages end
function GetLanguageByIndex(i) return unpack(languages[i]) end
hearth = "Taverne du Brasseur"
function GetBindLocation() return hearth end
collectedMounts = {}
C_MountJournal = { GetMountIDs = function() return { 6 } end, GetMountInfoByID = function(id)
    return "Bélier", 1, 1, false, collectedMounts[id] ~= nil, 0, false, true, 1, false, collectedMounts[id] ~= nil, id
end }
hardcore = false
C_GameRules.IsHardcoreActive = function() return hardcore end
DUEL_WINNER_KNOCKOUT, DUEL_WINNER_RETREAT = "%1$s a triomphé de %2$s lors d'un duel", "%2$s s'enfuit de son duel contre %1$s"
