local _, FRP = ...
local L = FRP.L

-- Gestures (docs/design.md 3.4), without their buttons (GestureFrames.lua): identity and tone, the lines, the
-- player's own gestures and replies, and the register of encounters.

local NO_REPEAT = 30 * 60            -- the player's own line is not offered again to the same person within 30 minutes
local KEEP_DAYS, MAX_ENCOUNTERS = 60, 500
FRP.COMPANION_DAYS = 3
FRP.CHAT_BYTES = 255 -- of a line said: a letter takes two in Russian, three in Korean and Chinese

---------------------------------------------------------------- Identity, status, tone

FRP.STATUSES = { "rp", "open", "hrp" }
function FRP.statusLabel(status) return L["STATUS_" .. status:upper()] end

function FRP.identity()
    local char = ForeverRPCharDB
    char.identity = char.identity or { status = "rp" }
    return char.identity
end

-- Out of character: no gesture and no reply is offered (docs/design.md 9).
function FRP.inCharacter() return FRP.identity().status ~= "hrp" end

-- The tone chosen by the player, or the one that suits the character (rendering rule 9).
function FRP.tone()
    local chosen = FRP.identity().tone
    if chosen then return chosen end
    local legend = FRP.legend
    if legend and legend.confidence >= 3 then
        if legend.law >= 0.3 and legend.good >= 0 then return "noble" end
        if legend.good <= -0.3 then return "mysterious" end
        if legend.law <= -0.3 then return "rough" end
    end
    return "jovial"
end

-- Text written by the player: no "|" (links and escape codes), trimmed, at most max bytes (whole characters).
function FRP.cleanText(text, max)
    text = (text or ""):gsub("|", ""):gsub("^%s+", ""):gsub("%s+$", "")
    if #text > max then text = text:sub(1, max):gsub("[\192-\255][\128-\191]*$", "") end
    return text
end

-- A text the player may have left empty, else nil.
function FRP.filled(text) return text ~= "" and text or nil end

---------------------------------------------------------------- Lines

-- A name in the Russian cases: genitive, dative, accusative, instrumental, prepositional (what the client declines).
local function declined(name, sex)
    local forms = { DeclineName(name, sex, 1) }
    for case = 1, 5 do forms[case] = FRP.filled(forms[case]) or name end
    return forms
end
FRP.declined = declined

-- {m|f} agrees with the target, [m|f] with one's own character; then {target}, {me}, {salutation}, {place}; {target:2}
-- is the name in the second of the cases above.
function FRP.renderGesture(line, targetSex, vars)
    local selfSex = UnitSex("player")
    line = FRP.agree(line, targetSex):gsub("%[([^%[%]|]*)|([^%[%]|]*)%]", selfSex == 3 and "%2" or "%1")
    line = line:gsub("{(%a+):?(%d?)}", function(key, case)
        if vars[key] == "{" .. key .. "}" then return nil end -- an example shown to the player keeps its markup
        if case ~= "" and DeclineName then return declined(vars[key] or "", key == "target" and targetSex or selfSex)[tonumber(case)] end
        return vars[key] or ""
    end)
    local finish = FRP.grammar().finish
    return finish and finish(line) or line
end

-- The lines the player wrote for a gesture, if any.
function FRP.ownLines(gesture)
    local own = ForeverRPCharDB.lines and ForeverRPCharDB.lines[gesture]
    return own and #own > 0 and own or nil
end

-- How many clicks a scene takes: one of the library's, or one of the player's own gestures whose lines are played in order (custom.scene).
-- Nil for any other gesture, and for a scene of a single line, which is but a gesture.
function FRP.sceneSteps(gesture)
    local custom, own = FRP.customGesture(gesture), FRP.ownLines(gesture)
    if custom then return custom.scene and own and #own > 1 and #own or nil end
    return FRP.GESTURES[gesture] and FRP.GESTURES[gesture].scene and FRP.SCENE_STEPS or nil
end

