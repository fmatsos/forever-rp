-- What one does with nobody there, and the small scenes (Alone.lua), with invented texts.
local FRP = FRP_NS
local function tones(make) local t = {} for _, tone in ipairs(FRP.TONES) do t[tone] = make() end return t end
FRP.SOLO.fr = tones(function()
    local solo = {}
    for _, gesture in ipairs(FRP.ALONE_ORDER) do
        solo[gesture] = { acts = {}, manners = {}, speech = { { "Tiens." } } }
        for i = 1, 4 do solo[gesture].acts[i] = { gesture .. " numéro " .. i, gesture == "weather" and "rain" or nil } end
    end
    return solo
end)
FRP.SCENES.fr = {}
for _, id in ipairs(FRP.SCENE_ORDER) do
    FRP.SCENES.fr[id] = tones(function()
        local steps = {}
        for n = 1, 3 do steps[n] = { { id .. " étape " .. n .. (FRP.GESTURES[id].scene.alone and "" or " avec {target}") .. "." } } end
        return steps
    end)
end
-- The pieces are split when the generator loads: here, by hand.
for _, tone in pairs(FRP.SOLO.fr) do for _, source in pairs(tone) do for _, kind in ipairs({ "acts", "manners", "speech" }) do
    for _, piece in ipairs(source[kind]) do piece.needs, piece.no, piece.uses = piece[2] and { piece[2] } or {}, {}, {} end
end end end
for _, scene in pairs(FRP.SCENES.fr) do for _, steps in pairs(scene) do for _, step in ipairs(steps) do for _, piece in ipairs(step) do piece.needs, piece.no, piece.uses = {}, {}, {} end end end end

