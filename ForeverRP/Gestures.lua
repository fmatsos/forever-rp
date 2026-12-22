local _, FRP = ...
local L = FRP.L

-- Gestures (docs/conception.md 3.4): reply in one click to an emote aimed at you, the gesture library, the panel of
-- gestures for the target or a talking NPC, and the register of encounters. Plain buttons only: the probe showed
-- that one click sends an emote or an /e line without a secure button (out of combat, out of instances).

local NO_REPEAT = 30 * 60            -- the same line is not offered again to the same person within 30 minutes
local BUBBLE_TIME = 20
local KEEP_DAYS, MAX_ENCOUNTERS, COMPANION_DAYS = 60, 500, 3
FRP.COMPANION_DAYS = COMPANION_DAYS
local MAX_PANEL = 6
local CHAT_BYTES = 255 -- a letter takes two in Russian, three in Korean and Chinese

---------------------------------------------------------------- Identity, status, tone

function FRP.identity()
    local char = ForeverRPCharDB
    char.identity = char.identity or { status = "rp" }
    return char.identity
end

-- Out of character: no reply bubble, no panel (docs/conception.md 9).
function FRP.inCharacter() return FRP.identity().status ~= "hrp" end

-- The tone chosen by the player, or the one that suits the character (rendering rule 9).
function FRP.tone()
    local chosen = FRP.identity().tone
    if chosen then return chosen end
    local legend = FRP.legend
    if legend and legend.confidence >= 3 then
        if legend.law >= 0.3 and legend.good >= 0 then return "noble" end
        if legend.good <= -0.3 then return "mysterious" end
        if legend.law <= -0.3 then return "rustre" end
    end
    return "jovial"
end

-- Text written by the player: no "|" (links and escape codes), trimmed, at most max bytes (whole characters).
function FRP.cleanText(text, max)
    text = (text or ""):gsub("|", ""):gsub("^%s+", ""):gsub("%s+$", "")
    if #text > max then text = text:sub(1, max):gsub("[\192-\255][\128-\191]*$", "") end
    return text
end

---------------------------------------------------------------- Lines

-- A name in the Russian cases: genitive, dative, accusative, instrumental, prepositional (what the client declines).
local function declined(name, sex)
    local forms = { DeclineName(name, sex, 1) }
    for case = 1, 5 do forms[case] = forms[case] or name end
    return forms
end

-- {m|f} agrees with the target, [m|f] with one's own character; then {cible}, {moi}, {salutation}, {lieu}; {cible:2}
-- is the name in the second of the cases above.
function FRP.renderGesture(line, targetSex, vars)
    local selfSex = UnitSex("player")
    line = line:gsub("{([^{}|]*)|([^{}|]*)}", function(m, f) if targetSex == 3 then return f end return m end)
    line = line:gsub("%[([^%[%]|]*)|([^%[%]|]*)%]", function(m, f) if selfSex == 3 then return f end return m end)
    line = line:gsub("{(%a+):?(%d?)}", function(key, case)
        if vars[key] == "{" .. key .. "}" then return nil end -- an example shown to the player keeps its markup
        if case ~= "" and DeclineName then return declined(vars[key] or "", key == "cible" and targetSex or selfSex)[tonumber(case)] end
        return vars[key] or ""
    end)
    local finish = FRP.grammar().finish
    return finish and finish(line) or line
end

-- The lines the player wrote for a gesture, if any.
local function ownLines(gesture)
    local own = ForeverRPCharDB.lines and ForeverRPCharDB.lines[gesture]
    return own and #own > 0 and own or nil
end

-- A few lines of a gesture of the library, to show what to write: the name stays {cible}.
function FRP.exampleLines(gesture, count)
    local flags, lines = FRP.situation(gesture, { name = "", sex = 2, npc = gesture == "npc" or nil }), {}
    for i = 1, count do lines[i] = FRP.renderGesture(FRP.generate(gesture, flags), 2, { cible = "{cible}", moi = "{moi}", salutation = "{salutation}" }) end
    return lines
end

---------------------------------------------------------------- The player's own gestures

