local _, FRP = ...
local L = FRP.L

-- The small scenes, alone or with someone (docs/roadmap.md, 0.5.0). The texts are in the packs (Solo.lua, scenes); a language that has
-- none offers nothing.

local sources = FRP.gestureSources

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
    FRP.after(PATIENCE, function()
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

-- Is a scene over, whatever one clicks?
local function over(scene)
    if IsInInstance() or not FRP.inCharacter() or UnitIsDeadOrGhost("player") or sources.npc then return true end
    if scene.alone then return IsMounted() or not FRP.nobodyThere() end
    local guid = UnitGUID("target")
    return FRP.plain(UnitExists("target")) ~= true or FRP.isSecret(guid) or guid ~= scene.guid
end
-- Called by FRP.updateAlone, each time the sources are looked at again.
function FRP.updateScene()
    if sources.scene and over(sources.scene) then sources.scene = nil end
end
FRP.on("PLAYER_STARTED_MOVING", function()
    if not sources.scene or not sources.scene.alone then return end
    sources.scene = nil
    if not InCombatLockdown() then FRP.showGestures() end
end)
