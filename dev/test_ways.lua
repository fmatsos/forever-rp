-- The way one follows within one's class (Ways.lua), from talents as the client's source describes them; with invented texts.
local FRP = FRP_NS
local day_ = "2026-11-21"
function date(format, at) return format == "%Y-%m-%d" and day_ or "2026-12-21 12:00:00" end
local function tones(text) local t = {} for _, tone in ipairs(FRP.TONES) do t[tone] = { text } end return t end
local function act(text) return { text, needs = {}, no = {}, uses = {}, w = 1000 } end
FRP.FRAMES.fr.page = nil -- the texts bare, even told twice
FRP.WAY_TEXTS.fr = { taken = tones("Une voie."), changed = tones("Une autre voie.") }
for _, way in ipairs({ "light", "aegis", "retribution" }) do
    FRP.WAY_TEXTS.fr[way] = { legend = { "{Il|Elle} suit " .. way .. "." }, note = { "Note " .. way .. "." }, say = { { "Dis " .. way .. ".", "Dites " .. way .. "." } },
        alone = { think = { act("pense " .. way) } }, toward = { greet = { act("salue {target} en " .. way:reverse()) }, battle = { act("exhorte {target} en " .. way:reverse()) } } }
end

-- The client: a paladin's three trees; the one without points is left out of the answer.
local spent, asked = {}, true
C_SpecializationInfo = { GetActiveSpecGroup = function() return 1 end, GetCombatConfigIDForSpecGroup = function() return asked and 7 or nil end }
C_Traits = {
    GetConfigInfo = function() return { treeIDs = { 1100 } } end,
    GetGroupDisplayInfoByTreeID = function()
        return { { groupID = 1, skillLineID = 594, displayName = "Sacré" }, { groupID = 2, skillLineID = 267, displayName = "Protection" }, { groupID = 3, skillLineID = 184, displayName = "Vindicte" } }
    end,
    GetGroupCurrencyInfo = function()
        local list = {}
        for group, points in pairs(spent) do list[#list + 1] = { traitNodeGroupID = group, currencyInfos = { { spent = points } } } end
        return list
    end,
}
completedQuests = { 783, 314 }
fire("ADDON_LOADED", "ForeverRP")
fire("PLAYER_LOGIN")
local function talents(light, aegis, retribution)
    spent = { light, aegis, retribution }
    fire("TRAIT_CONFIG_UPDATED")
    runTimers()
    return FRP.way()
end
local function pages()
    local list = {}
    for _, day in ipairs(FRP.journal()) do for _, entry in ipairs(day.entries) do if entry.draft and entry.draft.kind == "way" then list[#list + 1] = entry.text end end end
    return list
end
fire("PLAYER_ENTERING_WORLD", true, false)
runTimers()

-- Ten points, and half of all of them; two equal trees lead nowhere.
assert(talents(9) == nil and talents(10) == "light" and talents(10, 11) == "aegis" and talents(12, 12) == nil and talents(20, 11, 10) == nil and talents(21, 11, 10) == "light")
assert(FRP.waySource() == "Sacré : 21" or FRP.waySource() == "Sacré: 21", FRP.waySource())
-- The client does not answer, or keeps it secret: what was known stays.
asked = false
assert(talents(0, 30) == "light")
asked = true
assert(talents(secretwrap(3), 30) == "light")

-- The journal. What one followed when the addon first looked is no news.
local function fresh() ForeverRPCharDB.way, ForeverRPCharDB.journal = nil, {} end
fresh()
talents(21)
assert(#pages() == 0)
-- Another one is told once it has lasted until another day; back to the first, nothing.
talents(0, 21)
talents(0, 22)
assert(#pages() == 0)
day_ = "2026-11-22"
talents(0, 22)
assert(#pages() == 1 and pages()[1]:find("^Une autre voie%. ?Note aegis%.$"), pages()[1])
talents(21)
day_ = "2026-11-23"
talents(21)
talents(0, 22)
assert(#pages() == 1, "each once")
-- Tried for an afternoon: never told.
talents(0, 0, 21)
talents(0, 22)
day_ = "2026-11-24"
talents(0, 22)
assert(#pages() == 1 and not ForeverRPCharDB.way.new)
-- No way at first: the first one is told at once.
fresh()
talents(3)
talents(10)
assert(#pages() == 1 and pages()[1]:find("^Une voie%. ?Note light%.$"), pages()[1])

-- The client knows the trees before the points: zeros are no answer. One followed all along is no news, and a change waiting for its day stays so.
fresh()
talents(0, 0, 0)
talents(31)
assert(#pages() == 0, pages()[1])
talents(0, 31)
day_ = "2026-11-25"
talents(0, 0, 0)
talents(0, 31)
assert(#pages() == 1 and pages()[1]:find("^Une autre voie"), pages()[1])
-- All points taken back: no way until they are spent again.
assert(talents(0, 0, 0) == nil)
-- Known before the first talent, ten points spent at once: that one is news.
local level = playerLevel
playerLevel = 8
fresh()
talents(0, 0, 0)
playerLevel = 20
talents(11)
assert(#pages() == 1 and pages()[1]:find("^Une voie"), pages()[1])
playerLevel = level
fresh()
talents(10)

-- The legend: beside the facts, and hidden like them.
FRP.refresh()
local function inTooltip() for _, line in ipairs(FRP.tooltipLines()) do if line[1] == "Il suit light." then return true end end return false end
assert(FRP.legend.way.text == "Il suit light." and inTooltip())
for _, entry in ipairs(FRP.legend.all) do assert(entry.fact.group ~= "way") end
SlashCmdList.FOREVERRP("")
assert(ForeverRPSheet:IsShown())
FRP.setHidden("way", true)
assert(FRP.legend.way.hidden and not inTooltip())
FRP.setHidden("way", false)

-- What one says and does.
local function heard(gesture, target)
    local all = {}
    for _ = 1, 600 do all[#all + 1] = (FRP.generate(gesture, FRP.situation(gesture, target))) end
    return table.concat(all, "\n")
end
ForeverRPDB.settings = { speech = "many" }
ForeverRPCharDB.identity = ForeverRPCharDB.identity or {}
FRP.identity().tone = "rough"
local someone = { name = "Aldric", sex = 2, race = "Human", class = "MAGE", guid = "Player-1-0002" }
assert(heard("greet", someone):find("Dis light.", 1, true))
FRP.identity().tone = "noble"
assert(heard("greet", someone):find("Dites light.", 1, true) and not heard("toast", someone):find("Dites light.", 1, true))
assert(heard("think", FRP.NOBODY):find("pense light", 1, true) and not heard("rest", FRP.NOBODY):find("light", 1, true))

assert(heard("greet", someone):find("salue {target} en thgil", 1, true) and heard("friend", someone):find("salue {target} en thgil", 1, true))
assert(heard("battle", someone):find("exhorte {target} en thgil", 1, true) and not heard("farewell", someone):find("en thgil", 1, true))
assert(not heard("think", FRP.NOBODY):find("{target}", 1, true))

-- The option: imposed, silenced, given back; an imposed way makes no page.
local setting = optionSettings.FOREVERRP_way
assert(setting.row:shown())
local choices = {}
for i, choice in ipairs(setting.options()) do choices[i] = choice.value .. "=" .. choice.label end
assert(#choices == 5 and choices[2] == "light=Sacré" and choices[4] == "retribution=Vindicte", table.concat(choices, ", "))
setting.set("retribution")
runTimers()
assert(FRP.way() == "retribution" and FRP.legend.way.text == "Il suit retribution.")
local before = #pages()
talents(0, 30)
day_ = "2026-11-25"
talents(0, 30)
setting.set("auto")
talents(0, 30)
assert(FRP.way() == "aegis" and #pages() == before)
setting.set("none")
runTimers()
assert(FRP.way() == nil and FRP.legend.way == nil and not FRP.wayTexts("note"))
setting.set("auto")
-- A language without these texts.
FRP.WAY_TEXTS.fr = nil
FRP.refresh()
assert(FRP.legend.way == nil and not FRP.wayTexts("say"))
heard("greet", someone)
assert(#FRP.errors == 0, table.concat(FRP.errors, "\n"))
