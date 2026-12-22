-- Options > AddOns > Forever RP: every setting is read back, and does what it says.
local FRP = FRP_NS
skillsByID = { [164] = { name = "Forge", rank = 60 }, [186] = { name = "Minage", rank = 86 } }
fire("ADDON_LOADED", "ForeverRP")
fire("PLAYER_LOGIN")
fire("PLAYER_ENTERING_WORLD")
runTimers()
assert(optionCategory.name == "Forever RP" and ForeverRPDB.settings == nil, "nothing saved until something is changed")
SlashCmdList.FOREVERRP("options")
assert(openedCategory == 7)
local function option(key) return optionSettings["FOREVERRP_" .. key] end
for variable, setting in pairs(optionSettings) do assert(setting.get() == setting.default, variable) end

-- Status and tone: those of the character, as in the sheet.
local tones = option("tone").options()
assert(#tones == 5 and tones[1].value == "auto" and tones[2].label == "Noble" and #option("status").options() == 3)
option("tone").set("noble")
assert(FRP.identity().tone == "noble" and option("tone").get() == "noble")
option("tone").set("auto")
assert(FRP.identity().tone == nil)

-- The row above the target's name.
fire("PLAYER_TARGET_CHANGED")
assert(ForeverRPRow:IsShown())
option("status").set("hrp")
assert(not ForeverRPRow:IsShown() and not FRP.inCharacter())
option("status").set("rp")
assert(ForeverRPRow:IsShown())
option("row").set(false)
assert(not ForeverRPRow:IsShown() and ForeverRPGestures == nil, "no floating panel in its place")
-- Without the row, an NPC that is the target still gets the panel; without the panel, nothing.
UnitIsUnit = function(a, b) return a == b or a == "npc" and b == "target" end
fire("GOSSIP_SHOW")
assert(ForeverRPGestures:IsShown() and not ForeverRPRow:IsShown())
option("npcPanel").set(false)
fire("GOSSIP_SHOW")
assert(not ForeverRPGestures:IsShown())
option("row").set(true)
fire("GOSSIP_SHOW")
assert(ForeverRPRow:IsShown())

-- The bubble, and how long it stays.
local delay
C_Timer.After = function(seconds) delay = seconds end
local function wave() fire("CHAT_MSG_TEXT_EMOTE", "Aldric Ventegris vous fait signe.", "Aldric Ventegris", "", "", "", "", 0, 0, "", 0, 42, "Player-1-0002") end
option("bubble").set(false)
wave()
assert(ForeverRPBubble == nil and ForeverRPDB.encounters["Player-1-0002"], "still an encounter")
option("bubble").set(true)
option("bubbleTime").set(45)
wave()
assert(ForeverRPBubble:IsShown() and delay == 45)

-- Windows back in their place, sheet opened from the page.
ForeverRPDB.positions.ForeverRPBubble = { "TOP", "TOP", 1, 2 }
for _, row in ipairs(optionRows) do if type(row) == "table" and row.click then row.click() end end
assert(next(ForeverRPDB.positions) == nil and ForeverRPBubble.point[1] == "BOTTOMLEFT" and ForeverRPBubble.point[4] == 40)
assert(ForeverRPSheet:IsShown() and not SettingsPanel:IsShown())

-- Tooltips: one's own, someone else's.
local function tooltip(unit) GameTooltip.lines, GameTooltip.unit = {}, unit tooltipHooks[2](GameTooltip) return #GameTooltip.lines end
assert(tooltip("player") > 0 and tooltip("target") == 1)
option("legendTooltip").set(false)
option("metTooltip").set(false)
assert(tooltip("player") == 0 and tooltip("target") == 0)
assert(#FRP.errors == 0, table.concat(FRP.errors, "\n"))
