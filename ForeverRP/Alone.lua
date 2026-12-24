local _, FRP = ...
local L = FRP.L

-- What one does with nobody in front of one, and the small scenes, alone or with someone (docs/roadmap.md, 0.5.0). The texts are in the
-- packs (Solo.lua); a language that has none offers nothing.

local sources = FRP.gestureSources

---------------------------------------------------------------- Alone

local AT_MOST = 4
local WEATHERS = { "rain", "snow", "sand", "cold", "hot" }

local function nobodyThere() return FRP.plain(UnitExists("target")) ~= true or FRP.plain(UnitIsUnit("target", "player")) == true end

-- { title, entries, alone = true }, nil when the moment does not suit.
function FRP.aloneGestures()
    if not FRP.SOLO[FRP.lang] or not FRP.setting("alone") or not FRP.inCharacter() or InCombatLockdown() or IsInInstance() then return nil end
    if not nobodyThere() or UnitIsDeadOrGhost("player") or IsMounted() or UnitOnTaxi("player") or IsSwimming() then return nil end
    local flags, bad, entries = FRP.moment({}), false, {}
    for _, weather in ipairs(WEATHERS) do bad = bad or flags[weather] == true end
    for _, gesture in ipairs(FRP.ALONE_ORDER) do
        if #entries < AT_MOST and (gesture ~= "weather" or bad) then
            local entry, ready = FRP.gestureEntry(gesture, FRP.NOBODY)
            entries[#entries + 1] = ready and entry or nil
        end
    end
    FRP.addScenes(entries, FRP.NOBODY, flags)
    if #entries == 0 then return nil end
    return { title = L.ALONE, entries = entries, alone = true }
end

-- Offered once one has stood still for a moment with nobody there, taken away at the first step.
local STILL = 5
local still, visit = false, 0
local function settle()
    visit, still = visit + 1, false
    local this = visit
    C_Timer.After(STILL, function()
        if visit ~= this or IsPlayerMoving() or InCombatLockdown() or not nobodyThere() then return end
        still = true
        FRP.updateAlone()
        FRP.showGestures()
    end)
    if sources.alone or sources.scene then FRP.updateGestures() end -- in the saddle, through a loading screen
end
for _, event in ipairs({ "PLAYER_STOPPED_MOVING", "PLAYER_ENTERING_WORLD", "PLAYER_REGEN_ENABLED", "PLAYER_TARGET_CHANGED", "PLAYER_CONTROL_GAINED",
    "PLAYER_MOUNT_DISPLAY_CHANGED", "GOSSIP_CLOSED", "QUEST_FINISHED" }) do
    FRP.on(event, settle)
end
FRP.onReturn(settle)

---------------------------------------------------------------- Scenes

-- One step, one click; the next one is then offered, and nothing follows by itself. sources.scene = { title, entries = { the step, stop },
-- guid = with whom, alone }.
local PATIENCE, AGAIN = 60, 1 -- seconds before it is over; between two steps: a double click plays only one
local offer

-- Ended by a click: nothing comes under the mouse for a moment, a second click would play it.
local function finish()
    FRP.pauseGestures(sources.scene or true)
    sources.scene = nil
    FRP.updateGestures(true)
end
local function step(id, target, n)
    local steppedAt = GetTime()
    local entry, ready = FRP.gestureEntry(id, target, n, function()
        if n < FRP.SCENE_STEPS and not (target.alone and IsPlayerMoving()) then offer(id, target, n + 1) else finish() end
    end)
    local click = entry.click
    entry.click = function() if n == 1 or GetTime() - steppedAt >= AGAIN then click() end end
    return ready and entry or nil
end
function offer(id, target, n)
    local entry, offeredAt = step(id, target, n), GetTime()
    if not entry then return finish() end
    local scene = { title = ("%s (%d/%d)"):format(FRP.gestureLabel(id), n, FRP.SCENE_STEPS), guid = target.guid, alone = target.alone,
        entries = { entry, { label = L.SCENE_STOP, icon = "Interface\\Buttons\\UI-GroupLoot-Pass-Up",
            click = function() if GetTime() - offeredAt >= AGAIN then finish() end end } } }
    sources.scene, sources.alone = scene, nil
    FRP.showGestures(true)
    C_Timer.After(PATIENCE, function() 
        if sources.scene ~= scene then return end
        sources.scene = nil
        FRP.updateGestures()
    end)
end

-- Those that suit the moment, after the gestures. flags: of the moment, when they are known.
function FRP.addScenes(entries, target, flags)
    if not FRP.SCENES[FRP.lang] or not FRP.setting("scenes") then return end
    flags = flags or FRP.moment({})
    local e = FRP.encounter(target.guid)
    local suits = {
        halt = flags.outdoors, hearthside = flags.inn and (flags.evening or flags.night), drink = flags.inn,
        parting = e ~= nil and (e.close or e.days >= FRP.COMPANION_DAYS),
    }
    for _, id in ipairs(FRP.SCENE_ORDER) do
        if suits[id] and (FRP.GESTURES[id].scene.alone or false) == (target.alone or false) then entries[#entries + 1] = step(id, target, 1) end
    end
end

---------------------------------------------------------------- When it is over

-- Called with every other source looked at (FRP.updateGestures).
function FRP.updateAlone()
    local scene = sources.scene
    if scene and (IsInInstance() or scene.alone and IsMounted()) then scene, sources.scene = nil, nil end
    if scene and (not FRP.inCharacter() or UnitIsDeadOrGhost("player") or sources.npc) then scene, sources.scene = nil, nil end
    if scene and scene.alone and not nobodyThere() then sources.scene = nil end
    if scene and not scene.alone and (FRP.plain(UnitExists("target")) ~= true or FRP.isSecret(UnitGUID("target")) or UnitGUID("target") ~= scene.guid) then sources.scene = nil end
    sources.alone = nil
    if still and not next(sources) then sources.alone = FRP.aloneGestures() end
end
FRP.on("PLAYER_STARTED_MOVING", function()
    visit, still = visit + 1, false
    if sources.scene and sources.scene.alone then sources.scene = nil elseif not sources.alone then return end
    sources.alone = nil
    if not InCombatLockdown() then FRP.showGestures() end
end)
