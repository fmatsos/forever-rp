-- Options > AddOns > Forever RP: a page per subject; every setting is read back, and does what it says.
local FRP = FRP_NS
skillsByID = { [164] = { name = "Forge", rank = 60 }, [186] = { name = "Minage", rank = 86 } }
fire("ADDON_LOADED", "ForeverRP")
fire("PLAYER_LOGIN")
fire("PLAYER_ENTERING_WORLD")
runTimers()
assert(optionCategory.name == "Forever RP" and ForeverRPDB.settings == nil, "nothing saved until something is changed")
local names = {}
for i, page in ipairs(optionPages) do
    names[i] = page.name
    assert(page.parent == (i > 1 and optionPages[1] or nil))
end
assert(table.concat(names, ", ") == "Forever RP, Identité, Gestes, Phrases, Réponses, Légende, Infobulles, Journal", table.concat(names, ", "))
SlashCmdList.FOREVERRP("options")
assert(openedCategory == 7)
local function option(key) return assert(optionSettings["FOREVERRP_" .. key], key) end
for variable, setting in pairs(optionSettings) do assert(setting.get() == setting.default, variable) end
for _, setting in pairs(optionSettings) do -- a choice by default that the list does not have
    if type(setting.options) == "function" then
        local there = false
        for _, choice in ipairs(setting.options()) do there = there or choice.value == setting.default end
        assert(there, setting.name)
    end
end
local function shown(key) return option(key).row:shown() end

