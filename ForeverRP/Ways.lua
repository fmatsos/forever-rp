local _, FRP = ...

-- The way one follows within one's class (docs/roadmap.md, 0.6.0): the tree of talents that leads. It tints what one says and does, the
-- journal and the legend. A present state, like the gear worn: no date, and nothing at all when no tree leads or when the client does not
-- answer. The texts are in the packs (Ways.lua) and name neither a talent nor a number.
-- ForeverRPCharDB.way = { chosen = a way, or "none" (options), told = { [way] = true }, new = { way, day } }

local D = FRP.drafting
local LEAST = 10 -- points in the tree, which must also hold half of all those spent

-- By class, in the client's order: { skill line of the tree, way }. From the client's table TraitNodeGroupDisplayInfo.
FRP.WAYS = {
    WARRIOR = { { 26, "arms" }, { 256, "fury" }, { 257, "bulwark" } },
    PALADIN = { { 594, "light" }, { 267, "aegis" }, { 184, "retribution" } },
    HUNTER = { { 50, "beasts" }, { 163, "marksman" }, { 51, "survival" } },
    ROGUE = { { 253, "assassin" }, { 38, "combat" }, { 39, "subtlety" } },
    PRIEST = { { 613, "discipline" }, { 56, "holy" }, { 78, "shadow" } },
    SHAMAN = { { 375, "elements" }, { 373, "enhancement" }, { 374, "waters" } },
    MAGE = { { 237, "arcane" }, { 8, "fire" }, { 6, "frost" } },
    WARLOCK = { { 355, "affliction" }, { 354, "demons" }, { 593, "destruction" } },
    DRUID = { { 574, "balance" }, { 134, "feral" }, { 573, "restoration" } },
}
local function mine()
    local _, class = UnitClass("player")
    return FRP.WAYS[class] or {}
end

---------------------------------------------------------------- What the client says

local trees = {} -- way -> { name, spent }, as last read
local leading    -- the way that leads

-- way -> { name, spent }; nil when the client tells nothing.
local function read()
    local config = C_SpecializationInfo.GetCombatConfigIDForSpecGroup(C_SpecializationInfo.GetActiveSpecGroup())
    local info = config and C_Traits.GetConfigInfo(config)
    if not info then return nil end
    local ways, found = {}, {}
    for _, way in ipairs(mine()) do ways[way[1]] = way[2] end
    for _, tree in ipairs(info.treeIDs) do
        local groups, shown = {}, {}
        for i, group in ipairs(C_Traits.GetGroupDisplayInfoByTreeID(tree)) do
            local way = ways[group.skillLineID]
            groups[i], shown[group.groupID] = group.groupID, way
            if way then found[way] = { name = group.displayName, spent = 0 } end -- one without points may be left out below
        end
        for _, group in ipairs(C_Traits.GetGroupCurrencyInfo(config, groups)) do
            local way, points = shown[group.traitNodeGroupID], group.currencyInfos[1]
            if way and points then
                if FRP.isSecret(points.spent) then return nil end
                found[way].spent = points.spent
            end
        end
    end
    return next(found) and found or nil
end

local function first(found)
    local total, best = 0, nil
    for _, way in ipairs(mine()) do
        local tree = found[way[2]]
        total = total + (tree and tree.spent or 0)
        if tree and (not best or tree.spent > found[best].spent) then best = way[2] end
    end
    -- More than half, or half against two others: two equal trees lead nowhere.
    local spent = best and found[best].spent or 0
    for way, tree in pairs(found) do if way ~= best and tree.spent == spent then return nil end end
    return spent >= LEAST and spent * 2 >= total and best or nil
end

---------------------------------------------------------------- The way, and its texts

-- The one the player imposed, else the one that leads; nil for none.
function FRP.way()
    local chosen = FRP.charTable("way").chosen
    if chosen == "none" then return nil end
    for _, way in ipairs(mine()) do if way[2] == chosen then return chosen end end
    return leading
end
-- kind: legend, note, say, alone, toward.
function FRP.wayTexts(kind)
    local texts, way = FRP.WAY_TEXTS[FRP.lang], FRP.way()
    return texts and way and texts[way][kind] or nil
end
-- What the "Why?" view and the options show: "Holy: 21".
function FRP.waySource()
    local tree = trees[FRP.way() or ""]
    return tree and (FRP.grammar().label or "%s: %s"):format(tree.name, tree.spent) or ""
end
-- { { way, name }, ... } for the options, as the client names them.
function FRP.wayNames()
    local names = {}
    for _, way in ipairs(mine()) do if trees[way[2]] then names[#names + 1] = { way[2], trees[way[2]].name } end end
    return names
end
-- What a witness says of it: an entry like those of the facts (Engine.lua), told beside them.
function FRP.wayEntry(s, hidden)
    local texts = FRP.wayTexts("legend")
    if not texts then return nil end
    return { fact = { group = "way" }, way = true, hidden = hidden, text = FRP.render(FRP.pick(texts, (s.guid or "") .. FRP.way()), s.sex, s.faction) }
end

---------------------------------------------------------------- The journal: a way taken, another one

-- Once for each way. The one followed when the addon first looks is no news, nor is one the player imposes. Another way must have lasted
-- until another day: one may try, or have two sets of talents.
local function follow()
    local state = FRP.charTable("way")
    if not state.told then
        state.told = leading and { [leading] = true } or {}
        return
    end
    if not leading or state.told[leading] then
        state.new = nil
        return
    end
    local kind = next(state.told) and "changed" or "taken"
    if kind == "changed" and not state.chosen then
        if not state.new or state.new.way ~= leading then state.new = { way = leading, day = FRP.today() } end
        if state.new.day == FRP.today() then return end
    end
    state.told[leading], state.new = true, nil
    local texts = FRP.WAY_TEXTS[FRP.lang]
    if state.chosen or not texts or not D.wanted("Deeds") then return end
    local text = D.write(D.any(texts[kind][FRP.tone()]), {}) .. FRP.space() .. D.write(D.any(texts[leading].note), {})
    FRP.addDraft(text, FRP.journalMoment(), { kind = "way", way = leading })
end

local failed
local function look()
    if InCombatLockdown() then return end -- asked again after the fight
    local ok, found = pcall(read)
    if not ok and not failed then
        failed = true
        FRP.log("talents not read: %s", tostring(found))
    end
    if not ok or not found then return end
    local before, spent = leading, 0
    trees, leading = found, first(found)
    for _, tree in pairs(found) do spent = spent + tree.spent end
    if spent > 0 or UnitLevel("player") < 10 then follow() end -- from the first point on, none may be "not told yet": no news either way
    if leading ~= before then FRP.scheduleRefresh() end
end
local ask = FRP.gathered(3, look) -- the client answers late after a login, and tells each point apart
for _, event in ipairs({ "PLAYER_ENTERING_WORLD", "TRAIT_CONFIG_UPDATED", "ACTIVE_TALENT_GROUP_CHANGED", "PLAYER_TALENT_UPDATE", "PLAYER_REGEN_ENABLED" }) do FRP.on(event, ask) end
