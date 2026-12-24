local _, FRP = ...
local L = FRP.L

-- What can be done right now (docs/design.md 3.4, 8): reply to an emote aimed at you, a gesture for the NPC who talks,
-- for the target, for oneself when nobody is there (Alone.lua), the next step of a scene (Scenes.lua). GestureViews.lua shows it, where the
-- player wants it. Plain buttons only: the probe showed that one click sends an emote or an /e line without a secure button (out of combat,
-- out of instances).

-- A source: { title, entries, atTarget = it is about the target, reply = true, alone = with nobody, guid = with whom (a scene) }.
-- An entry: { label, icon, preview = what it will write, move = the game emote that goes with it, click }.
local sources = {} -- reply, scene, npc, target, alone: the first one there wins
FRP.gestureSources = sources

---------------------------------------------------------------- Entries

-- step: of a scene; after: what follows the click, instead of another line.
function FRP.gestureEntry(gesture, target, step, after)
    local entry, prepared = { label = FRP.gestureLabel(gesture), icon = FRP.gestureIcon(gesture) }, nil
    local function choose()
        prepared = FRP.prepareGesture(gesture, target, step)
        entry.preview = prepared and prepared.text and FRP.sentence(prepared.text)
        if prepared and prepared.tongue then entry.preview = ("[%s] %s"):format(prepared.tongue[1], entry.preview) end -- as the chat shows it
        entry.move = prepared and prepared.move
    end
    entry.click = function()
        if not prepared then return end
        local sent = FRP.sendGesture(target, prepared)
        if after then return sent and after() end
        choose() -- the button stays: another line for the next click
    end
    choose()
    return entry, prepared ~= nil
end
local gestureEntry = FRP.gestureEntry

