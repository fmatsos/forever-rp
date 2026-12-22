-- Replies to emotes, the gesture panel and the encounters, against the client's own emote texts (frFR).
local FRP = FRP_NS
fire("ADDON_LOADED", "ForeverRP")
fire("PLAYER_LOGIN")
fire("PLAYER_ENTERING_WORLD")
runTimers()
local ALDRIC = "Player-1-0002"
local function emote(text, sender, guid) fire("CHAT_MSG_TEXT_EMOTE", text, sender, "", "", "", "", 0, 0, "", 0, 42, guid) end
local function rowLabels()
    local out = {}
    for _, b in ipairs(ForeverRPRow.buttons) do if b:IsShown() then out[#out + 1] = b.label end end
    return table.concat(out, ", ")
end
local function labels(f)
    local out = {}
    for _, b in ipairs(f.buttons) do if b:IsShown() then out[#out + 1] = b.text end end
    return table.concat(out, ", ")
end

-- An emote aimed at you: the reply bubble, the encounter recorded.
emote("Aldric Ventegris vous fait signe.", "Aldric Ventegris", ALDRIC)
assert(labels(ForeverRPBubble) == "Faire signe, S'incliner, Saluer …, Ignorer", labels(ForeverRPBubble))
assert(ForeverRPDB.encounters[ALDRIC].name == "Aldric Ventegris" and ForeverRPDB.encounters[ALDRIC].days == 1)
ForeverRPBubble.buttons[1].scripts.OnClick()
assert(emotesDone[1].token == "WAVE" and emotesDone[1].target == "Aldric Ventegris", "reply aimed at the sender by name")
-- The gesture line, put together by the generator (test_generator.lua).
local preview = ForeverRPBubble.buttons[3].preview
assert(preview:find("^%u"), "the tooltip reads as a sentence: " .. preview)
local line = preview:sub(1, 1):lower() .. preview:sub(2) -- what is said stays in lower case, after the name
assert(line:find("Aldric", 1, true) and not line:find("[{}%[%]|]"), line)
ForeverRPBubble.buttons[3].scripts.OnClick()
assert(chatSent[#chatSent].text == line and chatSent[#chatSent].kind == "EMOTE")
-- Not offered again to her within 30 minutes.
local again = FRP.chooseLine("greet", { name = "Aldric", sex = 3 })
assert(again ~= line, "no repeat")

-- Not aimed at you, your own emote, a secret text: nothing.
ForeverRPBubble.buttons[1].text = nil
emote("Aldric Ventegris fait signe à Bob.", "Aldric Ventegris", "Player-1-0003")
emote("Vous faites signe à Aldric Ventegris.", "Borin Stonehand", "Player-1-0001")
emote(secretwrap("Aldric Ventegris vous fait signe."), "Aldric Ventegris", ALDRIC)
assert(ForeverRPBubble.buttons[1].text == nil and ForeverRPDB.encounters["Player-1-0003"] == nil)

-- A threat gets a cold answer; an /e line naming you gets the default reply.
emote("Aldric Ventegris vous menace d'un sort cruel.", "Aldric Ventegris", ALDRIC) -- the client's own text
assert(labels(ForeverRPBubble) == "Toiser, Hausser les épaules, Ignorer", labels(ForeverRPBubble))
fire("CHAT_MSG_EMOTE", "pose une main sur l'épaule de Borin.", "Aldric Ventegris", "", "", "", "", 0, 0, "", 0, 43, ALDRIC)
assert(labels(ForeverRPBubble) == "Acquiescer, Sourire, Ignorer", labels(ForeverRPBubble))

-- Praise: thanks, with the thanks line.
emote("Brenna Clairval fait votre éloge.", "Brenna Clairval", "Player-1-0007")
assert(labels(ForeverRPBubble) == "Remercier, S'incliner, Remercier …, Ignorer", labels(ForeverRPBubble))

-- The player's own gesture, offered in reply to smiles; a library gesture added to jokes.
local own = FRP.addCustomGesture("Clin d'œil")
ForeverRPCharDB.lines = { [own] = { "cligne de l'œil vers {cible}." } }
FRP.setReply(own, "kindness", true)
emote("Aldric Ventegris vous sourit.", "Aldric Ventegris", ALDRIC)
assert(labels(ForeverRPBubble) == "Sourire, Rougir, Clin d'œil …, Ignorer", labels(ForeverRPBubble))
assert(ForeverRPBubble.buttons[3].preview == "Cligne de l'œil vers Aldric.")
assert(FRP.sentence("ôte son chapeau.") == "Ôte son chapeau." and FRP.sentence("« Salut »") == "« Salut »")
FRP.setReply("toast", "joke", true)
emote("Aldric Ventegris vous dit une blague.", "Aldric Ventegris", ALDRIC)
assert(labels(ForeverRPBubble) == "Rire, Sourire en coin, Lever son verre …, Ignorer", labels(ForeverRPBubble))
FRP.removeCustomGesture(own)
assert(not FRP.isReply(own, "kindness") and #FRP.customGestures() == 0)
ForeverRPCharDB.lines = nil

-- Out of character or in combat: recorded, but no bubble.
FRP.identity().status = "hrp"
ForeverRPBubble.buttons[1].text = nil
emote("Aldric Ventegris vous sourit.", "Aldric Ventegris", ALDRIC)
assert(ForeverRPBubble.buttons[1].text == nil)
FRP.identity().status = "rp"
InCombatLockdown = function() return true end
emote("Aldric Ventegris vous sourit.", "Aldric Ventegris", ALDRIC)
assert(ForeverRPBubble.buttons[1].text == nil)
InCombatLockdown = function() return false end

-- Target panel: a stranger at the inn, in your group.
unitName, unitGUID, resting, inParty = "Brenna", "Player-1-0005", true, true
fire("PLAYER_TARGET_CHANGED")
-- Above the target's name: six icons, left to right.
assert(rowLabels() == "Se présenter, Lever son verre, Avant le combat, Après le combat, Remercier, Prendre congé", rowLabels())
local first, last = ForeverRPRow.buttons[1], ForeverRPRow.buttons[6]
for i, b in ipairs(ForeverRPRow.buttons) do assert(b.point[4] == (i - 1) * 23, "side by side") end
assert(25 + last.point[4] + 20 <= 164, "ends before the raid target icon")
local function place() fire("PLAYER_TARGET_CHANGED") return ForeverRPRow.point end
-- Under the mouse: ring and tooltip; both gone after.
function GameTooltip:SetOwner() end
function GameTooltip:Show() end
function GameTooltip:Hide() end
local ring = nil
first.ring = { Show = function() ring = true end, Hide = function() ring = false end }
GameTooltip.lines = {}
first.scripts.OnEnter(first)
assert(ring == true and GameTooltip.lines[1] == "Se présenter")
first.scripts.OnLeave(first)
assert(ring == false)
-- Two clicks in a row: two different lines, each the one the tooltip announced.
local announced = {}
for i = 1, 2 do
    announced[i] = first.preview
    first.scripts.OnClick(first)
    assert(FRP.sentence(chatSent[#chatSent].text) == announced[i])
end
assert(announced[1] ~= announced[2], "the line changes after a click")
assert(ForeverRPRow.point[2] == nameBar and ForeverRPRow.point[4] == 10 and ForeverRPRow.point[5] == 6)
leader = true
assert(place()[5] == 20, "above the group leader's crown")
leader, TargetFrame.buffsOnTop = false, true
assert(place()[2] == manaBar, "below the frame when the buffs are on top")
TargetFrame.buffsOnTop = nil
assert(first.icon and first.preview:find("Brenna"), "icon and line in the tooltip")
assert(ForeverRPDB.encounters["Player-1-0005"], "met once targeted")
resting, inParty = false, false
fire("PLAYER_TARGET_CHANGED")
assert(rowLabels() == "Saluer, Remercier, Prendre congé", rowLabels())
ForeverRPDB.encounters["Player-1-0005"].days = 3
fire("PLAYER_TARGET_CHANGED")
assert(rowLabels():find("^Retrouvailles"), "a companion is welcomed back")
-- An enemy: no gestures.
friendly = false
fire("PLAYER_TARGET_CHANGED")
assert(not ForeverRPRow:IsShown())
friendly = true
-- Talking to an NPC that is not your target: the floating panel; greeted, but not an encounter (players only).
unitName, unitGUID = "Brandur Ironhammer", "Creature-0-1-0-1-5149-0000000001"
fire("GOSSIP_SHOW")
assert(labels(ForeverRPGestures) == "Saluer, Remercier, Prendre congé")
ForeverRPGestures.buttons[1].scripts.OnClick()
-- The same NPC as your target: above its name.
UnitIsPlayer = function() return false end
fire("PLAYER_TARGET_CHANGED")
assert(rowLabels() == "Saluer, Remercier, Prendre congé" and ForeverRPRow.buttons[1].icon)
UnitIsPlayer = function() return true end
assert(ForeverRPDB.encounters[unitGUID] == nil)
-- NPCs recorded by 0.4.0 are removed at login.
ForeverRPDB.encounters["Creature-0-1-0-1-1187-0000000002"] = { name = "Daryl le Jeune", last = time(), days = 1 }
fire("PLAYER_LOGIN")
assert(ForeverRPDB.encounters["Creature-0-1-0-1-1187-0000000002"] == nil and ForeverRPDB.encounters[ALDRIC])
unitName, unitGUID = "Brenna", "Player-1-0005"

-- Tone chosen by the player; agreement with one's own gender.
FRP.identity().tone = "noble"
local noble, pieces = FRP.chooseLine("thanks", { name = "Brenna", sex = 3 })
local isNoble = false
for _, act in ipairs(FRP.PIECES.fr.noble.gestures.thanks.acts) do isNoble = isNoble or act == pieces[1] end
assert(isNoble, noble)
-- Elision before a vowel, accented or not; not before a consonant.
local function say(line, name) return FRP.renderGesture(line, 2, { cible = name }) end
assert(say("prend congé de {cible}.", "Aldric") == "prend congé d'Aldric.")
assert(say("s'assure que {cible} va bien.", "Élise") == "s'assure qu'Élise va bien.")
assert(say("prend congé de {cible}.", "Brenna") == "prend congé de Brenna.")
playerSex = 3
assert(FRP.renderGesture("s'avance, l'air [ravi|ravie], vers {cible}.", 2, { cible = "Brenna" }) == "s'avance, l'air ravie, vers Brenna.")
playerSex = 2
-- The player's own lines replace the tone's.
ForeverRPCharDB.lines = { thanks = { "remercie {cible} d'un clin d'œil." } }
assert(FRP.chooseLine("thanks", { name = "Brenna", sex = 3 }) == "remercie Brenna d'un clin d'œil.")

-- Other players' tooltip: where and when you met them.
assert(FRP.encounterLine(ALDRIC, 3) == "Déjà rencontrée : Dun Morogh, aujourd'hui.", FRP.encounterLine(ALDRIC, 3))
assert(FRP.encounterLine("Player-1-0005", 2) == "Un compagnon de route. Déjà rencontré : Dun Morogh, aujourd'hui.")

-- Player text: no "|", whole characters only.
assert(FRP.cleanText("  un |cffff0000rouge|r  ", 120) == "un cffff0000rouger")
local cut = FRP.cleanText(("é"):rep(70), 120)
assert(#cut <= 120 and cut:sub(-2) == "é")

-- Sheet: every part opens and closes, the status cycles.
FRP.toggleSheet()
for _, mode in ipairs({ "identityButton", "gesturesButton", "whyButton", "whyButton" }) do ForeverRPSheet[mode].scripts.OnClick() end
ForeverRPSheet.status.scripts.OnClick()
assert(FRP.identity().status == "open")
-- Gestures part: a new gesture of one's own, ticked for greetings, saved with a line.
ForeverRPSheet.gesturesButton.scripts.OnClick()
local c = ForeverRPSheet.gestureControls
c.add.scripts.OnClick()
c.checks.greeting:SetChecked(true)
c.checks.greeting.scripts.OnClick(c.checks.greeting)
c.box:SetText("ôte son chapeau devant {cible}.\n\n")
c.save.scripts.OnClick()
local mine = FRP.customGestures()[1]
assert(mine and ForeverRPCharDB.lines[mine.id][1] == "ôte son chapeau devant {cible}." and FRP.isReply(mine.id, "greeting"))

-- Replies chosen by the player: for a whole kind, then for one received emote (the finer level wins).
FRP.removeCustomGesture(mine.id)
local function wave() emote("Aldric Ventegris vous fait signe.", "Aldric Ventegris", ALDRIC) return labels(ForeverRPBubble) end
local function hail() emote("Aldric Ventegris vous salue.", "Aldric Ventegris", ALDRIC) return labels(ForeverRPBubble) end
assert(FRP.setReplyEmote("greeting", nil, "CHEER", true))
assert(wave() == "Faire signe, S'incliner, Acclamer, Saluer …, Ignorer", wave())
assert(FRP.setReplyEmote("greeting", "WAVE", "BOW", false))
FRP.setTokenGesture("WAVE", "toast", true)
assert(wave() == "Faire signe, Acclamer, Saluer …, Lever son verre …, Ignorer", wave())
assert(hail() == "Faire signe, S'incliner, Acclamer, Saluer …, Ignorer", "another greeting keeps the kind's replies")
assert(select(2, FRP.replyEmotes("greeting", "WAVE")) == "emote" and select(2, FRP.replyEmotes("greeting", "HAIL")) == "kind")
for _, e in ipairs({ "SMILE", "LAUGH", "NOD", "PAT" }) do FRP.setReplyEmote("greeting", "WAVE", e, true) end
assert(not FRP.setReplyEmote("greeting", "WAVE", "HUG", true), "six at most")
FRP.resetReplies("greeting", "WAVE")
assert(wave() == "Faire signe, S'incliner, Acclamer, Saluer …, Ignorer", "back to the kind")
FRP.resetReplies("greeting")
assert(wave() == "Faire signe, S'incliner, Saluer …, Ignorer", "back to the default")
assert(FRP.receivedLabel("WAVE") == "… vous fait signe." and FRP.emoteLabel("CHEER") == "Acclamer")
-- Replies part of the sheet: pick a kind and an emote, tick, reset.
ForeverRPSheet.repliesButton.scripts.OnClick()
local r = ForeverRPSheet.replyControls
r.tokenPick.scripts.OnClick()
local check = r.emoteChecks().HUG
check:SetChecked(true)
check.scripts.OnClick(check)
local set
for token, kind in pairs(FRP.EMOTE_KIND) do
    local emotes, level = FRP.replyEmotes(kind, token)
    if kind == "greeting" and level == "emote" then for _, e in ipairs(emotes) do if e == "HUG" then set = token end end end
end
assert(set, "the emote picked in the sheet got its own replies")
local g = r.gestureChecks().thanks
g:SetChecked(true)
g.scripts.OnClick(g)
r.reset.scripts.OnClick()
r.kindPick.scripts.OnClick()
-- Going through the replies makes no new checkbox.
local boxes = r.gestureChecks().thanks
for _ = 1, 5 do r.kindPick.scripts.OnClick() end
assert(r.gestureChecks().thanks == boxes)

-- A gesture of one's own deleted while the bubble shows it: its line is said once, then nothing, and the next gesture
-- does not inherit its replies.
ForeverRPCharDB.lines = {}
local gone = FRP.addCustomGesture("Clin d'œil")
ForeverRPCharDB.lines[gone] = { "cligne de l'œil vers {cible}." }
FRP.setTokenGesture("WAVE", gone, true)
wave()
local winks
for _, b in ipairs(ForeverRPBubble.buttons) do if b.text == "Clin d'œil …" then winks = b end end
FRP.removeCustomGesture(gone)
local before = #chatSent
winks.scripts.OnClick()
winks.scripts.OnClick()
assert(#chatSent == before + 1 and not ForeverRPBubble:IsShown())
assert(FRP.addCustomGesture("Autre") == gone and not FRP.isTokenGesture("WAVE", gone))
-- A gesture named like an id does not lend it.
FRP.customGestures()[1].label = gone
assert(FRP.addCustomGesture("Encore") ~= gone)
while FRP.customGestures()[1] do FRP.removeCustomGesture(FRP.customGestures()[1].id) end

-- One's own line, longer than the chat allows once the place is in.
ForeverRPCharDB.lines = { thanks = { ("é"):rep(60) .. " {lieu} {lieu} {lieu} {lieu} {lieu} {lieu} {lieu}" } }
assert(#FRP.chooseLine("thanks", { name = "Brenna", sex = 3 }) <= 255)

-- A new line saved in the sheet is on the row at once.
ForeverRPSheet.gesturesButton.scripts.OnClick()
while c.pick.text ~= FRP.gestureLabel("thanks") .. "  >" do c.pick.scripts.OnClick() end
c.box:SetText("remercie {cible} tout bas.")
c.save.scripts.OnClick()
local shown
for _, b in ipairs(ForeverRPRow.buttons) do if b:IsShown() and b.label == "Remercier" then shown = b.preview end end
assert(shown == "Remercie Brenna tout bas.", shown)
assert(#FRP.errors == 0, table.concat(FRP.errors, "\n"))
