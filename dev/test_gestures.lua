-- Replies to emotes, the gesture panel and the encounters, against the client's own emote texts (frFR).
local FRP = FRP_NS
fire("ADDON_LOADED", "ForeverRP")
fire("PLAYER_LOGIN")
fire("PLAYER_ENTERING_WORLD")
runTimers()
local ALDRIC = "Player-1-0002"
local function emote(text, sender, guid) fire("CHAT_MSG_TEXT_EMOTE", text, sender, "", "", "", "", 0, 0, "", 0, 42, guid) end
local function labels()
    local out = {}
    if not ForeverRPBar:IsShown() then return "" end
    for _, b in ipairs(ForeverRPBar.buttons) do if b:IsShown() then out[#out + 1] = b.entry.label end end
    return table.concat(out, ", ")
end
local function button(i) return ForeverRPBar.buttons[i] end
local function click(b) b.scripts.OnClick(b) runTimers() end
local everybody = UnitExists
function UnitExists(unit) return unit ~= "target" end -- nobody targeted for now

-- An emote aimed at you: the reply bubble, the encounter recorded.
emote("Aldric Ventegris vous fait signe.", "Aldric Ventegris", ALDRIC)
assert(labels() == "Faire signe, S'incliner, Saluer …, Ignorer", labels())
assert(ForeverRPCharDB.encounters[ALDRIC].name == "Aldric Ventegris" and ForeverRPCharDB.encounters[ALDRIC].days == 1)
click(button(1))
assert(emotesDone[1].token == "WAVE" and emotesDone[1].target == "Aldric Ventegris", "reply aimed at the sender by name")
-- The gesture line, put together by the generator (test_generator.lua).
assert(labels() == "", "answered")
emote("Aldric Ventegris vous fait signe.", "Aldric Ventegris", ALDRIC)
local preview = button(3).entry.preview
assert(preview:find("^%u"), "the tooltip reads as a sentence: " .. preview)
local line = preview:sub(1, 1):lower() .. preview:sub(2) -- what is said stays in lower case, after the name
assert(line:find("Aldric", 1, true) and not line:find("[{}%[%]|]"), line)
click(button(3))
assert(chatSent[#chatSent].text == line and chatSent[#chatSent].kind == "EMOTE")
-- Not offered again to her within 30 minutes.
local again = FRP.chooseLine("greet", { name = "Aldric", sex = 3 })
assert(again ~= line, "no repeat")

-- Not aimed at you, your own emote, a secret text: nothing.
emote("Aldric Ventegris fait signe à Bob.", "Aldric Ventegris", "Player-1-0003")
emote("Vous faites signe à Aldric Ventegris.", "Borin Stonehand", "Player-1-0001")
emote(secretwrap("Aldric Ventegris vous fait signe."), "Aldric Ventegris", ALDRIC)
assert(labels() == "" and ForeverRPCharDB.encounters["Player-1-0003"] == nil)

-- A threat gets a cold answer; an /e line naming you gets the default reply.
emote("Aldric Ventegris vous menace d'un sort cruel.", "Aldric Ventegris", ALDRIC) -- the client's own text
assert(labels() == "Toiser, Hausser les épaules, Ignorer", labels())
now = now + 10
fire("CHAT_MSG_EMOTE", "pose une main sur l'épaule de Borin.", "Aldric Ventegris", "", "", "", "", 0, 0, "", 0, 43, ALDRIC)
assert(labels() == "Acquiescer, Sourire, Ignorer", labels())

-- Praise: thanks, with the thanks line.
emote("Brenna Clairval fait votre éloge.", "Brenna Clairval", "Player-1-0007")
assert(labels() == "Remercier, S'incliner, Remercier …, Ignorer", labels())

-- The player's own gesture, offered in reply to smiles; a library gesture added to jokes.
local own = FRP.addCustomGesture("Clin d'œil")
ForeverRPCharDB.lines = { [own] = { "cligne de l'œil vers {target}." } }
FRP.setReply(own, "kindness", true)
emote("Aldric Ventegris vous sourit.", "Aldric Ventegris", ALDRIC)
assert(labels() == "Sourire, Rougir, Clin d'œil …, Ignorer", labels())
assert(button(3).entry.preview == "Cligne de l'œil vers Aldric.")
assert(FRP.sentence("ôte son chapeau.") == "Ôte son chapeau." and FRP.sentence("« Salut »") == "« Salut »")
FRP.setReply("toast", "joke", true)
emote("Aldric Ventegris vous dit une blague.", "Aldric Ventegris", ALDRIC)
assert(labels() == "Rire, Sourire en coin, Lever son verre …, Ignorer", labels())
FRP.removeCustomGesture(own)
assert(not FRP.isReply(own, "kindness") and #FRP.customGestures() == 0)
ForeverRPCharDB.lines = nil

-- Out of character or in combat: recorded, but no bubble.
FRP.identity().status = "hrp"
FRP.updateGestures()
emote("Aldric Ventegris vous sourit.", "Aldric Ventegris", ALDRIC)
assert(labels() == "")
FRP.identity().status = "rp"
emote("Aldric Ventegris vous sourit.", "Aldric Ventegris", ALDRIC)
InCombatLockdown = function() return true end
fire("PLAYER_REGEN_DISABLED")
emote("Aldric Ventegris vous sourit.", "Aldric Ventegris", ALDRIC)
assert(labels() == "")
InCombatLockdown = function() return false end

-- Target: a stranger at the inn, in your group.
unitName, unitGUID, resting, inParty = "Brenna", "Player-1-0005", true, true
UnitExists = everybody
fire("PLAYER_TARGET_CHANGED")
assert(labels() == "Se présenter, Lever son verre, Avant le combat, Après le combat, Remercier, Prendre congé, Partager un verre", labels())
assert(ForeverRPBar.title.text == "Brenna")
local first = button(1)
GameTooltip.lines = {}
first.scripts.OnEnter(first)
assert(GameTooltip.lines[1] == "Se présenter" and GameTooltip.lines[2] == first.entry.preview)
-- Two clicks in a row: two different lines, each the one the tooltip announced.
local announced = {}
for i = 1, 2 do
    announced[i] = first.entry.preview
    first.scripts.OnClick(first)
    assert(FRP.sentence(chatSent[#chatSent].text) == announced[i])
end
assert(announced[1] ~= announced[2], "the line changes after a click")
assert(first.icon.texture and first.entry.preview:find("Brenna"), "icon and line in the tooltip")
assert(ForeverRPCharDB.encounters["Player-1-0005"], "met once targeted")
resting, inParty = false, false
fire("PLAYER_TARGET_CHANGED")
assert(labels() == "Saluer, Remercier, Prendre congé", labels())
ForeverRPCharDB.encounters["Player-1-0005"].days = 3
fire("PLAYER_TARGET_CHANGED")
assert(labels():find("^Retrouvailles"), "a companion is welcomed back")
-- An enemy: no gestures.
friendly = false
fire("PLAYER_TARGET_CHANGED")
assert(labels() == "")
friendly = true
-- Talking to an NPC that is not your target: greeted, but not an encounter (players only).
unitName, unitGUID = "Brandur Ironhammer", "Creature-0-1-0-1-5149-0000000001"
UnitIsPlayer = function() return false end
fire("GOSSIP_SHOW")
assert(ForeverRPBar.source == FRP.gestureSources.npc)
assert(labels() == "Saluer, Remercier, Prendre congé")
click(button(1))
fire("GOSSIP_CLOSED")
-- The same NPC as your target.
fire("PLAYER_TARGET_CHANGED")
assert(labels() == "Saluer, Remercier, Prendre congé" and ForeverRPBar.source == FRP.gestureSources.target)
UnitIsPlayer = function() return true end
assert(ForeverRPCharDB.encounters[unitGUID] == nil)
-- NPCs recorded by 0.4.0 are removed at login.
ForeverRPCharDB.encounters["Creature-0-1-0-1-1187-0000000002"] = { name = "Daryl le Jeune", last = time(), days = 1 }
fire("PLAYER_LOGIN")
assert(ForeverRPCharDB.encounters["Creature-0-1-0-1-1187-0000000002"] == nil and ForeverRPCharDB.encounters[ALDRIC])
unitName, unitGUID = "Brenna", "Player-1-0005"

-- Tone chosen by the player; agreement with one's own gender.
FRP.identity().tone = "noble"
local noble, pieces = FRP.chooseLine("thanks", { name = "Brenna", sex = 3 })
local isNoble = false
for _, act in ipairs(FRP.PIECES.fr.noble.gestures.thanks.acts) do isNoble = isNoble or act == pieces[1] end
assert(isNoble, noble)
-- Elision before a vowel, accented or not; not before a consonant.
local function say(line, name) return FRP.renderGesture(line, 2, { target = name }) end
assert(say("prend congé de {target}.", "Aldric") == "prend congé d'Aldric.")
assert(say("s'assure que {target} va bien.", "Élise") == "s'assure qu'Élise va bien.")
assert(say("prend congé de {target}.", "Brenna") == "prend congé de Brenna.")
playerSex = 3
assert(FRP.renderGesture("s'avance, l'air [ravi|ravie], vers {target}.", 2, { target = "Brenna" }) == "s'avance, l'air ravie, vers Brenna.")
playerSex = 2
-- The player's own lines replace the tone's.
ForeverRPCharDB.lines = { thanks = { "remercie {target} d'un clin d'œil." } }
assert(FRP.chooseLine("thanks", { name = "Brenna", sex = 3 }) == "remercie Brenna d'un clin d'œil.")

-- Other players' tooltip: where and when you met them.
assert(FRP.encounterLine(ALDRIC, 3) == "Déjà rencontrée : Dun Morogh, aujourd'hui.", FRP.encounterLine(ALDRIC, 3))
assert(FRP.encounterLine("Player-1-0005", 2) == "Un compagnon de route. Déjà rencontré : Dun Morogh, aujourd'hui.")

-- Player text: no "|", whole characters only.
assert(FRP.cleanText("  un |cffff0000rouge|r  ", 120) == "un cffff0000rouger")
local cut = FRP.cleanText(("é"):rep(70), 120)
assert(#cut <= 120 and cut:sub(-2) == "é")

-- The options' page of one's own lines: a new gesture, ticked for greetings, saved when one leaves the box.
local function open(name)
    local page = FRP.optionPages[name]
    page:Show()
    page.scripts.OnShow()
    return page.controls, page
end
local c, linesPage = open("lines")
c.add.scripts.OnClick()
c.checks.greeting:SetChecked(true)
c.checks.greeting.scripts.OnClick(c.checks.greeting)
c.box:SetText("ôte son chapeau devant {target}.\n\n")
c.box.scripts.OnEditFocusLost()
local mine = FRP.customGestures()[1]
assert(mine and ForeverRPCharDB.lines[mine.id][1] == "ôte son chapeau devant {target}." and FRP.isReply(mine.id, "greeting"))
-- Offered for the target too, if one wants; going to another gesture saves what was typed.
assert(not labels():find("Mon geste"))
c.onBar:SetChecked(true)
c.onBar.scripts.OnClick(c.onBar)
assert(labels():find("Mon geste 1", 1, true), labels())
-- Its lines in order: what is being typed is kept, and it is no reply any more.
c.box:SetText("ôte son bonnet.\nle remet.")
c.inOrder:SetChecked(true)
c.inOrder.scripts.OnClick(c.inOrder)
assert(FRP.sceneSteps(mine.id) == 2 and c.box.text == "ôte son bonnet.\nle remet." and c.checks.greeting.enabled == false)
c.inOrder:SetChecked(false)
c.inOrder.scripts.OnClick(c.inOrder)
assert(FRP.sceneSteps(mine.id) == nil and mine.scene == nil and c.checks.greeting.enabled)
c.box:SetText("ôte son bonnet.")
c.pick.scripts.OnClick()
assert(ForeverRPCharDB.lines[mine.id][1] == "ôte son bonnet." and c.pick.text == FRP.gestureLabel(FRP.GESTURE_ORDER[1]) .. "  >")
assert(ForeverRPCharDB.lines[FRP.GESTURE_ORDER[1]] == nil)
-- Leaving a gesture, or deleting it, with the cursor in its name: its lines never land on the next one.
local first_ = FRP.GESTURE_ORDER[1]
ForeverRPCharDB.lines[first_] = { "se présente." }
open("lines")
while c.pick.text ~= "Mon geste 1  >" do c.pick.scripts.OnClick() end
c.label:SetFocus()
c.pick.scripts.OnClick()
assert(ForeverRPCharDB.lines[first_][1] == "se présente." and c.box.text == "se présente.")
c.label:SetFocus()
c.add.scripts.OnClick()
assert(ForeverRPCharDB.lines[first_][1] == "se présente.")
c.box:SetText("éternue.")
c.label:SetFocus()
c.remove.scripts.OnClick()
assert(ForeverRPCharDB.lines[first_][1] == "se présente." and #FRP.customGestures() == 1)
ForeverRPCharDB.lines[first_] = nil
c.box:SetText("")

-- Replies chosen by the player: for a whole kind, then for one received emote (the finer level wins).
FRP.removeCustomGesture(mine.id)
local function wave() emote("Aldric Ventegris vous fait signe.", "Aldric Ventegris", ALDRIC) return labels() end
local function hail() emote("Aldric Ventegris vous salue.", "Aldric Ventegris", ALDRIC) return labels() end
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
-- The options' page of the replies: pick a kind and an emote, tick, reset.
local r = open("replies")
r.tokenPick.scripts.OnClick()
local check = r.emoteChecks().HUG
check:SetChecked(true)
check.scripts.OnClick(check)
local set
for token, kind in pairs(FRP.EMOTE_KIND) do
    local emotes, level = FRP.replyEmotes(kind, token)
    if kind == "greeting" and level == "emote" then for _, e in ipairs(emotes) do if e == "HUG" then set = token end end end
end
assert(set, "the emote picked in the page got its own replies")
local g = r.gestureChecks().thanks
g:SetChecked(true)
g.scripts.OnClick(g)
r.reset.scripts.OnClick()
r.kindPick.scripts.OnClick()
-- Going through the replies makes no new checkbox.
local boxes = r.gestureChecks().thanks
for _ = 1, 5 do r.kindPick.scripts.OnClick() end
assert(r.gestureChecks().thanks == boxes)

-- A gesture of one's own deleted while the bar shows it: its line is said once, then nothing, and the next gesture
-- does not inherit its replies.
ForeverRPCharDB.lines = {}
local gone = FRP.addCustomGesture("Clin d'œil")
ForeverRPCharDB.lines[gone] = { "cligne de l'œil vers {target}." }
FRP.setTokenGesture("WAVE", gone, true)
wave()
local winks
for _, b in ipairs(ForeverRPBar.buttons) do if b.entry.label == "Clin d'œil …" then winks = b end end
FRP.removeCustomGesture(gone)
local before = #chatSent
winks.scripts.OnClick(winks)
assert(#chatSent == before + 1 and not ForeverRPBar:IsShown(), "a double click reaches nothing")
runTimers()
assert(FRP.addCustomGesture("Autre") == gone and not FRP.isTokenGesture("WAVE", gone))
-- A gesture named like an id does not lend it.
FRP.customGestures()[1].label = gone
assert(FRP.addCustomGesture("Encore") ~= gone)
while FRP.customGestures()[1] do FRP.removeCustomGesture(FRP.customGestures()[1].id) end

-- One's own line, longer than the chat allows once the place is in.
ForeverRPCharDB.lines = { thanks = { ("é"):rep(60) .. " {place} {place} {place} {place} {place} {place} {place}" } }
assert(#FRP.chooseLine("thanks", { name = "Brenna", sex = 3 }) <= 255)

-- A new line saved in the page is on the bar at once.
open("lines")
while c.pick.text ~= FRP.gestureLabel("thanks") .. "  >" do c.pick.scripts.OnClick() end
c.box:SetText("remercie {target} tout bas.")
linesPage.scripts.OnHide()
local shown
for _, b in ipairs(ForeverRPBar.buttons) do if b:IsShown() and b.entry.label == "Remercier" then shown = b.entry.preview end end
assert(shown == "Remercie Brenna tout bas.", shown)
assert(#FRP.errors == 0, table.concat(FRP.errors, "\n"))

-- A stranger stays one until something is said to them, whatever refreshes the bar meanwhile, or if they waved first.
ForeverRPCharDB.lines = {}
FRP.identity().tone = nil
unitName, unitGUID = "Orik", "Player-1-0042"
fire("PLAYER_TARGET_CHANGED")
fire("PLAYER_REGEN_DISABLED")
fire("PLAYER_REGEN_ENABLED")
assert(labels():find("^Se présenter"), labels())
unitName, unitGUID = "Mara", "Player-1-0043"
FRP.meet(unitGUID, "Mara")
fire("PLAYER_TARGET_CHANGED")
assert(labels():find("^Se présenter"), labels())
click(button(1))
FRP.updateGestures()
assert(labels():find("^Saluer"), labels())
-- Chat locked by the client: said so, and it does not count as said.
local locked, told = C_ChatInfo.InChatMessagingLockdown, #chatSent
unitName, unitGUID = "Lena", "Player-1-0044"
fire("PLAYER_TARGET_CHANGED")
C_ChatInfo.InChatMessagingLockdown = function() return true end
click(button(1))
assert(#chatSent == told and FRP.isStranger("Player-1-0044"))
C_ChatInfo.InChatMessagingLockdown = locked
-- A name of its own for each new gesture.
for _ = 1, 3 do c.add.scripts.OnClick() end
FRP.removeCustomGesture(FRP.customGestures()[1].id)
c.add.scripts.OnClick()
local names = {}
for _, custom in ipairs(FRP.customGestures()) do assert(not names[custom.label], custom.label) names[custom.label] = true end
assert(#FRP.errors == 0, table.concat(FRP.errors, "\n"))

---------------------------------------------------------------- Movements

ForeverRPCharDB.lines, FRP.errors = {}, {}
while FRP.customGestures()[1] do FRP.removeCustomGesture(FRP.customGestures()[1].id) end
local lena = { name = "Lena", full = "Lena Clairval", sex = 3, guid = "Player-1-0050" }
local function own(gesture, line) ForeverRPCharDB.lines[gesture] = line and { line } end
local function play(gesture, to)
    chatSent, emotesDone = {}, {}
    FRP.sendGesture(to or lena, FRP.prepareGesture(gesture, to or lena))
    return emotesDone[1] and emotesDone[1].token, chatSent[1]
end
-- By default the movement, aimed at the person, then the whole line; the movement suits the words of the line, not what is said.
own("greet", "lève la main vers {target} : « Tête de bois ! »")
local move, said = play("greet")
assert(move == "HAIL" and emotesDone[1].target == "Lena Clairval" and said.kind == "EMOTE" and said.text:find("^lève la main vers Lena"))
for line, expected in pairs({ ["hoche la tête vers {target}."] = "NOD", ["s'incline devant {target}."] = "BOW", ["lève sa chope vers {target}."] = "DRINK",
    ["applaudit {target}."] = "CLAP", ["exécute une révérence devant {target}."] = "BOW" }) do
    own("greet", line)
    assert(play("greet") == expected, line)
end
-- The spoken words alone, aloud; the movement alone when there is none; a gesture without movement nor words is told whole.
ForeverRPDB.settings = { telling = "words" }
own("greet", "lève la main vers {target} : « Salut, {target} ! »")
move, said = play("greet")
assert(move == "HAIL" and said.kind == "SAY" and said.text == "Salut, Lena !")
own("greet", "lève la main vers {target}.")
move, said = play("greet")
assert(move == "HAIL" and said == nil)
local mine_ = FRP.addCustomGesture("Songe")
own(mine_, "regarde au loin.")
move, said = play(mine_)
assert(move == nil and said.kind == "EMOTE" and said.text == "regarde au loin.")
own("greet", nil)
local spoken = 0
for _ = 1, 60 do play("greet") if chatSent[1] then assert(chatSent[1].kind == "SAY" and not chatSent[1].text:find("[«»]")) spoken = spoken + 1 end end
assert(spoken > 50, spoken .. " of 60 lines with something to say")
-- As before: the line with /e, and the character stays still. A gesture set apart wins over the general setting.
ForeverRPDB.settings.telling = "text"
move, said = play("thanks")
assert(move == nil and said.kind == "EMOTE")
local m = open("moves")
assert(m.current.text == FRP.L.MOVES_NONE and m.tell.text == "Selon Gestes : Phrase entière, sans mouvement  >")
while m.pick.text ~= "Remercier  >" do m.pick.scripts.OnClick() end
m.tell.scripts.OnClick()
assert(ForeverRPCharDB.telling.thanks == "full" and m.current.text:find("Remercier"))
assert(play("thanks") and play("greet") == nil)
-- Emotes of one's own choosing: one of them each time, whatever the line; none ticked: back to the addon's.
for _, token in ipairs({ "KNEEL", "CHEER" }) do
    m.checks[token]:SetChecked(true)
    m.checks[token].scripts.OnClick(m.checks[token])
end
assert(m.current.text:find("Votre choix") and #ForeverRPCharDB.moves.thanks == 2)
local drawn = {}
for _ = 1, 60 do drawn[play("thanks")] = true end
assert(drawn.KNEEL and drawn.CHEER and not drawn.THANK)
m.reset.scripts.OnClick()
assert(ForeverRPCharDB.moves.thanks == nil and ForeverRPCharDB.telling.thanks == nil)
ForeverRPDB.settings = nil
-- A gesture deleted leaves nothing to the next one with the same id.
FRP.setMove(mine_, "BOW", true)
FRP.removeCustomGesture(mine_)
assert(FRP.ownMoves(mine_) == nil)
-- The tooltip announces what the click does; an NPC who is the target is not named, one who is not is.
unitName, unitGUID = "Lena", "Player-1-0050"
fire("PLAYER_TARGET_CHANGED")
GameTooltip.lines = {}
button(1).scripts.OnEnter(button(1))
assert(GameTooltip.lines[3] == FRP.L.MOVE_SHOWN:format(FRP.emoteLabel(button(1).entry.move)), GameTooltip.lines[3])
local keeper = { name = "Gwenna", full = "Gwenna", sex = 3, guid = "Player-1-0050", npc = true }
play("npc", keeper)
assert(emotesDone[1].target == nil)
keeper.guid = "Creature-0-1"
play("npc", keeper)
assert(emotesDone[1].target == "none", "for nobody, never for the present target")
-- Someone else's Forever RP sends a movement, then a line that names you: one gesture, answered as the movement asks.
now = now + 60
emote("Aldric Ventegris vous remercie.", "Aldric Ventegris", ALDRIC)
local asked = FRP.gestureSources.reply
fire("CHAT_MSG_EMOTE", "serre la main de Borin.", "Aldric Ventegris", "", "", "", "", 0, 0, "", 0, 43, ALDRIC)
assert(asked and FRP.gestureSources.reply == asked)
now = now + 5
fire("CHAT_MSG_EMOTE", "serre la main de Borin.", "Aldric Ventegris", "", "", "", "", 0, 0, "", 0, 43, ALDRIC)
assert(FRP.gestureSources.reply ~= asked)
now = now + 60 -- two people at once: each line goes with its own movement
emote("Aldric Ventegris vous remercie.", "Aldric Ventegris", ALDRIC)
emote("Brenna Clairval vous fait signe.", "Brenna Clairval", "Player-1-0007")
asked = FRP.gestureSources.reply
fire("CHAT_MSG_EMOTE", "serre la main de Borin.", "Aldric Ventegris", "", "", "", "", 0, 0, "", 0, 43, ALDRIC)
assert(asked.title:find("Brenna") and FRP.gestureSources.reply == asked)
-- The player's own words: any quotation marks, several speeches, refusals, names and markup that must not count.
for line, expected in pairs({ ['lève la main vers {target} : "Tête de bois !"'] = "HAIL", ["salue {target} : “Hoche donc !”"] = "HAIL", ["secoue la tête."] = "NO",
    ["fait non de la tête."] = "NO", ["accueille {target} d'une robuste étreinte."] = "HAIL", ["coupe la parole à {target}."] = "HAIL",
    ["s’incline devant {target}."] = "BOW", ["regarde {salutation}."] = "HAIL" }) do
    own("greet", line)
    local got = play("greet")
    assert(got == expected, line .. " " .. tostring(got))
end
for line, words in pairs({ ['dit : "Salut !"'] = "Salut !", ["dit : «\194\160Salut\194\160!\194\160»"] = "Salut !", ["dit “Oui”, puis « Non »."] = "Oui Non", ["dit „Ja“."] = "Ja" }) do
    assert(FRP.spokenPart(line) == words, line)
end
assert(FRP.spokenPart("n'a rien à dire") == nil and FRP.spokenPart('un " seul') == nil)
own("greet", nil)
-- The chat locked: a game emote is held back too. A hostile movement of one's own makes no acquaintance.
C_ChatInfo.InChatMessagingLockdown = function() return true end
emotesDone = {}
FRP.sendEmote("WAVE", lena)
assert(#emotesDone == 0)
C_ChatInfo.InChatMessagingLockdown = locked
-- Someone one has not spoken to is a stranger for the lines too.
FRP.meet("Player-1-0060", "Orik")
ForeverRPCharDB.encounters["Player-1-0060"].first = time() - 7200
local flags = FRP.situation("present", { name = "Orik", sex = 2, guid = "Player-1-0060" })
assert(flags.stranger and not flags.known)
-- The NPCs one goes back to: a visit a day, and how long one had been away.
do
    local at, day, guid, date_, time_ = 1797850000, "2026-12-21", unitGUID, date, time
    function time() return at end
    function date(format) return format == "%Y-%m-%d" and day or "2026-12-21 12:00:00" end
    local function known() return ForeverRPCharDB.regulars and ForeverRPCharDB.regulars[1247] end
    ForeverRPCharDB.regulars = nil
    for _, other in ipairs({ "Player-1-0002", "GameObject-0-1-2-3-1247-00", "Item-1-0-400", secretwrap("Creature-0-1-2-3-1247-00") }) do
        unitGUID = other
        fire("QUEST_DETAIL")
    end
    unitGUID = nil
    fire("QUEST_DETAIL")
    assert(next(ForeverRPCharDB.regulars or {}) == nil, "a player, an object, an item, a secret, nobody")
    unitGUID = "Creature-0-1-2-3-1247-00"
    fire("GOSSIP_SHOW")
    unitGUID = "Creature-0-1-2-3-1247-01" -- the same one, come back to the world
    fire("MERCHANT_SHOW")
    assert(known().days == 1 and known().away == 0 and known().lastDay == day)
    at, day = at + 40 * 86400, "2027-01-30"
    fire("GOSSIP_SHOW")
    fire("QUEST_GREETING")
    assert(known().days == 2 and known().away == 40, "still told after the visit itself is written down")
    at, day = at + 86400, "2027-01-31"
    FRP.sendGesture({ name = "Innkeeper", full = "Innkeeper", npc = true, guid = unitGUID }, { line = "salue.", raw = "salue.", text = "salue.", channel = "EMOTE" })
    assert(known().days == 3 and known().away == 1)
    -- An evening that goes past midnight is one day.
    function date(format, when) return format == "%Y-%m-%d" and (when and when < at and "2027-02-02" or "2027-02-03") or "" end
    ForeverRPCharDB.regulars = nil
    fire("GOSSIP_SHOW")
    assert(known().lastDay == "2027-02-02", "the day changes at 5 in the morning")
    unitGUID, date, time = guid, date_, time_
    fire("GOSSIP_CLOSED")
end
assert(#FRP.errors == 0, table.concat(FRP.errors, "\n"))
