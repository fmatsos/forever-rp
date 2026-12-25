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
assert(table.concat(names, ", ") == "Forever RP, Identité, Gestes, Phrases, Mouvements, Réponses, Légende, Joueurs rencontrés, Infobulles, Journal", table.concat(names, ", "))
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
local function at() return bar.point[4], bar.point[5] end
local function middle(x) return { x } end -- to be centred there, whatever the width
local function moved(left, bottom, why)
    fire("PLAYER_TARGET_CHANGED")
    if type(left) == "table" then left = left[1] - bar.width / 2 end
    local x, y = at()
    assert(bar:IsShown() and math.abs(x - left) < 1 and math.abs(y - bottom) < 1, ("%s: %.1f %.1f"):format(why, x, y))
end
moved(middle(750), 101, "on the second bar")
StanceBar.rect = { 510, 98, 200, 30 }
moved(middle(750), 134, "a storey higher")
MainStatusTrackingBarContainer.rect = { 500, 130, 500, 12 }
moved(middle(750), 148, "the experience bar on top")
MultiBar5 = CreateFrame("Frame")
MultiBar5.rect = { 500, 145, 500, 30 }
moved(middle(750), 181, "one more bar, put there in Edit Mode")
MultiBar5.shown, MainStatusTrackingBarContainer.rect = false, { 500, -4, 500, 12 }
castBarMoved = false
option("barSide").set("left")
option("barGap").set(20)
moved(500, 190, "clear of the cast bar")
MainActionBar.rect, MultiBarBottomLeft.shown, StanceBar.shown = { 100, 10, 200, 40 }, false, false
ChatFrame1.rect = { 1000, 100, 400, 200 }
moved(100, 70, "far from the cast bar")
MainActionBar.rect, MultiBar5.shown, MultiBar5.rect = { 700, 10, 200, 40 }, true, { 700, 130, 200, 30 }
ChatFrame1.rect = { 1300, 100, 200, 200 }
moved(700, 180, "a bar in the way of the place above the cast bar")
MultiBar5.shown = false
castBarMoved = true
MainActionBar.rect, MainActionBar.scale = { 500, 10, 500, 40 }, 0.5
registered["EditMode.Exit"]()
moved(250, 45, "moved and scaled in Edit Mode")
MainActionBar.shown = false -- a vehicle
moved(0, 150, "no bar at all")
assert(bar.point[1] == "BOTTOM")
-- As Forever lays it out on a small screen: the main bar opens a row centred on the screen, the chat is right above it.
MainActionBar.shown, MainActionBar.scale, MainActionBar.rect = true, 1, { 150, 4, 450, 40 }
function MainActionBar:IsInDefaultPosition() return true end
MicroMenuContainer = CreateFrame("Frame")
MicroMenuContainer.rect, ChatFrame1.rect, UIParent.width = { 610, 4, 400, 40 }, { 35, 145, 430, 170 }, 1365
option("barSide").set("center")
option("barGap").set(6)
moved(middle(682.5), 50, "in the middle of the row")
MultiBarBottomLeft.shown, MultiBarBottomLeft.rect = true, { 150, 72, 450, 40 }
moved(middle(682.5), bar.width / 2 > 82.5 and 118 or 50, "on the second bar, if it reaches it")
option("barSide").set("left")
moved(489, 118, "beside the chat, not on it")
ChatFrame1.rect = { 900, 120, 430, 170 } -- the chat on the right: beside it on the left
option("barSide").set("right")
moved({ 900 - bar.width / 2 }, 118, "on the left of the chat")
option("barSide").set("center")
MainActionBar.IsInDefaultPosition, MicroMenuContainer.shown, UIParent.width = nil, false, 1600
MainActionBar.rect, MultiBarBottomLeft.rect, ChatFrame1.rect = { 500, 10, 500, 40 }, { 500, 55, 500, 40 }, { 30, 100, 400, 200 }
fire("PLAYER_TARGET_CHANGED")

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
-- A click on the replies, someone else waves at once: the second click of a double click does not answer them.
wave()
bar.buttons[1].scripts.OnClick(bar.buttons[1])
wave()
assert(not bar:IsShown() and FRP.currentGestures() == nil)
runTimers()
assert(bar:IsShown())
-- Two answers in the same second: each has its own.
local waiting = {}
local later = C_Timer.After
C_Timer.After = function(_, fn) waiting[#waiting + 1] = fn end
FRP.playGesture({ reply = true }, { click = function() end })
FRP.playGesture({ reply = true }, { click = function() end })
waiting[1]()
assert(FRP.hasAnswered())
waiting[2]()
assert(not FRP.hasAnswered())
C_Timer.After = later
runTimers()
-- The mouse on the replies to one, another waves, then another target or none: the second one's never come under the mouse.
local function brenna() fire("CHAT_MSG_TEXT_EMOTE", "Brenna Clairval vous fait signe.", "Brenna Clairval", "", "", "", "", 0, 0, "", 0, 43, "Player-1-0007") end
wave()
bar.mouse = true
local first = bar.source
brenna()
fire("PLAYER_TARGET_CHANGED")
assert(bar.source == first and first.reply and FRP.gestureSources.reply ~= first)
bar.buttons[1].scripts.OnClick(bar.buttons[1])
assert(emotesDone[#emotesDone].target == "Aldric Ventegris" and FRP.gestureSources.reply.title:find("Brenna"), "hers still waits")
bar.mouse = false
runTimers()
fire("PLAYER_TARGET_CHANGED")
bar.mouse = true
brenna()
local there = UnitExists
function UnitExists() return false end
fire("PLAYER_TARGET_CHANGED")
assert(not bar.source.reply)
UnitExists, bar.mouse = there, false
runTimers()
-- A fight starts with the mouse on the bar.
fire("PLAYER_TARGET_CHANGED")
bar.mouse = true
fire("PLAYER_REGEN_DISABLED")
assert(not bar:IsShown())
bar.mouse = false
fire("PLAYER_REGEN_ENABLED")
assert(bar:IsShown())
-- Another target under a resting mouse: the player's doing, shown at once, tooltip included, even before a reply that waits.
bar.mouse, bar.buttons[1].mouse, unitName = true, true, "Brenna"
wave()
GameTooltip.lines = {}
fire("PLAYER_TARGET_CHANGED")
assert(bar.source == FRP.gestureSources.target and bar.source.title == "Brenna")
assert(GameTooltip.lines[2] == bar.source.entries[1].preview, "the line that will be said")
bar.buttons[1].mouse = false
-- The replies end under the mouse and there is no target: the strip stays until it leaves.
local exists = UnitExists
function UnitExists() return false end
bar.mouse, moving = false, true -- on the way: what one does alone does not come after it
fire("PLAYER_TARGET_CHANGED")
assert(bar.source.reply)
bar.mouse = true
runTimers()
assert(bar:IsShown() and FRP.gestureSources.reply == nil)
bar.mouse = false
bar.scripts.OnUpdate(bar)
assert(not bar:IsShown())
UnitExists, unitName, moving = exists, "Aldric", false
-- A client that keeps the unit secret: nobody rather than the last one.
fire("PLAYER_TARGET_CHANGED")
assert(bar:IsShown() and FRP.gestureSources.target)
local isFriend = UnitIsFriend
function UnitIsFriend() error("secret") end
fire("PLAYER_TARGET_CHANGED")
assert(FRP.gestureSources.target == nil and not bar:IsShown() and FRP.currentGestures() == nil)
assert(#FRP.errors == 1 and FRP.errors[1]:find("^gestures: .*secret"), table.concat(FRP.errors, "\n")) -- that one, and no other before it
UnitIsFriend, FRP.errors = isFriend, {}
fire("PLAYER_TARGET_CHANGED")

-- Against the chat: along it, or in a column beside it.
assert(shown("barGap") and not shown("chatSide") and not shown("wheelAt") and not shown("repliesAt"))
option("place").set("chat")
assert(shown("chatSide") and not shown("barGap"))
moved(30, 330, "above the tabs")
option("chatSide").set("bottom")
moved(30, 64 - bar.height, "below the line one types in")
MultiBarLeft = CreateFrame("Frame")
MultiBarLeft.rect = { 30, 10, 300, 40 }
moved(30, 330, "no room there: the game's bars")
MultiBarLeft.shown = false
ChatFrame1.rect = { 30, 690, 400, 200 }
option("chatSide").set("top")
moved(30, 654 - bar.height, "no room above: below")
ChatFrame1.rect = { 1190, 100, 400, 200 }
option("chatSide").set("right")
moved({ 1190 - bar.width / 2 }, 100, "no room on the right: on the left")
ChatFrame1.rect = { 30, 100, 400, 200 }
option("chatSide").set("right")
moved(454, 100, "beside it")
assert(bar.buttons[2].point[2] == bar.buttons[1].point[2] and bar.buttons[2].point[3] < bar.buttons[1].point[3])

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
option("scenes").set(false) -- three gestures, whose directions are known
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
assert(pointAt(0, 90) == entries[1].label and wheel.line.text:find(entries[1].preview, 1, true) == 1
    and wheel.line.text:find(FRP.emoteLabel(entries[1].move), 1, true), "the line, and the movement")
ForeverRP_Wheel(false)
assert(#chatSent == 1 and not wheel:IsShown())
assert(pointAt(80, -40) == entries[2].label)
unitName = "Brenna"
fire("PLAYER_TARGET_CHANGED")
assert(not wheel:IsShown(), "its gestures were for someone else")
unitName = "Aldric"
fire("PLAYER_TARGET_CHANGED")
-- In the middle of the screen, the mouse elsewhere: pointing starts from where the mouse is.
option("wheelAt").set("center")
cursor = { 100, 100 }
ForeverRP_Wheel(true)
wheel.scripts.OnUpdate(wheel)
assert(wheel.name.text == "Aldric" and wheel.point[4] == 800)
ForeverRP_Wheel(false)
assert(#chatSent == 1)
option("wheelAt").set("mouse")
-- Near a corner, the wheel stays whole; many gestures make it wider.
cursor = { 5, 5 }
ForeverRP_Wheel(true)
assert(wheel.point[4] == wheel.width / 2 and wheel.point[5] == wheel.height / 2 + 70)
wheel.scripts.OnUpdate(wheel)
assert(wheel.name.text == "Aldric", "pointing starts from the mouse")
ForeverRP_Wheel(false)
local few, many = wheel.width, {}
for i = 1, 20 do many[i] = { label = "g" .. i, icon = 1, click = function() end } end
local usual = FRP.gestureSources.target
FRP.gestureSources.target = { title = "Aldric", entries = many, atTarget = true }
ForeverRP_Wheel(true)
assert(wheel.width > few and wheel.width - 38 > 20 * 38 / math.pi)
ForeverRP_Wheel(false)
FRP.gestureSources.target, cursor = usual, { 800, 450 }
-- An NPC who talks without being the target is not in the wheel alone.
fire("GOSSIP_SHOW")
assert(bar:IsShown() and bar.source == FRP.gestureSources.npc)
fire("GOSSIP_CLOSED")
assert(not bar:IsShown())
assert(pointAt(80, -40) == entries[2].label)
fire("PLAYER_REGEN_DISABLED") -- a fight starts, the key still down
ForeverRP_Wheel(false)
assert(#chatSent == 1 and not wheel:IsShown())
fire("PLAYER_REGEN_ENABLED")
option("wheelOpen").set("press")
assert(pointAt(-80, -40) == FRP.gestureSources.target.entries[3].label)
ForeverRP_Wheel(false)
assert(wheel:IsShown() and #chatSent == 1, "stays open until a click")
ForeverRP_Wheel(true)
option("wheelAt").set("center")
cursor = { 800, 550 }
ForeverRP_Wheel(true)
wheel.scripts.OnUpdate(wheel)
assert(wheel.name.text == FRP.gestureSources.target.entries[1].label, "the mouse is on the first one, at the top")
option("wheelAt").set("mouse")
wheel.buttons[2].scripts.OnClick()
assert(#chatSent == 2 and not wheel:IsShown())
-- Someone waves: the notice is in the strip, the wheel answers.
wave()
assert(bar:IsShown())
emotesDone = {}
ForeverRP_Wheel(true)
wheel.buttons[1].scripts.OnClick()
assert(emotesDone[1].token == "WAVE" and not bar:IsShown())
local told = #printed
ForeverRP_Wheel(true)
assert(#printed == told, "a gesture is possible, only not yet")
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
ForeverRPCharDB.encounters["Player-1-0002"].days = 5
option("gesture_friend").set(false)
assert(FRP.gestureSources.target.entries[1].label == "Saluer", "no reunion wanted: greeted all the same")
option("bubble").set(false)
wave()
assert(FRP.gestureSources.reply == nil and not shown("bubbleTime") and ForeverRPCharDB.encounters["Player-1-0002"], "still an encounter")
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
    for _ = 1, 120 do if (FRP.chooseLine("greet", { name = "Aldric", sex = 2 })):find("«") then count = count + 1 end end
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
ForeverRPCharDB.encounters[UnitGUID("target")].note = "Chante faux."
assert(tooltip("target") == 2 and GameTooltip.lines[2] == "Chante faux.", "what one thinks of them")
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
-- The players met: looked for by name or place, accents or not, the latest first; all forgotten at the second click.
do
    local people = FRP.optionPages.people
    ForeverRPCharDB.encounters = {
        ["Player-1-0101"] = { first = 1, last = time() - 3 * 86400, days = 4, name = "Élise Ventegris", zone = "Loch Modan", firstZone = "Durotar", class = "MAGE", dungeon = { at = 5, place = "Les Mortemines" } },
        ["Player-1-0102"] = { first = 1, last = time(), days = 1, name = "Brenna Clairval", zone = "Tanaris" },
        ["Player-1-0103"] = { first = 1, last = time() - 86400, days = 1, name = "Aldric" }, -- no place known
    }
    people:Show()
    people.scripts.OnShow()
    local c = people.controls
    local function look(query) c.search:SetText(query) c.search.hooks.OnTextChanged()
        local out = {}
        for _, b in ipairs(c.rows) do if b:IsShown() then out[#out + 1] = b.label.text end end
        return #out > 0 and table.concat(out, "\n") or c.none.text
    end
    local all = look("")
    assert(all:find("^Brenna Clairval\n") and all:find("Aldric", 1, true) < all:find("Élise Ventegris - Mage", 1, true), all)
    assert(c.count.text:find("^Affichés : 3 sur 3 %- cliquez"))
    assert(look("elise"):find("^Élise") and c.count.text:find("^Affichés : 1 sur 3") and look("LOCH vent"):find("^Élise") and look("tanaris"):find("^Brenna"))
    for _, query in ipairs({ "mage", "durotar", "mortemines", "donjon" }) do assert(look(query):find("^Élise") and c.count.text:find("^Affichés : 1 sur 3"), query) end
    assert(look("Zanji") == FRP.L.PEOPLE_NOT_FOUND)
    -- A card: rated by halves of a star, written about; kept, looked for and shown in the tooltip.
    look("")
    c.rows[3].scripts.OnClick(c.rows[3])
    local elise = ForeverRPCharDB.encounters["Player-1-0101"]
    assert(c.card:IsShown() and not c.forget:IsShown() and c.about.text:find("^Élise") and c.rated.text == "aucune évaluation" and c.note.text == "")
    c.rating.halves[7].scripts.OnClick()
    assert(elise.rating == 3.5 and c.rated.text == "3.5/5" and c.rating.full[4]:IsShown() and c.rating.full[4].width == 13 and not c.rating.full[5]:IsShown())
    c.rating.halves[10].scripts.OnClick()
    assert(elise.rating == 5)
    c.rating.halves[10].scripts.OnClick()
    assert(elise.rating == nil and c.rated.text == "aucune évaluation", "the same again")
    c.rating.halves[1].scripts.OnClick()
    c.note:SetText("  Soigneuse |patiente.\nÀ revoir. ")
    c.back.scripts.OnClick()
    assert(elise.rating == 0.5 and elise.note == "Soigneuse patiente.\nÀ revoir." and not c.card:IsShown() and c.forget:IsShown())
    assert(look("patiente"):find("0.5/5 - Soigneuse", 1, true) and FRP.opinionLine(elise):find("0.5/5 - Soigneuse", 1, true))
    c.rows[1].scripts.OnClick(c.rows[1])
    c.note:SetText("")
    people.scripts.OnHide() -- the options closed on the card
    assert(elise.note == nil and elise.rating == 0.5)
    people.scripts.OnShow()
    look("")
    -- No more than thirty at a time, all counted.
    for i = 1, 40 do ForeverRPCharDB.encounters["Player-4-" .. i] = { first = 1, last = 1, days = 1, name = "Foule" } end
    look("")
    assert(c.count.text:find("^Affichés : 30 sur 43") and c.rows[30]:IsShown() and #c.rows == 30)
    for i = 1, 40 do ForeverRPCharDB.encounters["Player-4-" .. i] = nil end
    look("")
    assert(not c.rows[4]:IsShown())
    -- One forgotten alone, rated or not, at the second click; asked again on the next card.
    c.rows[3].scripts.OnClick(c.rows[3])
    c.forgetOne.scripts.OnClick()
    c.back.scripts.OnClick()
    c.rows[3].scripts.OnClick(c.rows[3])
    assert(c.forgetOne.text == "Oublier ce joueur" and elise.rating)
    c.note:SetText("Encore là ?")
    c.forgetOne.scripts.OnClick()
    assert(c.forgetOne.text == FRP.L.JOURNAL_SURE and ForeverRPCharDB.encounters["Player-1-0101"] == elise)
    c.forgetOne.scripts.OnClick()
    assert(ForeverRPCharDB.encounters["Player-1-0101"] == nil and not c.card:IsShown() and c.count.text:find("^Affichés : 2 sur 2") and not look(""):find("Élise"))
    ForeverRPCharDB.encounters["Player-1-0101"] = elise
    look("")
    -- How long they are kept: from one choice to the next, nobody lost on the way.
    assert(c.keep.keepMet.text == "Garder les rencontres : 60 jours  >" and c.keep.keepGrouped.text == "Garder les coéquipiers : 365 jours  >")
    c.keep.keepGrouped.scripts.OnClick()
    assert(FRP.setting("keepGrouped") == 0 and c.keep.keepGrouped.text == "Garder les coéquipiers : toujours  >" and FRP.setting("keepMet") == 60)
    c.keep.keepGrouped.scripts.OnClick()
    assert(FRP.setting("keepGrouped") == 30 and c.count.text:find("sur 3"))
    c.forget.scripts.OnClick()
    assert(c.forget.text == FRP.L.JOURNAL_SURE and next(ForeverRPCharDB.encounters), "asked first")
    look("")
    c.forget.scripts.OnClick()
    assert(next(ForeverRPCharDB.encounters), "something else done in between: asked again")
    c.forget.scripts.OnClick()
    assert(next(ForeverRPCharDB.encounters) == nil and c.none.text == FRP.L.PEOPLE_NONE and c.none:IsShown() and not c.rows[1]:IsShown() and c.forget.enabled == false)
    assert(FRP.isStranger("Player-1-0101") and FRP.encounterLine("Player-1-0101", 2) == nil)
    people:Hide()
end
assert(#FRP.errors == 0, table.concat(FRP.errors, "\n"))
-- The page of the legend opens in combat too, with what is known.
InCombatLockdown = function() return true end
local page = FRP.optionPages.legend
page:Show()
page.scripts.OnShow()
assert(#page.list.rows == #FRP.legend.all and #page.list.rows > 0)