-- ForeverRPCharDB.custom = { { id = "c1", label = "..." } }: gestures written entirely by the player (lines in
-- ForeverRPCharDB.lines[id], like the library's). ForeverRPCharDB.replies[gesture][kind] = true: a gesture, the
-- library's or the player's, also offered in reply to that kind of received emote.
local MAX_CUSTOM = 8
function FRP.customGestures()
    ForeverRPCharDB.custom = ForeverRPCharDB.custom or {}
    return ForeverRPCharDB.custom
end

function FRP.gestureLabel(gesture)
    if FRP.GESTURES[gesture] then return FRP.tr(FRP.GESTURES[gesture].label) end
    for _, custom in ipairs(FRP.customGestures()) do
        if custom.id == gesture then return custom.label end
    end
    return gesture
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
    while FRP.gestureLabel("c" .. n) ~= "c" .. n do n = n + 1 end
    list[#list + 1] = { id = "c" .. n, label = FRP.cleanText(label, 40) }
    return "c" .. n
end

function FRP.removeCustomGesture(gesture)
    for i, custom in ipairs(FRP.customGestures()) do
        if custom.id == gesture then table.remove(FRP.customGestures(), i) break end
    end
    if ForeverRPCharDB.lines then ForeverRPCharDB.lines[gesture] = nil end
    if ForeverRPCharDB.replies then ForeverRPCharDB.replies[gesture] = nil end
end

function FRP.setReply(gesture, kind, on)
    ForeverRPCharDB.replies = ForeverRPCharDB.replies or {}
    local kinds = ForeverRPCharDB.replies[gesture] or {}
    kinds[kind] = on or nil
    ForeverRPCharDB.replies[gesture] = next(kinds) and kinds or nil
end

function FRP.isReply(gesture, kind)
    local replies = ForeverRPCharDB.replies
    return replies ~= nil and replies[gesture] ~= nil and replies[gesture][kind] == true
end

---------------------------------------------------------------- Replies chosen by the player

-- Two levels, the finer one wins: ForeverRPCharDB.replyEmotes[kind] (a whole kind of received emote) and
-- ForeverRPCharDB.emoteReplies[token] = { emotes = {...}, gestures = { [gesture] = true } } (one received emote).
-- Emotes: the list of the finest level set, else the library's. Gestures: the kind's, plus the received emote's.
FRP.MAX_REPLY_EMOTES = 6

local function tokenReplies(token, create)
    ForeverRPCharDB.emoteReplies = ForeverRPCharDB.emoteReplies or {}
    local replies = token and ForeverRPCharDB.emoteReplies[token]
    if not replies and create then
        replies = {}
        ForeverRPCharDB.emoteReplies[token] = replies
    end
    return replies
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
        ForeverRPCharDB.replyEmotes = ForeverRPCharDB.replyEmotes or {}
        ForeverRPCharDB.replyEmotes[kind] = list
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
    return replies ~= nil and replies.gestures ~= nil and replies.gestures[gesture] == true
end

-- Label of a game emote: ours, or the client's slash command ("/signe" -> "Signe").
function FRP.emoteLabel(token)
    if FRP.EMOTE_LABELS[token] then return FRP.tr(FRP.EMOTE_LABELS[token]) end
    local command = FRP.EMOTE_COMMANDS and FRP.EMOTE_COMMANDS[token]
    return command and (command:gsub("^/", ""):gsub("^%l", string.upper)) or token
end

-- What a received emote looks like, for the settings: the client's text without the sender ("vous fait signe").
function FRP.receivedLabel(token)
    for _, row in ipairs(FRP.EMOTE_AT_ME or {}) do
        if row[2] == token then
            return (row[1]:gsub("^%^", ""):gsub("%$$", ""):gsub("%(%.%-%)", "…"):gsub("%.%-", ""):gsub("%%(.)", "%1"))
        end
    end
    return token
end

-- Gestures offered in reply: the library's own choice, then the player's for the kind and for the received
-- emote, each once, if it has lines.
function FRP.replyGestures(kind, token)
    local list, seen = {}, {}
    local function add(gesture)
        if gesture and not seen[gesture] and (FRP.GESTURES[gesture] or ownLines(gesture)) then
            seen[gesture] = true
            list[#list + 1] = gesture
        end
    end
    add(FRP.RESPONSE_KINDS[kind].gesture)
    for _, gesture in ipairs(FRP.GESTURE_ORDER) do if FRP.isReply(gesture, kind) then add(gesture) end end
    for _, custom in ipairs(FRP.customGestures()) do if FRP.isReply(custom.id, kind) then add(custom.id) end end
    if token then
        for _, gesture in ipairs(FRP.GESTURE_ORDER) do if FRP.isTokenGesture(token, gesture) then add(gesture) end end
        for _, custom in ipairs(FRP.customGestures()) do if FRP.isTokenGesture(token, custom.id) then add(custom.id) end end
    end
    return list
end

local function salutation(hour)
    local list = FRP.tr(FRP.SALUTATIONS)
    local after = list.afternoon
    if after and hour >= after[2] and hour < after[3] then return after[1] end
    return list[(hour >= 5 and hour < 18) and 1 or 2]
end

local recent = {} -- "who\nline" -> time, in memory only
function FRP.chooseLine(gesture, target)
    local myName = FRP.identity().name
    local vars = { cible = target.guard and FRP.grammar().guard and FRP.grammar().guard[target.sex == 3 and 2 or 1] or target.name, lieu = FRP.plain(GetSubZoneText()) ~= "" and GetSubZoneText() or GetZoneText(),
        moi = myName and myName ~= "" and myName or UnitName("player"),
        salutation = salutation(GetGameTime()) }
    local lines, fresh = ownLines(gesture), {}
    if not lines and FRP.generatorPieces(gesture) then
        local flags, line, pieces = FRP.situation(gesture, target), nil, nil
        for try = 1, 20 do -- a line already said to this person, or too long for the chat: another draw
            line, pieces = FRP.generate(gesture, flags)
            line = FRP.renderGesture(line, target.sex, vars)
            local last = recent[target.name .. "\n" .. line]
            if #line <= CHAT_BYTES and (try > 10 or not last or time() - last > NO_REPEAT) then break end
        end
        return line, pieces
    end
    lines = lines or {}
    for _, line in ipairs(lines) do
        local last = recent[target.name .. "\n" .. line]
        if not last or time() - last > NO_REPEAT then fresh[#fresh + 1] = line end
    end
    local pool = #fresh > 0 and fresh or lines
    local raw = pool[math.random(#pool)]
    return FRP.renderGesture(raw, target.sex, vars), raw
end

-- target = { name = first name, sex, guid, full = "Name Surname" }; line chosen beforehand (shown on hover).
function FRP.sendGesture(target, line, raw)
    if InCombatLockdown() then return end
    C_ChatInfo.SendChatMessage(line, "EMOTE")
    if type(raw) == "table" then -- generated: the pieces it is made of
        FRP.markPieces(raw)
        raw = line
    end
    recent[target.name .. "\n" .. raw] = time()
    FRP.meet(target.guid, target.full)
end

-- A game emote aimed at someone, by name, without changing the target (PerformEmote's targetName).
function FRP.sendEmote(token, target)
    if InCombatLockdown() then return end
    C_ChatInfo.PerformEmote(token, target.full)
    FRP.meet(target.guid, target.full)
end

---------------------------------------------------------------- Encounters

function FRP.meet(guid, name)
    if not guid or not name or FRP.isSecret(guid) or FRP.isSecret(name) or guid == UnitGUID("player") then return end
    if not guid:find("^Player%-") then return end -- players only: NPCs greeted from the panel are not encounters
    local db, today = ForeverRPDB.encounters, date("%Y-%m-%d")
    local e = db[guid] or { first = time(), days = 0 }
    if e.lastDay ~= today then e.days, e.lastDay = e.days + 1, today end
    e.last, e.name, e.zone = time(), name, FRP.plain(GetZoneText())
    db[guid] = e
end

function FRP.encounter(guid)
    if not guid or FRP.isSecret(guid) then return nil end
    return ForeverRPDB.encounters[guid]
end

local function prune()
    local db, list, limit = ForeverRPDB.encounters, {}, time() - KEEP_DAYS * 24 * 3600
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
    return FRP.describeTarget(unit, { name = name, full = FRP.fullName(unit) or name, sex = UnitSex(unit), guid = guid })
end

-- One line for another player's tooltip: when and where you last met (docs/conception.md 8).
function FRP.encounterLine(guid, sex)
    local e = FRP.encounter(guid)
    if not e then return nil end
    local days = math.floor((time() - e.last) / 86400)
    local when = days == 0 and L.TODAY or days == 1 and L.YESTERDAY or L.DAYS_AGO:format(days)
    local line = (sex == 3 and L.MET_F or L.MET_M):format(e.zone or "?", when)
    if e.days >= COMPANION_DAYS then line = (sex == 3 and L.COMPANION_F or L.COMPANION_M) .. " " .. line end
    return line
end

---------------------------------------------------------------- Buttons

-- A red button whose text stays inside: too long, it is cut with "..." (the template lets it run over the edges).
function FRP.textButton(parent, width, height)
    local b = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
    b:SetSize(width, height or 22)
    b:SetText(" ") -- the font string must exist to be bounded
    local label = b:GetFontString()
    label:SetWidth(width - 14)
    label:SetWordWrap(false)
    return b
end

local BUTTON_WIDTH, COLUMN = 160, 164 -- three columns
local PANEL_WIDTH = 16 + 3 * COLUMN

local function button(parent, width)
    local b = FRP.textButton(parent, width)
    b:SetScript("OnEnter", function(self)
        if not self.preview then return end
        GameTooltip:SetOwner(self, "ANCHOR_TOP")
        GameTooltip:AddLine(self.preview, 1, 1, 1, true)
        GameTooltip:Show()
    end)
    b:SetScript("OnLeave", function() GameTooltip:Hide() end)
    return b
end

local function frame(name, width, height)
    local f = CreateFrame("Frame", name, UIParent, "BasicFrameTemplateWithInset")
    f:SetSize(width, height)
    f:SetMovable(true)
    f:EnableMouse(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", f.StartMoving)
    f:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        local point, _, relative, x, y = self:GetPoint()
        ForeverRPDB.positions[name] = { point, relative, x, y }
    end)
    local saved = ForeverRPDB.positions[name]
    f.title = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    f.title:SetPoint("TOP", 0, -5)
    f.title:SetWidth(width - 60) -- clear of the close button
    f.title:SetWordWrap(false)
    f.buttons = {}
    f:Hide()
    return f, saved
end

-- Fills a frame's buttons: entries = { { label, preview, onClick } }, laid out in rows of three.
local function fill(f, entries)
    for i, entry in ipairs(entries) do
        local b = f.buttons[i] or button(f, BUTTON_WIDTH)
        f.buttons[i] = b
        b:ClearAllPoints()
        b:SetPoint("TOPLEFT", 10 + ((i - 1) % 3) * COLUMN, -28 - math.floor((i - 1) / 3) * 26)
        b:SetText(entry[1])
        b.preview = entry[2]
        b:SetScript("OnClick", function()
            entry[3]()
            b.preview = entry[2]
            if f.closeOnClick then f:Hide() end
        end)
        b:Show()
    end
    for i = #entries + 1, #f.buttons do f.buttons[i]:Hide() end
    f:SetHeight(38 + math.ceil(#entries / 3) * 26)
end

local function gestureEntry(gesture, target, suffix)
    local entry, line, raw = { FRP.gestureLabel(gesture) .. (suffix or ""), icon = FRP.gestureIcon(gesture) }, nil, nil
    local function choose()
        line, raw = FRP.chooseLine(gesture, target)
        entry[2] = FRP.sentence(line)
    end
    entry[3] = function()
        FRP.sendGesture(target, line, raw)
        choose() -- the button stays: another line for the next click
    end
    choose()
    return entry
end

---------------------------------------------------------------- Reply bubble (usage 2)

local bubble, bubbleID = nil, 0

local function showBubble(target, text, kind, token)
    if not bubble then
        local saved
        bubble, saved = frame("ForeverRPBubble", PANEL_WIDTH, 64)
        if saved then bubble:SetPoint(saved[1], UIParent, saved[2], saved[3], saved[4])
        else bubble:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", 40, 260) end
        bubble.closeOnClick = true
    end
    local entries = {}
    for _, emote in ipairs((FRP.replyEmotes(kind, token))) do
        if FRP.canEmote(emote) then
            entries[#entries + 1] = { FRP.emoteLabel(emote), nil, function() FRP.sendEmote(emote, target) end }
        end
    end
    -- Lines (said with /e) end with an ellipsis, to tell them from the game emotes of the same name.
    for _, gesture in ipairs(FRP.replyGestures(kind, token)) do entries[#entries + 1] = gestureEntry(gesture, target, " …") end
    entries[#entries + 1] = { L.IGNORE, nil, function() end }
    bubble.title:SetText(text)
    fill(bubble, entries)
    bubble:Show()
    bubbleID = bubbleID + 1
    local id = bubbleID
    C_Timer.After(BUBBLE_TIME, function() if bubbleID == id then bubble:Hide() end end)
end

-- Who made the emote: name and sex from the GUID (the chat event gives "Name Surname" and the GUID).
local function sender(full, guid)
    local _, class, _, race, sex = GetPlayerInfoByGUID(guid)
    return { name = (full:match("^(%S+)")) or full, full = full, sex = sex, guid = guid, class = class, race = race }
end

local unknownLogged = {}
function FRP.onTextEmote(text, full, guid)
    if FRP.isSecret(text) or FRP.isSecret(full) or FRP.isSecret(guid) or not guid or guid == UnitGUID("player") then return end
    local token
    for _, row in ipairs(FRP.EMOTE_AT_ME or {}) do
        if text:match(row[1]) then token = row[2] break end
    end
    if not token then return end -- not aimed at you
    local target = sender(full, guid)
    FRP.meet(guid, full)
    if not FRP.inCharacter() or InCombatLockdown() then return end
    if not FRP.EMOTE_KIND[token] and not unknownLogged[token] then
        unknownLogged[token] = true
        FRP.log("emote without a kind: %s", token)
    end
    showBubble(target, text, FRP.EMOTE_KIND[token] or "other", token)
end

-- Is this name in the text, as a whole word where words are apart (bytes above 127 are letters), in any Russian case?
local function namesMe(text, me)
    local names = { me }
    if DeclineName then for _, form in ipairs(declined(me, UnitSex("player"))) do names[#names + 1] = form end end
    for _, name in ipairs(names) do
        local from, to = text:find(name, 1, true)
        while from do
            local before, after = text:sub(from - 1, from - 1), text:sub(to + 1, to + 1)
            if from == 1 then before = "" end
            local signs = text:sub(from - 2, from - 1):find("^\194[\171\160]") or text:sub(to + 1, to + 2):find("^\194[\187\160]") -- « Borin », no letter
            if FRP.grammar().glued or signs or not before:find("[%w\128-\255]") and not after:find("[%w\128-\255]") then return true end
            from, to = text:find(name, to + 1, true)
        end
    end
    return false
end

-- A custom /e line naming you.
function FRP.onEmote(text, full, guid)
    if FRP.isSecret(text) or FRP.isSecret(full) or FRP.isSecret(guid) or not guid or guid == UnitGUID("player") then return end
    local me = UnitName("player")
    if FRP.isSecret(me) or not namesMe(text, me) then return end
    FRP.meet(guid, full)
    if not FRP.inCharacter() or InCombatLockdown() then return end
    showBubble(sender(full, guid), full .. " " .. text, "other")
end

FRP.on("CHAT_MSG_TEXT_EMOTE", function(_, text, full, ...) FRP.onTextEmote(text, full, (select(10, ...))) end)
FRP.on("CHAT_MSG_EMOTE", function(_, text, full, ...) FRP.onEmote(text, full, (select(10, ...))) end)

---------------------------------------------------------------- Gesture panel (usages 1 and 4)

local panel

-- Gestures that suit the moment: how well you know the target, the inn, the group (docs/conception.md 3.4).
function FRP.panelGestures(unit, target)
    if unit == "npc" or not UnitIsPlayer(unit) then return { "npc", "thanks", "farewell" } end
    local e, list = FRP.encounter(target.guid), {}
    list[#list + 1] = not e and "present" or (e.days >= COMPANION_DAYS and "friend" or "greet")
    if IsResting() then list[#list + 1] = "toast" end
    if UnitInParty(unit) or UnitInRaid(unit) then
        list[#list + 1] = "battle"
        list[#list + 1] = "victory"
    end
    list[#list + 1] = "thanks"
    list[#list + 1] = "farewell"
    while #list > MAX_PANEL do table.remove(list) end
    return list
end

---------------------------------------------------------------- Row of gestures above the target's name

-- One icon per gesture, left to right, above the name bar of Blizzard's target frame, with a tooltip giving the
-- line it will say. The floating panel stays for what the row cannot show: an NPC talking to you that is not your
-- target, or replaced unit frames.
local ROW_ICON, ROW_GAP = 20, 3 -- six icons (MAX_PANEL) end before the raid target icon, on top of the portrait
-- The bars' textures start left of the edge one sees: offsets to line up with the buffs, 25 from the frame's left.
local NAME_BAR_INSET, MANA_BAR_INSET = 10, 8
local row

-- A round texture, with the mask Blizzard's unit frames use on Forever.
local function disc(b, layer, outset)
    local texture, mask = b:CreateTexture(nil, layer), b:CreateMaskTexture()
    texture:SetPoint("TOPLEFT", -outset, outset)
    texture:SetPoint("BOTTOMRIGHT", outset, -outset)
    mask:SetAllPoints(texture)
    mask:SetAtlas("CircleMask", false, nil, nil, "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
    texture:AddMaskTexture(mask)
    return texture
end

local function showLine(b)
    GameTooltip:SetOwner(b, "ANCHOR_RIGHT")
    GameTooltip:AddLine(b.label, 1, 0.82, 0)
    GameTooltip:AddLine(b.preview, 1, 1, 1, true)
    GameTooltip:Show()
end

local function rowButton(parent)
    local b = CreateFrame("Button", nil, parent)
    b:SetSize(ROW_ICON, ROW_ICON)
    b.icon = disc(b, "ARTWORK", 0)
    -- Under the mouse: a gold ring (a disc behind the icon) and the icon added to itself, brighter.
    b.ring = disc(b, "BACKGROUND", 2)
    b.ring:SetColorTexture(1, 0.82, 0)
    b.ring:Hide()
    b.glow = disc(b, "HIGHLIGHT", 0) -- this layer only shows under the mouse
    b.glow:SetBlendMode("ADD")
    b.glow:SetAlpha(0.25)
    b:SetScript("OnEnter", function(self)
        self.ring:Show()
        showLine(self)
    end)
    b:SetScript("OnLeave", function(self)
        self.ring:Hide()
        GameTooltip:Hide()
    end)
    b:SetScript("OnHide", function(self) self.ring:Hide() end) -- target lost under the mouse
    return b
end

-- Shows the entries above the target's name; false when Blizzard's target frame is not there.
local function showRow(entries)
    local nameBar = FRP.resolve("TargetFrame.TargetFrameContent.TargetFrameContentMain.ReputationColor")
    local manaBar = FRP.resolve("TargetFrame.TargetFrameContent.TargetFrameContentMain.ManaBar")
    if not nameBar or not manaBar then return false end
    if not row then
        row = CreateFrame("Frame", "ForeverRPRow", TargetFrame)
        row:SetSize(1, ROW_ICON)
        row.buttons = {}
    end
    row:SetFrameLevel(TargetFrame:GetFrameLevel() + 10)
    row:ClearAllPoints()
    if TargetFrame.buffsOnTop then -- Edit Mode option: the buffs take the place above, the row goes below
        row:SetPoint("TOPLEFT", manaBar, "BOTTOMLEFT", MANA_BAR_INSET, -6)
    else -- higher when the group leader's crown is there
        row:SetPoint("BOTTOMLEFT", nameBar, "TOPLEFT", NAME_BAR_INSET, UnitIsGroupLeader("target") and 20 or 6)
    end
    for i, entry in ipairs(entries) do
        local b = row.buttons[i] or rowButton(row)
        row.buttons[i] = b
        b:ClearAllPoints()
        b:SetPoint("LEFT", row, "LEFT", (i - 1) * (ROW_ICON + ROW_GAP), 0)
        b.icon:SetTexture(entry.icon)
        b.glow:SetTexture(entry.icon)
        b.label, b.preview = entry[1], entry[2]
        b:SetScript("OnClick", function(self)
            entry[3]()
            self.preview = entry[2]
            showLine(self)
        end)
        b:Show()
    end
    for i = #entries + 1, #row.buttons do row.buttons[i]:Hide() end
    row:Show()
    return true
end

-- Gestures for a unit: above its name when it is the target, else in the floating panel.
function FRP.updatePanel(unit)
    if InCombatLockdown() then return end -- hidden when the fight starts; nothing touched during it
    if unit == "npc" and UnitIsUnit("npc", "target") then unit = "target" end
    local target = UnitExists(unit) and FRP.inCharacter() and UnitIsFriend("player", unit)
        and not UnitIsUnit(unit, "player") and FRP.unitTarget(unit)
    if not target then
        if unit == "target" and row then row:Hide() end
        if panel and panel.unit == unit then panel:Hide() end
        return
    end
    local entries = {}
    for _, gesture in ipairs(FRP.panelGestures(unit, target)) do entries[#entries + 1] = gestureEntry(gesture, target) end
    if unit == "target" and showRow(entries) then
        if panel then panel:Hide() end
        return
    end
    if not panel then
        local saved
        panel, saved = frame("ForeverRPGestures", PANEL_WIDTH, 64)
        if saved then panel:SetPoint(saved[1], UIParent, saved[2], saved[3], saved[4])
        else panel:SetPoint("TOP", UIParent, "TOP", 0, -150) end
    end
    panel.unit = unit
    panel.title:SetText(target.name)
    fill(panel, entries)
    panel:Show()
end

FRP.on("PLAYER_TARGET_CHANGED", function()
    FRP.updatePanel("target") -- before recording the encounter, so that a first meeting is offered "Introduce"
    if UnitExists("target") and UnitIsPlayer("target") then
        local target = FRP.unitTarget("target")
        if target then FRP.meet(target.guid, target.full) end
    end
end)
for _, event in ipairs({ "GOSSIP_SHOW", "QUEST_DETAIL", "QUEST_GREETING" }) do
    FRP.on(event, function() FRP.updatePanel("npc") end)
end
for _, event in ipairs({ "GOSSIP_CLOSED", "QUEST_FINISHED" }) do
    FRP.on(event, function() if panel and panel.unit == "npc" then panel:Hide() end end)
end
FRP.on("PLAYER_REGEN_DISABLED", function()
    if panel then panel:Hide() end
    if row then row:Hide() end
    if bubble then bubble:Hide() end
end)
FRP.on("PLAYER_REGEN_ENABLED", function() FRP.updatePanel("target") end)

-- Group members met: recorded when their identity can be read (in town, before the dungeon).
FRP.on("GROUP_ROSTER_UPDATE", function()
    local prefix, count = IsInRaid() and "raid" or "party", IsInRaid() and GetNumGroupMembers() or GetNumGroupMembers() - 1
    for i = 1, count do
        local target = FRP.unitTarget(prefix .. i)
        if target then FRP.meet(target.guid, target.full) end
    end
end)

---------------------------------------------------------------- Load

-- Emote tokens used by the replies: checked once against the client's list (EMOTEn_TOKEN), missing ones logged.
-- FRP.EMOTES: every emote the client can perform, sorted by label (choices offered in the settings).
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

FRP.on("PLAYER_LOGIN", function()
    prune()
    checkTokens()
end)