local sources = FRP.gestureSources
local target, combat, now = false, false, 1000
function UnitExists(unit) return unit == "player" or target end
function InCombatLockdown() return combat end
function GetTime() return now end
function IsResting() return false end
function UnitIsFriend() return true end
local said = {}
C_ChatInfo.SendChatMessage = function(text, channel) said[#said + 1] = channel .. " " .. text end
C_ChatInfo.PerformEmote = function(token, name) said[#said + 1] = token .. ">" .. tostring(name) end
fire("ADDON_LOADED", "ForeverRP")
MAXEMOTEINDEX = MAXEMOTEINDEX + 1
_G["EMOTE" .. MAXEMOTEINDEX .. "_TOKEN"] = "SIT"
fire("PLAYER_LOGIN")
runTimers()

local function stop() moving = false fire("PLAYER_STOPPED_MOVING") end
local function walk() moving = true fire("PLAYER_STARTED_MOVING") end
local function labels(source) local list = {} for _, entry in ipairs(source.entries) do list[#list + 1] = entry.label end return table.concat(list, ", ") end

-- Still for a moment, then offered; gone at the first step.
stop()
assert(not sources.alone, "not at once")
runTimers()
assert(sources.alone and #sources.alone.entries == 5 and ForeverRPBar:IsShown(), sources.alone and labels(sources.alone))
assert(labels(sources.alone) == "Se reposer, Regarder autour de soi, Soigner son équipement, Se perdre dans ses pensées, Une halte en chemin", labels(sources.alone))
walk()
assert(not sources.alone and not ForeverRPBar:IsShown())
stop()
walk()
runTimers()
assert(not sources.alone, "one walks again before the moment has passed")

-- The weather, when there is one.
C_Weather.GetCurrentWeather = function() return { type = 0, intensity = 1 } end
Enum.WeatherType = Enum.WeatherType or {}
do
    local real = FRP.moment
    FRP.moment = function(f) f = real(f) f.rain = true return f end
    stop()
    runTimers()
    assert(sources.alone.entries[1].label == "Subir le temps" and #sources.alone.entries == 5, labels(sources.alone))
    FRP.moment = real
    walk()
end

-- Said to nobody: the emote never goes to whoever is targeted since; nobody is met, no word tells of somebody.
stop()
runTimers()
local rest = sources.alone.entries[1]
rest.click()
assert(said[1] == "SIT>none" and said[2]:find("^EMOTE rest numéro"), table.concat(said, " / "))
local flags = FRP.situation("rest", FRP.NOBODY)
for _, flag in ipairs({ "stranger", "known", "companion", "man", "woman", "short", "tall", "npc", "samepeople" }) do assert(not flags[flag], flag) end
assert(flags.alone and flags.selfdwarf)
assert(next(ForeverRPCharDB.encounters) == nil and next(ForeverRPCharDB.regulars or {}) == nil)

-- Not mounted, swimming, in a dungeon, out of character, when told not to, nor with anybody targeted.
for _, case in ipairs({ { function(v) mounted = v end }, { function(v) swimming = v end }, { function(v) instanceType = v and "party" or "none" end },
    { function(v) FRP.identity().status = v and "hrp" or "rp" end }, { function(v) optionSettings.FOREVERRP_alone.set(not v) end },
    { function(v) target = v end } }) do
    case[1](true)
    FRP.updateGestures()
    assert(not sources.alone and not FRP.aloneGestures())
    case[1](false)
    FRP.updateGestures()
    assert(sources.alone)
end

-- A target takes the place; once it is left, one stands still a moment again.
target = true
fire("PLAYER_TARGET_CHANGED")
assert(sources.target and not sources.alone)
target = false
fire("PLAYER_TARGET_CHANGED")
assert(not sources.target and not sources.alone)
runTimers()
assert(sources.alone)

-- Told to say only the words: what one does alone, or the step of a scene, is still written when nobody speaks in it.
do
    local speech = FRP.setting("speech")
    ForeverRPCharDB.telling = { rest = "words", halt = "words" }
    ForeverRPDB.settings = ForeverRPDB.settings or {}
    ForeverRPDB.settings.speech = "none"
    local rest_, halt = FRP.prepareGesture("rest", FRP.NOBODY), FRP.prepareGesture("halt", FRP.NOBODY, 1)
    assert(rest_.move == "SIT" and rest_.channel == "EMOTE" and rest_.text:find("^rest numéro"), rest_.text)
    assert(halt.move == "SIT" and halt.channel == "EMOTE" and halt.text == "halt étape 1.", halt.text)
    ForeverRPDB.settings.speech, ForeverRPCharDB.telling = speech, nil
end

-- A reply asked for while one stands still: once it is over, what one does alone comes, without a step.
walk() stop()
fire("CHAT_MSG_TEXT_EMOTE", "Aldric Ventegris vous fait signe.", "Aldric Ventegris", "", "", "", "", 0, 0, "", 0, 42, "Player-1-0002")
assert(sources.reply)
runTimers()
assert(not sources.reply and sources.alone and ForeverRPBar:IsShown())
ForeverRPCharDB.encounters = {}

-- A scene: three steps, a click each, nothing by itself.
local function scene() for _, entry in ipairs(sources.alone.entries) do if entry.label == "Une halte en chemin" then return entry end end end
said = {}
scene().click()
assert(sources.scene and sources.scene.title == "Une halte en chemin (2/3)" and not sources.alone and #sources.scene.entries == 2, sources.scene and sources.scene.title)
assert(said[1] == "SIT>none" and said[2] == "EMOTE halt étape 1.", table.concat(said, " / "))
local second = sources.scene.entries[1]
second.click()
assert(#said == 2, "a double click plays one step")
now = now + 2
second.click()
assert(said[#said] == "EMOTE halt étape 2." and sources.scene.title:find("3/3"))
now = now + 2
sources.scene.entries[1].click()
assert(said[#said] == "EMOTE halt étape 3." and not sources.scene and sources.alone)
assert(not ForeverRPBar:IsShown() and not FRP.currentGestures(), "a second click would play something else")
runTimers()
assert(ForeverRPBar:IsShown() and FRP.currentGestures() == sources.alone)

-- It ends: a walk, a target, a fight, its cross, a minute without a click.
local function begin() scene().click() assert(sources.scene) end
begin()
walk()
assert(not sources.scene and not ForeverRPBar:IsShown())
stop() runTimers()
begin()
target = true
fire("PLAYER_TARGET_CHANGED")
assert(not sources.scene and sources.target)
target = false
fire("PLAYER_TARGET_CHANGED") runTimers()
begin()
combat = true
fire("PLAYER_REGEN_DISABLED")
assert(not sources.scene and not ForeverRPBar:IsShown())
combat = false
fire("PLAYER_REGEN_ENABLED")
assert(not sources.scene)
runTimers()
begin()
sources.scene.entries[2].click()
assert(sources.scene, "a double click on the step before")
now = now + 2
sources.scene.entries[2].click()
assert(not sources.scene and sources.alone and not ForeverRPBar:IsShown())
runTimers()
begin()
runTimers()
assert(not sources.scene, "a minute without a click")

-- What the client tells by events: one mounts where one stands, or is sent to a dungeon; the bar and the scene go, and do not come back.
stop() runTimers()
for _, case in ipairs({ { function(v) mounted = v end, "PLAYER_MOUNT_DISPLAY_CHANGED" }, { function(v) instanceType = v and "party" or "none" end, "PLAYER_ENTERING_WORLD" } }) do
    for _, playing in ipairs({ false, true }) do
        assert(ForeverRPBar:IsShown())
        if playing then begin() end
        case[1](true)
        fire(case[2])
        assert(not sources.alone and not sources.scene and not ForeverRPBar:IsShown(), case[2])
        runTimers()
        assert(not ForeverRPBar:IsShown())
        case[1](false)
        fire(case[2])
        runTimers()
    end
end
-- A target lost after a while: nothing takes its place at once.
target = true
fire("PLAYER_TARGET_CHANGED")
runTimers()
target = false
fire("PLAYER_TARGET_CHANGED")
assert(not sources.alone and not ForeverRPBar:IsShown())
runTimers()
-- Walking, one does not go on with a scene; when the chat is closed, no step is lost.
moving = true
scene().click()
assert(not sources.scene)
moving = false
runTimers()
lockdown = true
scene().click()
assert(not sources.scene)
lockdown = false
-- Nothing fits: nothing is offered.
do
    local kept, scenes = FRP.SOLO.fr, FRP.SCENES.fr
    FRP.SOLO.fr, FRP.SCENES.fr = tones(function() local t = {} for _, g in ipairs(FRP.ALONE_ORDER) do t[g] = { acts = {}, manners = {}, speech = {} } end return t end), nil
    assert(FRP.aloneGestures() == nil)
    FRP.SOLO.fr, FRP.SCENES.fr = kept, scenes
end
-- With the wheel on a key, no strip, and the wheel offers them even before the moment has passed; with the target's button, a strip.
do
    local key = GetBindingKey
    function GetBindingKey() return "G" end
    optionSettings.FOREVERRP_place.set("wheel")
    walk() stop()
    assert(not sources.alone)
    ForeverRP_Wheel(true)
    assert(ForeverRPWheel:IsShown() and ForeverRPWheel.source.alone)
    ForeverRP_Wheel(true)
    runTimers()
    assert(sources.alone and not ForeverRPBar:IsShown() and FRP.currentGestures() == sources.alone)
    begin()
    assert(ForeverRPBar:IsShown(), "a scene under way is in sight")
    now = now + 2
    sources.scene.entries[2].click()
    runTimers()
    GetBindingKey = key
    for _, place in ipairs({ "target", "chat", "bar" }) do
        optionSettings.FOREVERRP_place.set(place)
        assert(sources.alone and ForeverRPBar:IsShown(), place)
    end
end

-- With someone: at the inn; a walk does not end it, another target does.
target = true
function IsResting() return true end
fire("PLAYER_TARGET_CHANGED")
local drink = sources.target.entries[#sources.target.entries]
assert(drink.label == "Partager un verre", labels(sources.target))
said = {}
drink.click()
assert(said[1] == "HAIL>Aldric Ventegris" and said[2] == "EMOTE drink étape 1 avec Aldric.", table.concat(said, " / "))
walk()
FRP.updateGestures()
assert(sources.scene)
unitGUID, unitName = "Player-1-0009", "Brenna"
fire("PLAYER_TARGET_CHANGED")
assert(not sources.scene)
ForeverRPCharDB.encounters["Player-1-0009"] = { first = 1, last = 1, days = 3, name = "Brenna" }
FRP.updateGestures()
assert(labels(sources.target):find("Se séparer"))
optionSettings.FOREVERRP_scenes.set(false)
assert(not labels(sources.target):find("Se séparer"))
optionSettings.FOREVERRP_scenes.set(true)

-- One's own: a gesture whose lines are played in order. Alone when no line names anybody, whatever the setting of the library's scenes.
target = false
fire("PLAYER_TARGET_CHANGED")
stop() runTimers()
now = now + 100
local mine = FRP.addCustomGesture("Ma veillée")
ForeverRPCharDB.lines = { [mine] = { "allume sa pipe.", "souffle la fumée.", "murmure : « Bonne nuit. »", "s'endort." } }
local function own(source) for _, entry in ipairs(source.entries) do if entry.label == "Ma veillée" then return entry end end end
FRP.updateGestures()
assert(not own(sources.alone), "a gesture, not a scene")
FRP.customGesture(mine).scene = true
optionSettings.FOREVERRP_scenes.set(false)
said = {}
own(sources.alone).click()
for n = 2, 4 do
    assert(sources.scene.title == "Ma veillée (" .. n .. "/4)", sources.scene.title)
    now = now + 2
    sources.scene.entries[1].click()
end
assert(not sources.scene)
local told = {}
for _, line in ipairs(said) do if line:find("^EMOTE") then told[#told + 1] = line:sub(7) end end
assert(table.concat(told, "|") == table.concat(ForeverRPCharDB.lines[mine], "|"), "in order: " .. table.concat(told, "|"))
runTimers()
-- Shortened, or deleted, while it is played: it ends, without an error.
for _, change in ipairs({ function() ForeverRPCharDB.lines[mine] = { "allume sa pipe.", "souffle." } end, function() FRP.removeCustomGesture(mine) end }) do
    FRP.updateGestures()
    own(sources.alone).click()
    now = now + 2
    change()
    sources.scene.entries[1].click()
    assert(not sources.scene)
    runTimers()
end
-- A line that names or agrees with somebody: with a target only, if one wants; never as a reply.
assert(FRP.addCustomGesture("Ma veillée") == mine)
for _, line in ipairs({ "sourit à {target}.", "{le|la} regarde." }) do
    ForeverRPCharDB.lines[mine] = { "s'arrête.", line }
    FRP.customGesture(mine).scene = true
    FRP.updateGestures()
    assert(not own(sources.alone), line)
end
ForeverRPCharDB.lines[mine][2] = "sourit à {target}."
FRP.setReply(mine, "greeting", true)
for _, id in ipairs(FRP.replyGestures("greeting", "WAVE")) do assert(id ~= mine) end
target = true
fire("PLAYER_TARGET_CHANGED")
assert(not own(sources.target))
FRP.customGesture(mine).bar = true
FRP.updateGestures()
said = {}
own(sources.target).click()
now = now + 2
sources.scene.entries[1].click()
assert(said[#said] == "EMOTE sourit à Brenna." and not sources.scene, said[#said])
runTimers()
fire("GOSSIP_SHOW")
assert(not own(sources.npc), "it would be over at once")
fire("GOSSIP_CLOSED")
FRP.removeCustomGesture(mine)
optionSettings.FOREVERRP_scenes.set(true)

-- A language without these texts offers nothing.
target = false
FRP.SOLO.fr, FRP.SCENES.fr = nil, nil
stop() runTimers()
assert(not sources.alone and not FRP.aloneGestures())
assert(#FRP.errors == 0, table.concat(FRP.errors, "\n"))
