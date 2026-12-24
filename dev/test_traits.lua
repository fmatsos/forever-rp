-- Traits of character (Traits.lua) and the challenges of the legacy told since (Deeds.lua, edition 6); with invented texts.
local FRP = FRP_NS
math.randomseed(3)
local TEXTS = {}
for _, trait in ipairs(FRP.TRAITS) do
    TEXTS[trait] = { label = "Le " .. trait, note = { "Note " .. trait .. "." }, say = { { "Dis " .. trait .. ".", "Dites " .. trait .. "." } },
        alone = { rest = { { "fait le " .. trait, needs = {}, no = {}, uses = {}, w = 1000 } } } }
end
FRP.TRAIT_TEXTS.fr = TEXTS
fire("ADDON_LOADED", "ForeverRP")
fire("PLAYER_LOGIN")
completedQuests = { 783 }

-- Chosen in the options; the same twice is one.
local one, two = optionSettings.FOREVERRP_trait1, optionSettings.FOREVERRP_trait2
assert(#FRP.traits() == 0 and one.get() == "none" and #one.options() == 11)
one.set("gourmand")
two.set("gourmand")
assert(#FRP.traits() == 1 and FRP.favours("inn") and not FRP.favours("rain"))
two.set("melancholy")
assert(table.concat(FRP.traits(), " ") == "gourmand melancholy" and FRP.favours("rain") and #FRP.ownTexts("note") == 2)

-- What the legacy suggests: the two trees of thought with the most ranks; nothing from a client that does not tell. It never chooses.
assert(next(FRP.suggestedTraits()) == nil)
local ranks = { [110296] = 5, [110300] = 1, [110314] = 5, [110289] = 2, [110298] = 1 }
C_Traits = { GetConfigIDByTreeID = function(tree) return tree end, GetNodeInfo = function(_, node) return { activeRank = ranks[node] or 0 } end }
local suggested = FRP.suggestedTraits()
assert(suggested.traveller and suggested.diplomat and not suggested.gourmand)
local labels = {}
for _, choice in ipairs(one.options()) do labels[choice.value] = choice.label end
assert(labels.diplomat == FRP.L.TRAIT_SUGGESTED:format("Le diplomat") and labels.gourmand == "Le gourmand")
assert(table.concat(FRP.traits(), " ") == "gourmand melancholy")
C_Traits = nil

-- What one says and does.
ForeverRPDB.settings = { speech = "many" }
FRP.identity().tone = "noble"
local someone = { name = "Aldric", sex = 2, race = "Human", class = "MAGE", guid = "Player-1-0002" }
local function heard(gesture, target)
    local all = {}
    for _ = 1, 800 do all[#all + 1] = (FRP.generate(gesture, FRP.situation(gesture, target))) end
    return table.concat(all, "\n")
end
local greetings = heard("greet", someone)
assert(greetings:find("Dites gourmand.", 1, true) and greetings:find("Dites melancholy.", 1, true) and not greetings:find("miserly"))
assert(heard("rest", FRP.NOBODY):find("fait le gourmand", 1, true) and not heard("look", FRP.NOBODY):find("fait le", 1, true))
-- A page of the journal: each trait once a day at most.
local pages = 0
for _ = 1, 60 do FRP.draft("travel", { place = "Tanaris" }) end
for _, day in ipairs(FRP.journal()) do for _, entry in ipairs(day.entries) do if entry.text:find("Note gourmand.", 1, true) then pages = pages + 1 end end end
assert(pages == 1, pages)
one.set("none")
two.set("none")
assert(#FRP.traits() == 0 and not heard("greet", someone):find("gourmand"))
-- A trait saved that this version does not know, a language without these texts.
FRP.chooseTrait(1, "no such")
assert(#FRP.traits() == 0)
FRP.chooseTrait(1, "miserly")
FRP.TRAIT_TEXTS.fr = nil
assert(#FRP.traits() == 0 and #FRP.ownTexts("say") == 0)

-- The challenges: ranks of war, as the client counts them, the summit of a craft, which keeps the title of its mastery.
local facts = {}
for _, fact in ipairs(FRP.CATALOG) do facts[fact.id] = fact end
if facts.rank_3 then
    playerLevel = 60
    Enum.PvPRanks = { Rank_1 = 5 }
    local function told(id) FRP.refresh() for _, entry in ipairs(FRP.legend.all) do if entry.fact.id == id then return entry end end end
    local top = 0
    function GetPVPLifetimeStats() return 0, top end
    assert(not told("rank_3") and FRP.lastSnapshot.rank == 0)
    top = 6
    assert(not told("rank_3") and FRP.lastSnapshot.rank == 2)
    top = 7
    assert(told("rank_3"))
    top = 18
    assert(told("rank_14") and not told("rank_13") and not told("rank_3") and FRP.lastSnapshot.rank == 14)
    _G["PVP_RANK_18_1"] = "Grand maréchal"
    assert(FRP.source(facts.rank_14, FRP.lastSnapshot) == "Grand maréchal")
    Enum.PvPRanks = nil
    assert(not told("rank_14"), "a client that counts otherwise")
    skillsByID[164] = { name = "Forge", rank = 299 }
    assert(told("smith_2") and not told("smith_3"))
    skillsByID[164].rank = 300
    assert(told("smith_3") and not told("smith_2") and told("smith_3").epithet == FRP.render(FRP.tr(facts.smith_2.epithet), 2, "Alliance"))
end
assert(#FRP.errors == 0, table.concat(FRP.errors, "\n"))