-- Gestures that suit the moment: how well you know the target, the inn, the group (docs/design.md 3.4); then the
-- player's own, if they asked for it.
local function suited(unit, target)
    local list = {}
    local function offered(gesture) return FRP.setting("gesture_" .. (gesture == "npc" and "greet" or gesture)) end
    local function add(gesture) if offered(gesture) then list[#list + 1] = gesture end end
    if not UnitIsPlayer(unit) then
        add("npc")
    else
        local e = FRP.encounter(target.guid)
        local hello = e and e.days >= FRP.COMPANION_DAYS and "friend" or FRP.isStranger(target.guid) and "present"
        add(hello and offered(hello) and hello or "greet")
        if IsResting() then add("toast") end
        if UnitInParty(unit) or UnitInRaid(unit) then
            add("battle")
            add("victory")
        end
    end
    add("thanks")
    add("farewell")
    for _, custom in ipairs(FRP.customGestures()) do if custom.bar and FRP.ownLines(custom.id) then list[#list + 1] = custom.id end end
    return list
end

local function gesturesFor(unit)
    if not UnitExists(unit) or not FRP.inCharacter() or UnitIsDeadOrGhost("player") then return nil end -- the dead make no gesture
    local target = FRP.unitTarget(unit) -- none when the client keeps who it is secret
    if not target or not UnitIsFriend("player", unit) or UnitIsUnit(unit, "player") then return nil end
    if not FRP.setting(unit == "npc" and "npcPanel" or UnitIsPlayer(unit) and "players" or "npcs") then return nil end
    local entries = {}
    for _, gesture in ipairs(suited(unit, target)) do
        if not FRP.sceneSteps(gesture) then
            entries[#entries + 1] = gestureEntry(gesture, target)
        elseif unit == "target" then -- not while an NPC talks: it would be over at once
            entries[#entries + 1] = FRP.sceneEntry(gesture, target)
        end
    end
    if target.guid and not target.npc then FRP.addScenes(entries, target) end
    return #entries > 0 and { title = target.name, entries = entries, atTarget = unit == "target" or UnitIsUnit(unit, "target") } or nil
end

---------------------------------------------------------------- What is offered

local talking = false
local answered -- the reply given just now: a double click must not reach what comes next

-- What the client refuses to tell (a secret, in some places) leaves nothing offered, never the last person's gestures.
local function look(unit)
    local ok, result = pcall(gesturesFor, unit)
    if ok then return result end
    FRP.logError("gestures", result)
end

-- Looks again at the target and at the NPC who talks: they changed, or a setting did.
function FRP.updateGestures(chosen)
    if InCombatLockdown() then return end -- cleared when the fight starts; nothing touched during it
    sources.target, sources.npc = look("target"), talking and look("npc") or nil
    if not FRP.inCharacter() or not FRP.setting("bubble") then sources.reply = nil end
    FRP.updateAlone()
    FRP.showGestures(chosen)
end

function FRP.playGesture(source, entry)
    entry.click()
    if not source.reply then return end
    if source == sources.reply then sources.reply = nil end -- else it is over, or another came, while the mouse was on it
    FRP.pauseGestures(source)
end
-- Nothing shown for a second after what one has just clicked.
function FRP.pauseGestures(source)
    answered = source
    FRP.showGestures()
    FRP.after(1, function()
        if answered ~= source then return end -- another one since: its own second runs
        answered = nil
        FRP.updateGestures() -- one may have stood still, or alone, since
    end)
end
function FRP.hasAnswered() return answered ~= nil end

local function offerReply(target, text, kind, token)
    local entries = {}
    for _, emote in ipairs((FRP.replyEmotes(kind, token))) do
        if FRP.canEmote(emote) then
            entries[#entries + 1] = { label = FRP.emoteLabel(emote), icon = FRP.EMOTE_ICONS[emote] or FRP.EMOTE_ICONS.TALK,
                click = function() FRP.sendEmote(emote, target) end }
        end
    end
    for _, gesture in ipairs(FRP.replyGestures(kind, token)) do
        local entry = gestureEntry(gesture, target)
        entry.label = entry.label .. " …" -- a line of the addon's, not the game emote of the same name
        entries[#entries + 1] = entry
    end
    entries[#entries + 1] = { label = L.IGNORE, icon = "Interface\\Buttons\\UI-GroupLoot-Pass-Up", click = function() end }
    local reply = { title = text, entries = entries, reply = true }
    sources.reply = reply
    FRP.showGestures()
    FRP.after(FRP.setting("bubbleTime"), function()
        if sources.reply ~= reply then return end
        sources.reply = nil
        FRP.updateGestures()
    end)
end

---------------------------------------------------------------- Emotes received

-- Who made the emote: name and sex from the GUID (the chat event gives "Name Surname" and the GUID).
local function sender(full, guid)
    local _, class, _, race, sex = GetPlayerInfoByGUID(guid)
    return { name = (full:match("^(%S+)")) or full, full = full, sex = sex, guid = guid, class = class, race = race }
end

-- Someone addressed you: recorded, and replies are offered when the moment allows.
local moved = {} -- guid -> when their last game emote came
local function addressed(full, guid, title, token)
    FRP.meet(guid, full)
    -- Someone else's Forever RP: the movement, then the line that tells it. One gesture, and the movement says more of its kind.
    if token then moved[guid] = GetTime() elseif GetTime() - (moved[guid] or -10) < 2 then return end
    FRP.gestureReceived(guid, full, token)
    if not FRP.inCharacter() or not FRP.setting("bubble") or InCombatLockdown() or UnitIsDeadOrGhost("player") then return end
    offerReply(sender(full, guid), title, FRP.EMOTE_KIND[token] or "other", token)
end

-- fn(text, "Name Surname", guid) for someone else's emotes, when they can be read.
local function onOthersEmote(event, fn)
    FRP.on(event, function(_, text, full, ...)
        local guid = select(10, ...)
        if FRP.isSecret(text) or FRP.isSecret(full) or FRP.isSecret(guid) or not guid or guid == UnitGUID("player") then return end
        fn(text, full, guid)
    end)
end
onOthersEmote("CHAT_MSG_TEXT_EMOTE", function(text, full, guid)
    for _, row in ipairs(FRP.EMOTE_AT_ME) do
        if text:match(row[1]) then return addressed(full, guid, text, row[2]) end
    end
end)
onOthersEmote("CHAT_MSG_EMOTE", function(text, full, guid)
    if FRP.namesMe(text) then addressed(full, guid, full .. " " .. text) end
end)

---------------------------------------------------------------- Events

FRP.on("PLAYER_TARGET_CHANGED", function()
    FRP.updateGestures(true)
    if UnitExists("target") and UnitIsPlayer("target") then FRP.meetUnit("target") end
end)
for _, event in ipairs({ "GOSSIP_SHOW", "QUEST_DETAIL", "QUEST_GREETING" }) do
    FRP.on(event, function()
        talking = true
        FRP.updateGestures()
    end)
end
FRP.on("MERCHANT_SHOW", function() FRP.updateGestures() end) -- the visit has just been counted
for _, event in ipairs({ "GOSSIP_CLOSED", "QUEST_FINISHED" }) do
    FRP.on(event, function()
        talking, sources.npc = false, nil
        if not InCombatLockdown() then FRP.showGestures() end
    end)
end
FRP.on("PLAYER_REGEN_DISABLED", function()
    for key in pairs(sources) do sources[key] = nil end
    FRP.showGestures(true)
end)
FRP.on("PLAYER_REGEN_ENABLED", function() FRP.updateGestures() end)
FRP.on("PLAYER_DEAD", function()
    sources.reply = nil
    FRP.updateGestures()
end)
FRP.onReturn(function() FRP.updateGestures() end)