-- Status and tone: those of the character.
local tones = option("tone").options()
assert(#tones == 5 and tones[1].value == "auto" and tones[2].label == "Noble" and #option("status").options() == 3)
option("tone").set("noble")
assert(FRP.identity().tone == "noble" and option("tone").get() == "noble")
option("tone").set("auto")
assert(FRP.identity().tone == nil)

-- A strip above the action bars: over the highest of those that stand on the main one, centred.
fire("PLAYER_TARGET_CHANGED")
local bar = ForeverRPBar
local function point() return ("%s %d %d"):format(bar.point[1], bar.point[4], bar.point[5]) end
assert(bar:IsShown() and point() == "BOTTOM 750 101", point())
StanceBar.rect = { 510, 98, 100, 30 }
fire("PLAYER_TARGET_CHANGED")
assert(point() == "BOTTOM 750 134", point())
MainStatusTrackingBarContainer.rect = { 500, 130, 500, 12 } -- the experience bar on top of them
fire("PLAYER_TARGET_CHANGED")
assert(point() == "BOTTOM 750 148", point())
MainStatusTrackingBarContainer.rect = { 500, -4, 500, 12 }
castBarMoved = false
option("barSide").set("left")
option("barGap").set(20)
assert(point() == "BOTTOMLEFT 500 190", "clear of the cast bar " .. point())
castBarMoved = true
MainActionBar.scale, MultiBarBottomLeft.shown, StanceBar.shown = 0.5, false, false
registered["EditMode.Exit"]()
assert(point() == "BOTTOMLEFT 250 45", "moved and scaled in Edit Mode " .. point())
MainActionBar.shown = false -- a vehicle
fire("PLAYER_TARGET_CHANGED")
assert(point() == "BOTTOM 0 150", point())
MainActionBar.shown, MainActionBar.scale = true, 1

-- Its look.
assert(bar.buttons[1].label.text ~= "" and bar.buttons[1].width > 28 and bar.back.shown and bar.alpha == 1)
option("barLook").set("icons")
option("barSize").set(36)
option("barBack").set(false)
option("barRest").set(40)
assert(bar.buttons[1].label.text == "" and bar.buttons[1].width == 36 and not bar.back.shown and bar.alpha == 0.4)
assert(bar.title.text == "Aldric")
option("gestureTitle").set(false)
assert(bar.title.text == "")

-- Under the mouse: opaque, and nothing changes until it leaves.
bar.mouse = true
bar.buttons[1].scripts.OnEnter(bar.buttons[1])
assert(bar.alpha == 1)
local before = bar.source
local function wave() fire("CHAT_MSG_TEXT_EMOTE", "Aldric Ventegris vous fait signe.", "Aldric Ventegris", "", "", "", "", 0, 0, "", 0, 42, "Player-1-0002") end
wave()
assert(bar.source == before and FRP.currentGestures() == before, "the keys do what is in sight")
bar.scripts.OnUpdate(bar)
assert(bar.source == before)
bar.mouse = false
bar.scripts.OnUpdate(bar)
assert(bar.source == FRP.gestureSources.reply and bar.title.text == "Aldric Ventegris vous fait signe." and bar.alpha == 0.4)
-- The time to answer goes by: back to the target.
runTimers()
assert(bar.source == FRP.gestureSources.target)

-- The time goes by, or someone else waves, while the mouse is on the replies: a click still answers once, then all closes.
for _, during in ipairs({ runTimers, wave }) do
    wave()
    bar.mouse = true
    bar.buttons[1].scripts.OnEnter(bar.buttons[1])
    local old = bar.source
    during()
    assert(bar.source == old and old.reply)
    emotesDone = {}
    bar.buttons[1].scripts.OnClick(bar.buttons[1])
    assert(#emotesDone == 1 and not bar:IsShown())
    ForeverRP_Gesture(1)
    assert(#emotesDone == 1)
    bar.mouse = false
    runTimers()
    assert(bar:IsShown() and bar.source == FRP.gestureSources.target)
end
-- Another target under a resting mouse: the player's doing, shown at once.
bar.mouse, unitName = true, "Brenna"
fire("PLAYER_TARGET_CHANGED")
assert(bar.source.entries[2].preview and bar.source == FRP.gestureSources.target)
bar.mouse, unitName = false, "Aldric"
fire("PLAYER_TARGET_CHANGED")

-- Against the chat: along it, or in a column beside it.
assert(shown("barGap") and not shown("chatSide") and not shown("wheelAt") and not shown("repliesAt"))
option("place").set("chat")
assert(shown("chatSide") and not shown("barGap"))
assert(point() == "BOTTOMLEFT 30 330", point())
option("chatSide").set("bottom")
assert(point() == "TOPLEFT 30 64", point())
option("chatSide").set("right")
assert(point() == "BOTTOMLEFT 454 100" and bar.buttons[2].point[2] == bar.buttons[1].point[2] and bar.buttons[2].point[3] < bar.buttons[1].point[3])

-- A button on the target: a menu; the replies, and an NPC who is not the target, keep a strip.
option("place").set("target")
assert(shown("targetSide") and shown("repliesAt") and shown("barGap") and not shown("chatSide"))
local target = FRP.targetButton
assert(target:IsShown() and not bar:IsShown())
target.scripts.OnClick(target)
assert(menu.title == "Aldric" and #menu.rows == #FRP.gestureSources.target.entries)
chatSent = {}
menu.rows[1].click()
assert(#chatSent == 1)
wave()
assert(bar:IsShown() and target:IsShown() and bar.source.title:find("signe"))
runTimers()
assert(not bar:IsShown())
fire("GOSSIP_SHOW")
assert(bar:IsShown() and bar.source == FRP.gestureSources.npc and target:IsShown())
local isUnit = UnitIsUnit
function UnitIsUnit(a, b) return a == b or a == "npc" and b == "target" end
fire("GOSSIP_SHOW")
assert(not bar:IsShown() and target.source == FRP.gestureSources.npc)
UnitIsUnit = isUnit
fire("GOSSIP_CLOSED")
option("repliesAt").set("chat")
assert(shown("chatSide") and not shown("barGap"))
option("repliesAt").set("bar")
TargetFrame.shown = false -- replaced by another addon
fire("PLAYER_TARGET_CHANGED")
assert(bar:IsShown() and not target:IsShown())
TargetFrame.shown = true

-- The wheel: without a key, the strip; with one, nothing until it is pressed.
option("place").set("wheel")
assert(bar:IsShown() and not target:IsShown() and shown("wheelAt"))
bindings.FOREVERRP_WHEEL = "G"
fire("UPDATE_BINDINGS")
assert(not bar:IsShown())
chatSent = {}
ForeverRP_Wheel(true)
local wheel = ForeverRPWheel
local entries = FRP.gestureSources.target.entries
assert(wheel:IsShown() and wheel.name.text == "Aldric" and #entries == 3)
ForeverRP_Wheel(false)
assert(not wheel:IsShown() and #chatSent == 0, "released without pointing at anything")
local function pointAt(x, y)
    cursor = { 800, 450 }
    ForeverRP_Wheel(true)
    cursor = { 800 + x, 450 + y }
    wheel.scripts.OnUpdate(wheel)
    return wheel.name.text
end
assert(pointAt(0, 90) == entries[1].label and wheel.line.text == entries[1].preview)
ForeverRP_Wheel(false)
assert(#chatSent == 1 and not wheel:IsShown())
assert(pointAt(80, -40) == entries[2].label)
fire("PLAYER_REGEN_DISABLED") -- a fight starts, the key still down
ForeverRP_Wheel(false)
assert(#chatSent == 1 and not wheel:IsShown())
fire("PLAYER_REGEN_ENABLED")
option("wheelOpen").set("press")
assert(pointAt(-80, -40) == FRP.gestureSources.target.entries[3].label)
ForeverRP_Wheel(false)
assert(wheel:IsShown() and #chatSent == 1, "stays open until a click")
wheel.buttons[2].scripts.OnClick()
assert(#chatSent == 2 and not wheel:IsShown())
-- Someone waves: the notice is in the strip, the wheel answers.
wave()
assert(bar:IsShown())
emotesDone = {}
ForeverRP_Wheel(true)
wheel.buttons[1].scripts.OnClick()
assert(emotesDone[1].token == "WAVE" and not bar:IsShown())
ForeverRP_Gesture(1)
assert(#chatSent == 2, "the same key pressed twice says nothing to the target")
runTimers()
ForeverRP_Gesture(1)
ForeverRP_Gesture(9)
assert(#chatSent == 3)
option("place").set("bar")

-- When, and which.
option("status").set("hrp")
assert(not bar:IsShown() and not FRP.inCharacter())
option("status").set("rp")
assert(bar:IsShown())
option("players").set(false)
assert(not bar:IsShown())
UnitIsPlayer = function() return false end
fire("PLAYER_TARGET_CHANGED")
assert(bar:IsShown())
option("npcs").set(false)
assert(not bar:IsShown())
fire("GOSSIP_SHOW")
assert(bar:IsShown())
option("npcPanel").set(false)
assert(not bar:IsShown())
UnitIsPlayer = function() return true end
option("players").set(true)
option("gesture_thanks").set(false)
option("gesture_greet").set(false)
local entry = FRP.gestureSources.target.entries
assert(#entry == 1 and entry[1].label == "Prendre congé")
option("gesture_greet").set(true)
ForeverRPDB.encounters["Player-1-0002"].days = 5
option("gesture_friend").set(false)
assert(FRP.gestureSources.target.entries[1].label == "Saluer", "no reunion wanted: greeted all the same")
option("bubble").set(false)
wave()
assert(FRP.gestureSources.reply == nil and not shown("bubbleTime") and ForeverRPDB.encounters["Player-1-0002"], "still an encounter")
option("bubble").set(true)
option("bubbleTime").set(45)
local delay
local after = C_Timer.After
C_Timer.After = function(seconds) delay = seconds end
wave()
assert(delay == 45)
C_Timer.After = after

-- How much one talks.
local function spoken()
    local count = 0
    for _ = 1, 300 do if (FRP.chooseLine("greet", { name = "Aldric", sex = 2 })):find("«") then count = count + 1 end end
    return count
end
option("speech").set("none")
assert(spoken() == 0)
assert((FRP.chooseLine("present", { name = "Aldric", sex = 2 })):find("«"), "an introduction gives a name")
option("speech").set("few")
local few = spoken()
option("speech").set("many")
assert(few > 0 and few < spoken())

-- The windows: opened from the page, and back in their place.
ForeverRPDB.positions.ForeverRPJournal = { "TOP", "TOP", 1, 2 }
for _, row in ipairs(optionRows) do if row.click then row.click() end end
assert(next(ForeverRPDB.positions) == nil and ForeverRPJournal.point[1] == "CENTER")
assert(ForeverRPSheet:IsShown() and not SettingsPanel:IsShown() and openedCategory == 99)

-- Tooltips: one's own, someone else's.
local function tooltip(unit) GameTooltip.lines, GameTooltip.unit = {}, unit tooltipHooks[2](GameTooltip) return #GameTooltip.lines end
local full = tooltip("player")
assert(full > 0 and tooltip("target") == 1)
option("tooltipFacts").set(0)
assert(tooltip("player") < full)
option("legendTooltip").set(false)
option("metTooltip").set(false)
assert(tooltip("player") == 0 and tooltip("target") == 0)

-- Drafts, one subject at a time.
option("draftsDeaths").set(false)
local function pages() local n = 0 for _, day in ipairs(FRP.journal()) do n = n + #day.entries end return n end
local count = pages()
fire("PLAYER_DEAD")
fire("PLAYER_ALIVE")
assert(pages() == count)
option("draftsDeaths").set(true)
fire("PLAYER_DEAD")
fire("PLAYER_ALIVE")
assert(pages() == count + 1)
option("drafts").set(false)
assert(not shown("draftsDeaths"))
assert(#FRP.errors == 0, table.concat(FRP.errors, "\n"))
