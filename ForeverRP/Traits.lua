local _, FRP = ...

-- Traits of character (docs/roadmap.md, 0.6.0): two at most, chosen in the options. Each brings its own words, acts and notes, and makes
-- what suits it more frequent. What one has bought in the legacy trees only suggests some: it may be the whole account's. The texts are
-- in the packs (Traits.lua); a language that has none offers none. ForeverRPCharDB.traits = { a trait or nil, another or nil }, by 1 and 2.

FRP.TRAITS = { "gourmand", "diplomat", "traveller", "studious", "cautious", "hardworking", "superstitious", "boastful", "melancholy", "miserly" }

-- The flags of the moment (Generator.lua) that suit each: their pieces and their sentences come more often.
local FAVOURS = {
    gourmand = { "inn", "winterveil", "harvest" }, diplomat = { "city", "group", "known" }, traveller = { "mounted", "outdoors", "woods" },
    studious = { "fullday", "evening" }, cautious = { "night", "grim" }, hardworking = { "morning", "smithing", "mining", "herbs", "fishing" },
    superstitious = { "night", "grim", "hallowsend" }, boastful = { "afterfight", "group" }, melancholy = { "rain", "evening" }, miserly = { "city", "merchant" },
}

-- What each node of the legacy trees says of whoever buys it, by tree. From the client's table TraitNode and the names of its spells:
-- Dedicated Study, Master Chef, Working Overtime, Bountiful Harvest, Performance Bonus; Thrill of Adventure, Frequent Flier, Field
-- Medicine, Field Guide, High Alert; Gourmand, Diplomat.
local LEGACY = {
    [1187] = { [110284] = "studious", [110289] = "gourmand", [110290] = "hardworking", [110291] = "hardworking", [110292] = "hardworking" },
    [1188] = { [110296] = "traveller", [110300] = "traveller", [110303] = "cautious", [110304] = "studious", [110305] = "cautious" },
    [1189] = { [110313] = "gourmand", [110314] = "diplomat" },
}

local function texts() return FRP.TRAIT_TEXTS[FRP.lang] end
-- Those of the character, in order, each once.
function FRP.traits()
    local chosen, known, mine = FRP.charTable("traits"), texts() or {}, {}
    for i = 1, 2 do
        local trait = chosen[i]
        if trait and known[trait] and mine[1] ~= trait then mine[#mine + 1] = trait end
    end
    return mine
end
function FRP.chooseTrait(i, trait) FRP.charTable("traits")[i] = trait end

-- trait -> true for the two that the legacy trees speak for the most; none when the client does not tell.
function FRP.suggestedTraits()
    local ranks, list = {}, {}
    pcall(function()
        for tree, nodes in pairs(LEGACY) do
            local config = C_Traits.GetConfigIDByTreeID(tree)
            for node, trait in pairs(config and nodes or {}) do
                local info = C_Traits.GetNodeInfo(config, node)
                local rank = info and not FRP.isSecret(info.activeRank) and info.activeRank or 0
                if rank > 0 then ranks[trait] = (ranks[trait] or 0) + rank end
            end
        end
    end)
    for _, trait in ipairs(FRP.TRAITS) do if ranks[trait] then list[#list + 1] = trait end end
    table.sort(list, function(a, b) if ranks[a] ~= ranks[b] then return ranks[a] > ranks[b] end return a < b end)
    local suggested = {}
    for i = 1, math.min(2, #list) do suggested[list[i]] = true end
    return suggested
end

-- Does one of the traits like that flag?
function FRP.favours(flag)
    for _, trait in ipairs(FRP.traits()) do
        for _, liked in ipairs(FAVOURS[trait]) do if liked == flag then return true end end
    end
    return false
end

-- What makes one oneself, the way one follows (Ways.lua) and the traits: { { key, texts }, ... }, kind: note, say, alone, toward.
function FRP.ownTexts(kind)
    local own, way = {}, FRP.wayTexts(kind)
    if way then own[1] = { "way", way } end
    for _, trait in ipairs(FRP.traits()) do
        local mine = texts()[trait][kind] -- no toward: a trait has no act of its own toward others
        if mine then own[#own + 1] = { trait, mine } end
    end
    return own
end
