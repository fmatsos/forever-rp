local _, FRP = ...

-- The turns of a life, for the journal (docs/design.md 14): a hearth, a first mount, a duel; and what only Hardcore brings, the last
-- page, the death of someone one knew, a duel to the death. The texts are in the packs (Turns.lua) and told by Drafts.lua.

-- One life only: whoever dies there never comes back, but in another ruleset.
function FRP.hardcore() return C_GameRules.IsHardcoreActive ~= nil and C_GameRules.IsHardcoreActive() == true end

---------------------------------------------------------------- The inn one calls home

-- Each inn once: ForeverRPCharDB.hearths[its name] = true.
FRP.on("HEARTHSTONE_BOUND", function()
    C_Timer.After(1, function() -- the client gives the name a moment later
        local place, hearths = FRP.filled(FRP.placeName(FRP.plain(GetBindLocation()))), FRP.charTable("hearths")
        if not place or hearths[place] then return end
        hearths[place] = true
        FRP.draft("hearth", { place = place }, nil, { place = place })
    end)
end)

---------------------------------------------------------------- The first ride

-- ForeverRPCharDB.rode: true once told, or for whoever could ride before the addon looked; collected mounts are those of the whole
-- account, so what counts is to be in the saddle.
local RIDING, LOOK_AFTER = 762, 10
local function rides()
    if IsMounted() then return true end
    local skill = C_SkillInfo.GetSkillLineInfoByID(RIDING)
    if skill and (skill.rank or 0) > 0 then return true end
    for _, id in ipairs(C_MountJournal and C_MountJournal.GetMountIDs() or {}) do
        local _, _, _, _, usable, _, _, _, _, _, collected = C_MountJournal.GetMountInfoByID(id)
        if usable and collected then return true end
    end
    return false
end
FRP.on("PLAYER_ENTERING_WORLD", function()
    C_Timer.After(LOOK_AFTER, function()
        if ForeverRPCharDB.rode == nil then ForeverRPCharDB.rode = rides() end
    end)
end)
FRP.on("PLAYER_MOUNT_DISPLAY_CHANGED", function()
    if ForeverRPCharDB.rode ~= false or not IsMounted() or UnitOnTaxi("player") then return end
    ForeverRPCharDB.rode = true
    FRP.draft("mount", {})
end)

---------------------------------------------------------------- Duels

-- The client only tells the end of a duel in a sentence, "%1$s has defeated %2$s in a duel": the first is the winner, the second the
-- loser, in any order. One looks for oneself in it, which leaves the other's name. What the client adds around a name, "|3-4(name)" to
-- decline it (Russian), "name|1a;b;" for a particle (Korean), may have been worked out or not.
local function first(name) return name:match("^(%S+)") or name end
local function escaped(text) return (text:gsub("[%^%$%(%)%.%[%]%*%+%-%?%%]", "%%%0")) end
local function pattern(format, mine, slot)
    local text = escaped(format:gsub("|3%-%d+%((%%%d%$s)%)", "\1%1\1"):gsub("|1[^;]*;[^;]*;", "\2")):gsub("%%%%(%d)%%%$s", function(n)
        return tonumber(n) == slot and mine or "(.+)"
    end)
    return "^" .. text:gsub("\1", "[|3%%-%%d()]*"):gsub("\2", ".-") .. "$"
end
-- The patterns that name the character: { pattern, won }.
local endings
local function listEndings()
    local me, whole = UnitName("player"), FRP.fullName("player")
    local names = { escaped(whole or me), escaped(me) }
    if FRP.grammar().declines and DeclineName then
        for _, form in ipairs(FRP.declined(me, UnitSex("player"))) do names[#names + 1] = escaped(form) .. "[^ ]* ?[^ ]*" end
    end
    endings = {}
    for _, name in ipairs(names) do
        for _, format in ipairs({ DUEL_WINNER_KNOCKOUT, DUEL_WINNER_RETREAT }) do
            for slot = 1, 2 do endings[#endings + 1] = { pattern(format, name, slot), slot == 1 } end
        end
    end
end
local rival, mortal -- who asked for a duel, and whether it was to the death
FRP.on("DUEL_REQUESTED", function(_, name) rival, mortal = FRP.plain(name), false end)
FRP.on("DUEL_TO_THE_DEATH_REQUESTED", function(_, name) rival, mortal = FRP.plain(name), true end)

-- The name in its plain form: the sentence may decline it, or leave a particle on it.
local function plainName(name)
    local target = FRP.plain(UnitIsPlayer("target")) == true and FRP.plain(UnitName("target")) or nil
    for _, known in ipairs({ rival or "", target or "" }) do
        if #known >= 4 and name:sub(1, 4) == known:sub(1, 4) then return first(known) end
    end
    return first((name:gsub("|1.*$", "")))
end
FRP.on("CHAT_MSG_SYSTEM", function(_, text)
    if FRP.isSecret(text) or type(text) ~= "string" then return end
    if not endings then listEndings() end
    for _, ending in ipairs(endings) do
        local other, won = text:match(ending[1]), ending[2]
        if other then
            local name = plainName(other)
            local asked = mortal and first(rival or "") == name
            rival, mortal = nil, nil
            return C_Timer.After(1, function()
                if UnitIsDeadOrGhost("player") then return end -- the last page tells it
                -- To the death only in Hardcore: the loser lies there. Their word is enough when one no longer looks at them; a
                -- challenge may also have been declined, and a friendly duel fought later.
                local seen = FRP.plain(UnitExists("target")) == true and first(FRP.plain(UnitName("target")) or "") == name
                local toDeath = asked
                if seen then toDeath = FRP.plain(UnitIsDeadOrGhost("target")) == true end
                toDeath = toDeath and FRP.hardcore()
                FRP.draftOnce(won and (toDeath and "duel_mortal" or "duel_won") or "duel_lost", { names = name }, { names = { name } })
            end)
        end
    end
end)

---------------------------------------------------------------- Hardcore: someone one knew is dead

-- The client announces the deaths of the guild or of everybody, as the player chose in its options: "|Hplayer:Name|h[Name]|h has...".
-- Only those one has known are mourned, once (encounter.dead): gestures both ways, a group, or several days; not whoever was targeted.
local function plainly(name) return (name:gsub("[%s%-]+", " ")) end
FRP.on("HARDCORE_DEATHS", function(_, text)
    if FRP.isSecret(text) or type(text) ~= "string" then return end
    local name = text:match("|Hplayer:([^|:]+)") or text
    for _, e in pairs(ForeverRPDB.encounters) do
        if e.name and not e.dead and (e.close or e.days >= 2) and plainly(e.name) == plainly(name) then
            e.dead = true
            return FRP.draft("mourning", { names = first(e.name) }, nil, { names = { first(e.name) } })
        end
    end
end)