-- A few lines of a gesture of the library, to show what to write: the name stays {target}.
function FRP.exampleLines(gesture, count)
    local flags, lines = FRP.situation(gesture, { name = "", sex = 2, npc = gesture == "npc" or nil }), {}
    for i = 1, count do lines[i] = FRP.renderGesture(FRP.generate(gesture, flags), 2, { target = "{target}", me = "{me}", salutation = "{salutation}" }) end
    return lines
end

local function salutation(hour)
    local list = FRP.tr(FRP.SALUTATIONS)
    local after = list.afternoon
    if after and hour >= after[2] and hour < after[3] then return after[1] end
    return list[(hour >= 5 and hour < 18) and 1 or 2]
end

-- What {target}, {me}... stand for in a line said to this target, here and now.
local function variables(target)
    local guard = target.guard and FRP.grammar().guard
    return { target = guard and guard[target.sex == 3 and 2 or 1] or target.name,
        me = FRP.filled(FRP.identity().name) or UnitName("player"),
        item = target.gear and target.gear.name,
        place = FRP.plain(GetSubZoneText()) ~= "" and GetSubZoneText() or FRP.placeName(FRP.plain(GetZoneText())),
        salutation = salutation(GetGameTime()) }
end

FRP.NOBODY = { alone = true, name = "" } -- the target of what one does alone

local saidAt = {} -- "who\nline" -> time, in memory only
local function justSaid(target, line)
    local last = saidAt[target.name .. "\n" .. line]
    return last and time() - last <= NO_REPEAT
end

