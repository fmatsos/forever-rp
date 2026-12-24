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
FRP.charTable("traits")[1] = "no such"
assert(#FRP.traits() == 0)
FRP.charTable("traits")[1] = "miserly"
FRP.TRAIT_TEXTS.fr = nil
assert(#FRP.traits() == 0 and #FRP.ownTexts("say") == 0)

-- The challenges: ranks of war, as the client counts them, the summit of a craft, which keeps the title of its mastery.
local facts = {}
for _, fact in ipairs(FRP.CATALOG) do facts[fact.id] = fact end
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
-- The rank and the kills told late, after a first look that found none: no news. A rank won since is one.
local function look(rank, kills)
    Enum.PvPRanks = { Rank_1 = 5 }
    function GetPVPLifetimeStats() return kills, rank == 0 and 0 or rank + 4 end
    FRP.refresh()
    return ForeverRPCharDB.facts
end
factions[#factions + 1] = { factionID = 47, name = "Forgefer", reaction = 6, currentStanding = 10000 } -- the client has answered
fire("CHAT_MSG_COMBAT_FACTION_CHANGE")
ForeverRPCharDB.facts, ForeverRPCharDB.lookedFor, ForeverRPCharDB.legendSince = nil, nil, nil
look(0, 0)
local seen = look(10, 5000)
assert(seen.rank_10 and seen.rank_10.since == false)
local killed = 0
for id, known in pairs(seen) do if facts[id] and facts[id].cond.honorKills then killed = killed + 1 assert(known.since == false, id) end end
assert(killed > 0)
assert(look(13, 5000).rank_13.since)
-- Kills were told, no rank yet: the first one, even several at once, is news.
ForeverRPCharDB.facts, ForeverRPCharDB.lookedFor, ForeverRPCharDB.legendSince = nil, nil, nil
look(0, 30)
assert(look(3, 30).rank_3.since)
-- The kills late after the rank, the rank late after the kills: neither is news.
ForeverRPCharDB.facts, ForeverRPCharDB.lookedFor, ForeverRPCharDB.legendSince = nil, nil, nil
look(10, 0)
for id, known in pairs(look(10, 5000)) do if facts[id] and facts[id].cond.honorKills then assert(known.since == false, id) end end
for _, missing in ipairs({ "nil", "secret" }) do
    ForeverRPCharDB.facts, ForeverRPCharDB.lookedFor, ForeverRPCharDB.legendSince = nil, nil, nil
    function GetPVPLifetimeStats() if missing == "secret" then return secretwrap(5000), secretwrap(14) end return 5000, nil end
    FRP.refresh()
    assert(look(10, 5000).rank_10.since == false, missing)
end
-- A summit and a high rank have pages of their own: the others are those of one who learns. Each summit, one rank a day. Nor does a summit make one less kind.
local function pages() local n = 0 for _, day in ipairs(FRP.journal()) do n = n + #day.entries end return n end
ForeverRPCharDB.journal = {}
for kind, text in pairs({ summit = "Au sommet : {craft}.", command = "On me suit.", war = "Contre eux." }) do
    FRP.DRAFTS.fr[kind] = {}
    for _, tone in ipairs(FRP.TONES) do FRP.DRAFTS.fr[kind][tone] = { text } end
end
skillsByID[356], skillsByID[185] = { name = "Pêche", rank = 300 }, { name = "", rank = 300 }
for _, id in ipairs({ "fishing_3", "smith_3", "cooking_3", "rank_10", "rank_14", "rank_3" }) do FRP.onDeed(facts[id]) end
local kinds, told_ = {}, {}
for _, day in ipairs(FRP.journal()) do for _, entry in ipairs(day.entries) do kinds[entry.draft.kind], told_[#told_ + 1] = entry.text, entry.draft.fact end end
assert(table.concat(told_, " ") == "fishing_3 smith_3 rank_10 rank_3", table.concat(told_, " ") .. ": a craft without a name has no page")
assert( kinds.summit:find("Au sommet : Forge.", 1, true) and kinds.command:find("On me suit.", 1, true) and kinds.war:find("Contre eux.", 1, true), kinds.summit)
skillsByID[129] = { name = "Secourisme", rank = 299 }
FRP.refresh()
local good = FRP.legend.good
skillsByID[129].rank = 300
FRP.refresh()
assert(good > 0 and FRP.legend.good == good, FRP.legend.good .. " " .. good)
assert(#FRP.errors == 0, table.concat(FRP.errors, "\n"))
