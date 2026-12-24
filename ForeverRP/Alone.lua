local _, FRP = ...
local L = FRP.L

-- What one does with nobody in front of one (docs/roadmap.md, 0.4.0): offered once one has stood still for a moment. The texts are in the
-- packs (Solo.lua); a language that has none offers nothing.

local sources = FRP.gestureSources

local AT_MOST = 4
local WEATHERS = { "rain", "snow", "sand", "cold", "hot" }

function FRP.nobodyThere() return FRP.plain(UnitExists("target")) ~= true or FRP.plain(UnitIsUnit("target", "player")) == true end

-- { title, entries, alone = true }, nil when the moment does not suit.
function FRP.aloneGestures()
    if not FRP.SOLO[FRP.lang] or not FRP.setting("alone") or not FRP.inCharacter() or InCombatLockdown() or IsInInstance() then return nil end
    if not FRP.nobodyThere() or UnitIsDeadOrGhost("player") or IsMounted() or UnitOnTaxi("player") or IsSwimming() then return nil end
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
local still, halts = false, 0 -- halts: counted, so that a timer knows whether its own is over
-- On events GestureFrames.lua also handles, before this (order of the .toc): it shows, this takes away.
local function settle()
    halts, still = halts + 1, false
    local this = halts
    FRP.after(STILL, function()
        if halts ~= this or IsPlayerMoving() or InCombatLockdown() or not FRP.nobodyThere() then return end
        still = true
        FRP.updateAlone()
        FRP.showGestures()
    end)
    if sources.alone or sources.scene then FRP.updateGestures() end -- one has mounted, or come out of a loading screen
end
for _, event in ipairs({ "PLAYER_STOPPED_MOVING", "PLAYER_ENTERING_WORLD", "PLAYER_REGEN_ENABLED", "PLAYER_TARGET_CHANGED", "PLAYER_CONTROL_GAINED",
    "PLAYER_MOUNT_DISPLAY_CHANGED", "GOSSIP_CLOSED", "QUEST_FINISHED" }) do
    FRP.on(event, settle)
end
FRP.onReturn(settle)

-- What is offered now. Called whenever the sources are looked at again (FRP.updateGestures), and by settle's timer: anything else there wins.
function FRP.updateAlone()
    FRP.updateScene()
    sources.alone = nil
    if still and not next(sources) then sources.alone = FRP.aloneGestures() end
end
FRP.on("PLAYER_STARTED_MOVING", function()
    halts, still = halts + 1, false
    if not sources.alone then return end
    sources.alone = nil
    if not InCombatLockdown() then FRP.showGestures() end
end)