-- A line for this gesture, and what it comes from: the player's own line, or the pieces the generator put together; then what must not
-- come back (FRP.unsaid): the line, or its words when nothing else is written,
-- before any name is put in it.
-- Nothing for a gesture of the player's that lost its lines or was deleted while its button was shown.
-- aloud: something should be said in it. step: of a scene, which is new as a whole: its line is weighed with those already played.
local played = "" -- the lines of the scene under way
function FRP.chooseLine(gesture, target, aloud, step)
    local vars, own = variables(target), FRP.ownLines(gesture)
    if own then
        local fresh = {}
        for _, line in ipairs(own) do if not justSaid(target, line) then fresh[#fresh + 1] = line end end
        local pool = #fresh > 0 and fresh or own
        local raw = pool[math.random(#pool)]
        if step then raw = own[step] end
        if not raw then return nil end -- a scene shortened while it is played
        return FRP.cleanText(FRP.renderGesture(raw, target.sex, vars), FRP.CHAT_BYTES), raw
    end
    if not FRP.GESTURES[gesture] then return nil end
    local flags, before = FRP.situation(gesture, target), step and step > 1 and played or ""
    local roll = math.random() -- once: whether one speaks is not drawn again until something new is found
    local key, found = FRP.unsaid(gesture .. (step or ""), function(richer)
        local line, pieces, source
        for try = 1, 20 do -- too long for the chat: another draw, plain in the end
            if try > 10 then richer = 0 end
            if step then line, pieces = FRP.drawStep(gesture, step, flags, richer) else line, pieces = FRP.generate(gesture, flags, aloud, richer, roll) end
            if not line then return nil end
            source, line = line, FRP.renderGesture(line, target.sex, vars)
            if #(aloud and FRP.spokenPart(line) or line) <= FRP.CHAT_BYTES then break end
        end
        return before .. (aloud and FRP.spokenPart(source) or source), { line, pieces } -- the names still marks: new, whoever it is for
    end)
    if found then return found[1], found[2], key end
end

-- The tongue of one's people, besides the one the whole side speaks: { its name, id }; nil when there is none (humans, orcs).
function FRP.tongue()
    local _, common = GetDefaultLanguage()
    for i = 1, GetNumLanguages() do
        local name, id = GetLanguageByIndex(i)
        if id ~= common then return { name, id } end
    end
end
-- To one's own people, now and then, as the player chose: whoever is of another people hears it without understanding.
local TONGUE_SHARE = { none = 0, few = 0.2, some = 0.5, many = 0.8 } -- setting "tongue"
local function tongueFor(target)
    local _, race = UnitRace("player")
    return not target.npc and target.race == race and math.random() < TONGUE_SHARE[FRP.setting("tongue")] and FRP.tongue() or nil
end

-- What a click will do, chosen beforehand to be shown on hover: { line, raw, move = game emote, text = what is written, in
-- channel, tongue = in which language, kind and key, said = to be remembered (FRP.remember) }. Another tongue only goes with what is said (/say), never with a line told (/e).
-- Nothing when the gesture has no line any more.
function FRP.prepareGesture(gesture, target, step)
    local how = FRP.telling(gesture)
    local tongue = tongueFor(target)
    local line, raw, key = FRP.chooseLine(gesture, target, (how == "words" or tongue ~= nil) and not target.alone and not step, step)
    if not line then return nil end
    local scene = step and FRP.GESTURES[gesture] and FRP.GESTURES[gesture].scene -- none for a scene of the player's
    local move, words = how ~= "text" and FRP.moveFor(gesture, raw, scene and scene.moves[step]) or nil, FRP.spokenPart(line)
    local prepared = { line = line, raw = raw, move = move, text = words, channel = "SAY", kind = gesture .. (step or ""), key = key }
    if tongue and words then
        prepared.tongue = tongue
        return prepared
    end
    -- Alone, or in a scene, nothing makes sure that something is said: the line is then told, rather than a movement without a word.
    if how == "words" and (words or move and not target.alone and not step) then
        if not (target.alone or step) or type(raw) ~= "table" then return prepared end
        prepared.said = words -- words told already: the line around them is new, it is told whole
        if not words or not FRP.wasTold("words", words) then return prepared end
    end
    prepared.text, prepared.channel = line, "EMOTE"
    return prepared
end

-- A game emote aimed at someone, by name, without changing the target (PerformEmote's targetName). An NPC goes by the target
-- when it is the one; else the emote is for nobody, since its name alone may not be enough and the present target would get it.
local function perform(token, target)
    local name = target.full
    if target.alone then name = "none" end
    if target.npc then name = not (UnitExists("target") and UnitGUID("target") == target.guid) and "none" or nil end
    C_ChatInfo.PerformEmote(token, name, true)
end

-- target = { name = first name, sex, guid, full = "Name Surname" }, or FRP.NOBODY; prepared: FRP.prepareGesture. True once it is sent.
function FRP.sendGesture(target, prepared)
    if InCombatLockdown() then return end
    if C_ChatInfo.InChatMessagingLockdown() then return FRP.print("%s", L.LOCKDOWN) end
    local line, raw = prepared.line, prepared.raw
    if prepared.move then perform(prepared.move, target) end
    if prepared.text then C_ChatInfo.SendChatMessage(prepared.text, prepared.channel, prepared.tongue and prepared.tongue[2]) end
    if type(raw) == "table" then -- generated: the pieces it is made of
        FRP.markPieces(raw)
        FRP.remember(prepared.kind, prepared.key)
        if prepared.said then FRP.remember("words", prepared.said) end
        played = prepared.key
    else
        saidAt[target.name .. "\n" .. raw] = time()
    end
    FRP.meet(target.guid, target.full)
    FRP.visit(target.guid)
    FRP.greeted(target.guid)
    FRP.gestureGiven(target.guid, target.full, prepared.move)
    return true
end

-- Is your name in the text, as a whole word where words are apart, in any Russian case? Signs outside ASCII (« “ ¡ …) are
-- made spaces first: any other byte above 127 is a letter.
function FRP.namesMe(text)
    local me = UnitName("player")
    if FRP.isSecret(me) then return false end
    text = text:gsub("\194[\128-\191]", " "):gsub("\226\128[\128-\191]", " ")
    local names = { me }
    if FRP.grammar().declines and DeclineName then for _, form in ipairs(declined(me, UnitSex("player"))) do names[#names + 1] = form end end
    for _, name in ipairs(names) do
        local from, to = text:find(name, 1, true)
        while from do
            local before, after = text:sub(from - 1, from - 1), text:sub(to + 1, to + 1)
            if FRP.grammar().glued or not before:find("[%w\128-\255]") and not after:find("[%w\128-\255]") then return true end
            from, to = text:find(name, to + 1, true)
        end
    end
    return false
end

---------------------------------------------------------------- The player's own gestures

-- ForeverRPCharDB.custom = { { id = "c1", label = "...", bar = also offered with those for the target, scene = its lines are played in
-- order, a click each (Scenes.lua) } }: gestures written
-- entirely by the player (lines in ForeverRPCharDB.lines[id], like the library's). ForeverRPCharDB.replies[gesture][kind] =
-- true: a gesture, the library's or the player's, also offered in reply to that kind of received emote.
local MAX_CUSTOM = 8
function FRP.customGestures() return FRP.charTable("custom") end
function FRP.customGesture(id)
    for _, custom in ipairs(FRP.customGestures()) do if custom.id == id then return custom end end
end

-- Ids of every gesture: the library's, then the player's.
function FRP.allGestures()
    local list = {}
    for _, id in ipairs(FRP.GESTURE_ORDER) do list[#list + 1] = id end
    for _, custom in ipairs(FRP.customGestures()) do list[#list + 1] = custom.id end
    return list
end

function FRP.gestureLabel(gesture)
    if FRP.GESTURES[gesture] then return FRP.tr(FRP.GESTURES[gesture].label) end
    local custom = FRP.customGesture(gesture)
    return custom and custom.label or gesture
end

-- Icon of a gesture: its emote's, or a speech bubble for the player's own gestures.
function FRP.gestureIcon(gesture)
    local builtin = FRP.GESTURES[gesture]
    return FRP.EMOTE_ICONS[builtin and builtin.icon or "TALK"] or FRP.EMOTE_ICONS.TALK
end

function FRP.addCustomGesture(label)
    local list = FRP.customGestures()
    if #list >= MAX_CUSTOM then return nil end
    local n = 1
    while FRP.customGesture("c" .. n) do n = n + 1 end
    list[#list + 1] = { id = "c" .. n, label = FRP.cleanText(label, 40) }
    return "c" .. n
end

function FRP.removeCustomGesture(gesture)
    for i, custom in ipairs(FRP.customGestures()) do
        if custom.id == gesture then table.remove(FRP.customGestures(), i) break end
    end
    if ForeverRPCharDB.lines then ForeverRPCharDB.lines[gesture] = nil end
    if ForeverRPCharDB.replies then ForeverRPCharDB.replies[gesture] = nil end
    FRP.forgetMoves(gesture)
    for _, own in pairs(FRP.charTable("emoteReplies")) do -- the next gesture created takes the same id
        if own.gestures then own.gestures[gesture] = nil end
    end
end

function FRP.setReply(gesture, kind, on)
    local replies = FRP.charTable("replies")
    local kinds = replies[gesture] or {}
    kinds[kind] = on or nil
    replies[gesture] = next(kinds) and kinds or nil
end

function FRP.isReply(gesture, kind)
    local replies = ForeverRPCharDB.replies
    return replies ~= nil and replies[gesture] ~= nil and replies[gesture][kind] == true
end

---------------------------------------------------------------- The game's emotes

-- Emote tokens used by the replies: checked once against the client's list (EMOTEn_TOKEN), missing ones logged.
-- FRP.EMOTES: every emote the client can perform, sorted by label (choices offered in the settings).
-- FRP.EMOTE_COMMANDS: their slash commands.
FRP.EMOTES, FRP.EMOTE_COMMANDS = {}, {}
local known
function FRP.canEmote(token) return known == nil or known[token] == true end

local function checkTokens()
    known = {}
    for i = 1, MAXEMOTEINDEX or 0 do
        local token = _G["EMOTE" .. i .. "_TOKEN"]
        if token and not known[token] then
            known[token] = true
            FRP.EMOTE_COMMANDS[token] = _G["EMOTE" .. i .. "_CMD1"]
            FRP.EMOTES[#FRP.EMOTES + 1] = token
        end
    end
    if not next(known) then -- keep the replies rather than none
        known = nil
        return FRP.log("emote token list unreadable")
    end
    table.sort(FRP.EMOTES, function(a, b) return FRP.emoteLabel(a) < FRP.emoteLabel(b) end)
    local missing = {}
    for token in pairs(FRP.EMOTE_LABELS) do
        if not known[token] then
            FRP.EMOTE_LABELS[token] = nil
            missing[#missing + 1] = token
        end
    end
    if #missing > 0 then
        table.sort(missing)
        FRP.log("emote tokens missing: %s", table.concat(missing, " "))
    end
end

-- Label of a game emote: ours, or the client's slash command ("/signe" -> "Signe").
function FRP.emoteLabel(token)
    if FRP.EMOTE_LABELS[token] then return FRP.tr(FRP.EMOTE_LABELS[token]) end
    local command = FRP.EMOTE_COMMANDS[token]
    return command and (command:gsub("^/", ""):gsub("^%l", string.upper)) or token
end

-- What a received emote looks like, for the settings: the client's text without the sender ("vous fait signe").
function FRP.receivedLabel(token)
    for _, row in ipairs(FRP.EMOTE_AT_ME) do
        if row[2] == token then
            return (row[1]:gsub("^%^", ""):gsub("%$$", ""):gsub("%(%.%-%)", "…"):gsub("%.%-", ""):gsub("%%(.)", "%1"))
        end
    end
    return token
end

-- A game emote alone, in reply to another.
function FRP.sendEmote(token, target)
    if InCombatLockdown() then return end
    if C_ChatInfo.InChatMessagingLockdown() then return FRP.print("%s", L.LOCKDOWN) end
    perform(token, target)
    FRP.meet(target.guid, target.full)
    FRP.gestureGiven(target.guid, target.full, token)
end

---------------------------------------------------------------- Replies chosen by the player

-- Two levels, the finer one wins: ForeverRPCharDB.replyEmotes[kind] (a whole kind of received emote) and
-- ForeverRPCharDB.emoteReplies[token] = { emotes = {...}, gestures = { [gesture] = true } } (one received emote).
-- Emotes: the list of the finest level set, else the library's. Gestures: the kind's, plus the received emote's.
FRP.MAX_REPLY_EMOTES = 6

local function tokenReplies(token, create)
    local byToken = FRP.charTable("emoteReplies")
    if create then byToken[token] = byToken[token] or {} end
    return token and byToken[token]
end

-- Reply emotes for a received emote (token may be nil: the kind as a whole), and the level they come from.
function FRP.replyEmotes(kind, token)
    local own = tokenReplies(token)
    if own and own.emotes then return own.emotes, "emote" end
    local byKind = ForeverRPCharDB.replyEmotes and ForeverRPCharDB.replyEmotes[kind]
    if byKind then return byKind, "kind" end
    return FRP.RESPONSE_KINDS[kind].emotes, "default"
end

-- Ticks or unticks a reply emote at the given level (token nil: the kind); copies the inherited list first.
-- Returns false when the list is full.
function FRP.setReplyEmote(kind, token, emote, on)
    local list = {}
    for _, e in ipairs((FRP.replyEmotes(kind, token))) do if e ~= emote then list[#list + 1] = e end end
    if on then
        if #list >= FRP.MAX_REPLY_EMOTES then return false end
        list[#list + 1] = emote
    end
    if token then
        tokenReplies(token, true).emotes = list
    else
        FRP.charTable("replyEmotes")[kind] = list
    end
    return true
end

-- Back to what the level above gives (token: the kind's replies; kind: the library's).
function FRP.resetReplies(kind, token)
    if token then
        if ForeverRPCharDB.emoteReplies then ForeverRPCharDB.emoteReplies[token] = nil end
    elseif ForeverRPCharDB.replyEmotes then
        ForeverRPCharDB.replyEmotes[kind] = nil
    end
end

function FRP.setTokenGesture(token, gesture, on)
    local replies = tokenReplies(token, true)
    replies.gestures = replies.gestures or {}
    replies.gestures[gesture] = on or nil
end

function FRP.isTokenGesture(token, gesture)
    local replies = tokenReplies(token)
    return replies and replies.gestures and replies.gestures[gesture] or false
end

-- Gestures offered in reply: the library's own choice, then the player's for the kind and for the received
-- emote, each once, if it has lines. No scene: whoever made the emote is not always the target.
function FRP.replyGestures(kind, token)
    local list, seen = {}, {}
    local function add(gesture)
        if gesture and not seen[gesture] and not FRP.sceneSteps(gesture) and (FRP.GESTURES[gesture] or FRP.ownLines(gesture)) then
            seen[gesture] = true
            list[#list + 1] = gesture
        end
    end
    add(FRP.RESPONSE_KINDS[kind].gesture)
    local all = FRP.allGestures()
    for _, gesture in ipairs(all) do if FRP.isReply(gesture, kind) then add(gesture) end end
    for _, gesture in ipairs(all) do if FRP.isTokenGesture(token, gesture) then add(gesture) end end
    return list
end

---------------------------------------------------------------- Encounters

-- Seen for the first time in this session, and nothing said to them yet: one may still introduce oneself.
local strangers = {}
function FRP.isStranger(guid) return strangers[guid] or not FRP.encounter(guid) end
function FRP.greeted(guid) if guid then strangers[guid] = nil end end

function FRP.meet(guid, name)
    if not guid or not name or FRP.isSecret(guid) or FRP.isSecret(name) or guid == UnitGUID("player") then return end
    if not guid:find("^Player%-") then return end -- players only: NPCs greeted are not encounters
    local db, today = ForeverRPCharDB.encounters, FRP.today()
    if not db[guid] then strangers[guid] = true end
    local e = db[guid] or { first = time(), days = 0 }
    if e.lastDay ~= today then e.days, e.lastDay = e.days + 1, today end
    e.last, e.name, e.zone = time(), name, FRP.placeName(FRP.plain(GetZoneText()))
    db[guid] = e
end

function FRP.encounter(guid)
    if not guid or FRP.isSecret(guid) then return nil end
    return ForeverRPCharDB.encounters[guid]
end

-- The NPCs one goes back to: ForeverRPCharDB.regulars[creature id] = { days, lastDay, last, away = days gone by before the latest visit }.
-- One visit a day; away says nothing of today until the visit is counted (lastDay). Guards are counted like the others, although hundreds
-- of them share an id: it is for who reads this to leave them out.
function FRP.visit(guid)
    local id = not FRP.isSecret(guid) and FRP.creatureId(guid)
    if not id then return end
    local regulars, today, now = FRP.charTable("regulars"), FRP.today(), time()
    local r = regulars[id] or { days = 0 }
    if r.lastDay ~= today then
        r.away = r.last and math.floor((now - r.last) / 86400) or 0
        r.days, r.lastDay = r.days + 1, today
    end
    r.last = now
    regulars[id] = r
end
-- What that makes of them: someone one goes back to (three different days), and whether one had been away for long.
local LONG_AWAY = 30
function FRP.regular(guid)
    local id = not FRP.isSecret(guid) and FRP.creatureId(guid)
    local r = id and ForeverRPCharDB.regulars and ForeverRPCharDB.regulars[id]
    if not r then return false, false end
    local today = r.lastDay == FRP.today()
    local away = today and r.away or math.floor((time() - r.last) / 86400)
    local before = r.days - (today and 1 or 0) -- without today's visit
    local regular, longGone = r.days >= FRP.COMPANION_DAYS, before >= FRP.COMPANION_DAYS and away >= LONG_AWAY
    return regular, longGone
end
-- Many open their goods, their quest or their map without a word first. Before GestureFrames.lua's handler of the same events (order of the
-- .toc), which draws the line.
for _, event in ipairs({ "GOSSIP_SHOW", "QUEST_GREETING", "QUEST_DETAIL", "QUEST_PROGRESS", "QUEST_COMPLETE", "MERCHANT_SHOW", "TAXIMAP_OPENED",
    "TRAINER_SHOW", "BANKFRAME_OPENED", "AUCTION_HOUSE_SHOW", "PET_STABLE_SHOW" }) do
    FRP.on(event, function() FRP.visit(UnitGUID("npc")) end)
end

local function prune()
    local db, list, limit = ForeverRPCharDB.encounters, {}, time() - KEEP_DAYS * 24 * 3600
    for guid, e in pairs(db) do
        if e.last < limit or not guid:find("^Player%-") then db[guid] = nil else list[#list + 1] = guid end
    end
    table.sort(list, function(a, b) return db[a].last > db[b].last end)
    for i = MAX_ENCOUNTERS + 1, #list do db[list[i]] = nil end
end

-- { name, full, sex, guid } of a unit whose identity can be read, else nil.
function FRP.unitTarget(unit)
    if C_Secrets and C_Secrets.ShouldUnitIdentityBeSecret and C_Secrets.ShouldUnitIdentityBeSecret(unit) then return nil end
    local name, guid = UnitName(unit), UnitGUID(unit)
    if not name or FRP.isSecret(name) or FRP.isSecret(guid) then return nil end
    return FRP.describeTarget(unit, { name = name, full = FRP.fullName(unit) or name, sex = UnitSex(unit), guid = guid, gear = FRP.gearOf(guid) })
end

function FRP.meetUnit(unit)
    local target = FRP.unitTarget(unit)
    if target then FRP.meet(target.guid, target.full) end
end

local function lastMet(e)
    local days = math.floor((time() - e.last) / 86400)
    return days == 0 and L.TODAY or days == 1 and L.YESTERDAY or L.DAYS_AGO:format(days)
end

-- The players met, the latest first, whose name and place hold all the words of the query: a line for each. And how many there are in all.
function FRP.findPeople(query)
    local words, found, lines, all = FRP.searchWords(query), {}, {}, 0
    for _, e in pairs(ForeverRPCharDB.encounters) do
        all = all + 1
        if FRP.hasWords((e.name or "?") .. " " .. (e.zone or ""), words) then found[#found + 1] = e end
    end
    table.sort(found, function(a, b) return a.last > b.last end)
    for i, e in ipairs(found) do lines[i] = (e.name or "?") .. " - " .. (e.zone and e.zone .. (FRP.grammar().list or ", ") or "") .. lastMet(e) end
    return lines, all
end
-- Everybody is a stranger again for this character. The journal keeps its pages.
function FRP.forgetPeople()
    ForeverRPCharDB.encounters = {}
    FRP.updateGestures()
end

-- One line for another player's tooltip: when and where you last met (docs/design.md 8).
function FRP.encounterLine(guid, sex)
    local e = FRP.encounter(guid)
    if not e then return nil end
    local line = (sex == 3 and L.MET_F or L.MET_M):format(e.zone or "?", lastMet(e))
    if e.days >= FRP.COMPANION_DAYS then line = (sex == 3 and L.COMPANION_F or L.COMPANION_M) .. " " .. line end
    return line
end

-- Group members met: recorded when their identity can be read (in town, before the dungeon).
FRP.on("GROUP_ROSTER_UPDATE", function()
    local prefix, count = IsInRaid() and "raid" or "party", IsInRaid() and GetNumGroupMembers() or GetNumGroupMembers() - 1
    for i = 1, count do
        FRP.meetUnit(prefix .. i)
        local e = FRP.encounter(UnitGUID(prefix .. i))
        if e then e.close = true end
    end
end)

FRP.on("PLAYER_LOGIN", function()
    prune()
    checkTokens()
end)
