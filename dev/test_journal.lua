-- The journal: pages, entries, what is kept, what is read aloud, what is copied.
local FRP = FRP_NS
local now_, day_ = 1797850000, "2026-12-21"
function time() return now_ end
function date(format, at) return format == "%Y-%m-%d" and (at and at < now_ - 5 * 3600 and "earlier" or day_) or "2026-12-21 12:00:00" end
fire("ADDON_LOADED", "ForeverRP")
fire("PLAYER_LOGIN")
local create, made = CreateFrame, {}
function CreateFrame(kind, ...)
    local f = create(kind, ...)
    made[#made + 1] = f
    return f
end
-- The button on the minimap: opens and closes the book, is dragged around the edge, may be hidden.
do
    local b = ForeverRPMinimapButton
    assert(b and b:IsShown())
    local shown = ForeverRPJournal and ForeverRPJournal:IsShown() or false
    b.scripts.OnClick(b)
    assert(ForeverRPJournal:IsShown() ~= shown)
    b.scripts.OnClick(b)
    b.scripts.OnDragStart(b)
    cursor = { 100, 200 } -- right above the middle of the minimap
    b.scripts.OnUpdate(b)
    assert(FRP.setting("minimapAngle") == 90, FRP.setting("minimapAngle"))
    b.scripts.OnDragStop(b)
    assert(not b.scripts.OnUpdate)
    optionSettings.FOREVERRP_minimap.set(false)
    assert(not b:IsShown())
    optionSettings.FOREVERRP_minimap.set(true)
    assert(b:IsShown())
end
local function button(label) -- the last one made with this text
    for i = #made, 1, -1 do if made[i].text == label and made[i].scripts.OnClick then return made[i] end end
    error("no button " .. label)
end
local function click(b) b.scripts.OnClick(b) end

-- The book's own font for the Latin alphabet only; the game's where it is of no use, or cannot be read.
do
    local files = {}
    for _, member in ipairs(ForeverRPBookText.members) do files[member.alphabet] = member.file end
    assert(files.roman:find("Media\\Fonts\\texgyrepagella-regular.otf", 1, true))
    for _, alphabet in ipairs({ "korean", "simplifiedchinese", "traditionalchinese", "russian" }) do assert(files[alphabet] == "Fonts\\FRIZQT__.TTF") end
    local function font() return FRP.bookFont("ForeverRPBookTest", "QuestFont", "texgyrepagella-regular.otf", 14) end
    local locale = LOCALE
    for _, other in ipairs({ "ruRU", "koKR", "zhCN", "zhTW" }) do
        LOCALE = other
        assert(font() == "QuestFont", other)
    end
    for _, latin in ipairs({ "enUS", "deDE", "esES", "esMX", "ptBR", locale }) do
        LOCALE = latin
        assert(font() == "ForeverRPBookTest", latin)
    end
    local saved = ForeverRPDB
    for _, refusal in ipairs({ "error", "silent", "family" }) do
        NO_FONT, ForeverRPBookTest, ForeverRPDB = refusal, nil, nil -- as when the file loads: no saved data yet
        assert(font() == "QuestFont", refusal)
    end
    NO_FONT, ForeverRPDB = nil, saved
end

-- An empty book, then a first entry.
SlashCmdList.FOREVERRP("journal")
local book = ForeverRPJournal
assert(book:IsShown() and book.faces.page:IsShown() and book.blank:IsShown() and not book.unsaved:IsShown() and #FRP.journal() == 0)
FRP.journalUnsaved = true
click(book.write)
assert(not book.reload:IsShown(), "a single button that saves")
FRP.journalUnsaved = false
assert(book.faces.write:IsShown() and not book.faces.page:IsShown() and book.when.text == "Au soir, Le Puits de la forge" and not book.delete:IsShown())
book.text:SetText("  Rien de neuf.\nBu un |coup.  ")
book.title:SetText("Le puits")
click(book.done)
local journal = ForeverRPCharDB.journal
assert(#journal == 1 and journal[1].title == "Le puits" and journal[1].entries[1].text == "Rien de neuf.\nBu un coup." and journal[1].entries[1].hour == 21)
assert(book.faces.page:IsShown() and book.dayName.text == "Premier jour" and book.dayTitle.text == "Le puits" and book.rows[1].text.text:find("Bu un coup") and book.unsaved:IsShown())

-- A blank entry writes nothing; a second one goes on the same page, whose title is offered again.
click(book.write)
assert(book.title.text == "Le puits")
book.text:SetText("   ")
click(book.done)
assert(#journal[1].entries == 1)
click(book.write)
book.text:SetText("Second.")
click(book.done)
assert(#journal == 1 and #journal[1].entries == 2 and book.rows[2]:IsShown())

-- Another day: another page; the pages are counted, not the days gone by.
day_ = "2027-01-15"
click(book.write)
assert(book.title.text == "")
book.text:SetText("Me revoilà.")
click(book.done)
assert(#journal == 2 and book.dayName.text == "Deuxième jour" and not book.next.enabled and book.previous.enabled)
click(book.previous)
assert(book.dayName.text == "Premier jour" and book.next.enabled and not book.previous.enabled)

-- Changing an entry; an emptied one stays; going back with changes asks first.
click(book.rows[2])
assert(book.text.text == "Second." and book.delete:IsShown())
book.text:SetText("")
click(book.done)
assert(journal[1].entries[2].text == "Second.")
click(book.rows[2])
click(book.cancel)
assert(book.faces.page:IsShown(), "nothing changed: no question")
click(book.rows[2])
book.text:SetText("Autre chose.")
click(book.cancel)
assert(book.faces.write:IsShown() and book.cancel.text == FRP.L.JOURNAL_SURE)
click(book.cancel)
assert(book.faces.page:IsShown() and journal[1].entries[2].text == "Second.")

-- A title alone counts too: going back asks, and it is saved without a new entry.
click(book.rows[1])
book.title:SetText("Au puits")
click(book.cancel)
assert(book.faces.write:IsShown() and book.cancel.text == FRP.L.JOURNAL_SURE and journal[1].title == "Le puits")
click(book.cancel)
click(book.next)
click(book.write)
book.title:SetText("Le retour")
click(book.done)
assert(journal[2].title == "Le retour" and #journal[2].entries == 1)
click(book.previous)

-- Deleting takes two clicks; a page without entries goes.
click(book.next)
click(book.rows[1])
click(book.delete)
assert(#journal == 2)
click(book.delete)
assert(#journal == 1 and book.dayName.text == "Premier jour")

-- Read aloud: once launched it goes on by itself; /say, /e and the emotes wait for a key when their time comes.
local reading = FRP.L.JOURNAL_READ_PAGE
local function heard() local out = {} for i, said in ipairs(chatSent) do out[i] = said.kind .. " " .. said.text end return table.concat(out, "/") end
local function moved() local out = {} for i, emote in ipairs(emotesDone) do out[i] = emote.token end return table.concat(out, " ") end
local function keys() for _, f in ipairs(made) do if f.scripts.OnKeyDown then return f end end end
local function press(key) if keys():IsShown() then keys().scripts.OnKeyDown(keys(), key) end end
local function fresh() chatSent, emotesDone, timers = {}, {}, {} end
fresh()
do -- the first line goes while the button clicked is still there: hidden, its click does not count
    local send, there = C_ChatInfo.SendChatMessage, nil
    C_ChatInfo.SendChatMessage = function(...) there = book.faces.page:IsShown() return send(...) end
    click(book.readPage)
    C_ChatInfo.SendChatMessage = send
    assert(there and book.faces.read:IsShown())
    click(button(FRP.L.BACK))
end
fresh()
click(book.rows[1])
click(book.read)
assert(book.faces.read:IsShown() and book.channel.text == "Dire" and heard() == "EMOTE " .. FRP.L.JOURNAL_OPENS and not book.keysHint:IsShown() and lastDelay == 3)
tick()
assert(#chatSent == 1 and keys():IsShown() and book.keysHint:IsShown())
assert(keys().propagates == true and keys().keyboard == true, "the key still does what it is for")
bindings.FOREVERRP_JOURNAL, bindings.TOGGLEUI = "SHIFT-J", "ALT-Z"
for _, key in ipairs({ "ESCAPE", "LSHIFT", "J", "Z" }) do press(key) end -- those that close, or begin a shortcut
bindings.FOREVERRP_JOURNAL, bindings.TOGGLEUI = "CTRL--", nil
press("-")
bindings.FOREVERRP_JOURNAL = nil
do
    local combat = InCombatLockdown
    function InCombatLockdown() return true end
    press("W")
    InCombatLockdown = combat
    lockdown = true
    press("W")
    lockdown = false
end
assert(#chatSent == 1)
press("W")
assert(chatSent[2].kind == "SAY" and chatSent[2].text == "Rien de neuf." and moved() == "TALKEX" and emotesDone[1].target == "none")
press("W")
assert(#chatSent == 2, "not before its time")
click(book.say) -- or at once, by a click
assert(chatSent[3].text == "Bu un coup." and moved() == "TALKEX DRINK" and book.say.enabled == false and not book.keysHint:IsShown())
runTimers()
press("W")
assert(#chatSent == 3 and not keys():IsShown())
click(button(FRP.L.BACK))

-- Where it is read is an option; nobody there to hear: said so, and nothing is sent elsewhere.
ForeverRPDB.settings = { readChannel = "GUILD", readGestures = "none" }
fresh()
click(book.readPage)
assert(book.channel.text == ERR_GUILD_PLAYER_NOT_IN_GUILD and book.say.enabled == false)
click(book.say)
assert(#chatSent == 0)
click(button(FRP.L.BACK))
-- To the guild without gestures: no key at all. Without a tick, the page shown.
function IsInGuild() return true end
click(book.readPage)
assert(book.channel.text == "Guilde" and heard() == "GUILD Rien de neuf." and not book.keysHint:IsShown())
lockdown = true
tick()
click(book.say)
assert(#chatSent == 1)
lockdown = false
local combat = InCombatLockdown
function InCombatLockdown() return true end
tick()
assert(#chatSent == 1, "waits for the end of the fight")
InCombatLockdown = combat
runTimers()
assert(heard() == "GUILD Rien de neuf./GUILD Bu un coup./GUILD Second." and #emotesDone == 0)
click(button(FRP.L.BACK))
-- Going back or closing the book stops it; a line said by a click is not said again by its timer.
fresh()
click(book.readPage)
click(book.say)
tick()
assert(#chatSent == 3 and #timers == 0)
click(button(FRP.L.BACK))
fresh()
click(book.readPage)
click(button(FRP.L.BACK))
runTimers()
assert(#chatSent == 1)
click(book.readPage)
FRP.journalUnsaved = false
book:Hide()
book.scripts.OnHide(book)
runTimers()
assert(#chatSent == 2)
FRP.toggleJournal()
assert(book.faces.page:IsShown())

-- A line the client refuses is not lost: the reading goes on by the button. It may refuse the emote and the line, one event each.
ForeverRPDB.settings.readGestures = "match"
fresh()
click(book.readPage)
local send = C_ChatInfo.SendChatMessage
C_ChatInfo.SendChatMessage = function()
    fire("ADDON_ACTION_BLOCKED", "ForeverRP", "UNKNOWN()")
    fire("ADDON_ACTION_BLOCKED", "ForeverRP", "UNKNOWN()")
end
tick()
press("W")
assert(#chatSent == 1)
C_ChatInfo.SendChatMessage = send
assert( book.line.text == "Bu un coup." and book.say.enabled and not book.keysHint:IsShown())
runTimers()
press("W")
assert(#chatSent == 1)
click(book.say)
runTimers()
press("W")
assert(#chatSent == 2, "one click a line from then on")
lockdown = true
click(book.say)
lockdown = false
runTimers()
press("W")
assert(#chatSent == 2)
click(book.say)
assert(heard() == "GUILD Rien de neuf./GUILD Bu un coup./GUILD Second.")
click(button(FRP.L.BACK))
assert(FRP.readingMove("Qui sait ?") == "PONDER" and FRP.readingMove("Rien.") == nil)

-- The emote refused, the line heard: it is not said twice. A refusal of something else changes nothing.
do
    fresh()
    click(book.readPage)
    local perform = C_ChatInfo.PerformEmote
    C_ChatInfo.PerformEmote = function() fire("ADDON_ACTION_BLOCKED", "ForeverRP", "UNKNOWN()") return false end
    tick()
    press("W")
    C_ChatInfo.PerformEmote = perform
    fire("ADDON_ACTION_BLOCKED", "ForeverRP", "UNKNOWN()")
    fire("ADDON_ACTION_FORBIDDEN", "Another", "UNKNOWN()")
    assert(heard() == "GUILD Rien de neuf./GUILD Bu un coup." and book.line.text == "Second.")
    runTimers()
    press("W")
    assert(#chatSent == 3 and book.line.text == "")
    click(button(FRP.L.BACK))
end

-- To the group: what was meant for one group never goes by itself to the next one, neither by the timer nor by a key.
do
    local inGroup, inRaid = IsInGroup, IsInRaid
    function IsInGroup() return true end
    for _, gestures in ipairs({ "none", "match" }) do
        ForeverRPDB.settings = { readChannel = "GROUP", readGestures = gestures }
        fresh()
        click(book.readPage)
        assert(heard() == "PARTY Rien de neuf.")
        if gestures == "match" then tick() assert(keys():IsShown()) end
        fire("GROUP_LEFT", 1, "Party-1") -- the client may not say yet that there is no group
        press("W")
        runTimers()
        assert(#chatSent == 1)
        function IsInGroup() return false end
        fire("GROUP_ROSTER_UPDATE")
        assert(not book.say.enabled and book.channel.text == ERR_NOT_IN_GROUP)
        function IsInGroup() return true end
        fire("GROUP_ROSTER_UPDATE")
        press("W")
        runTimers()
        press("W")
        assert(#chatSent == 1 and book.say.enabled, "only a click goes on")
        function IsInRaid() return true end
        click(book.say)
        assert(chatSent[2].kind == "RAID")
        IsInRaid = inRaid
        click(button(FRP.L.BACK))
    end
    IsInGroup = inGroup
end

-- The same for the guild; and nobody to hear while the chat is locked: nothing is launched for later.
do
    local inGuild = IsInGuild
    ForeverRPDB.settings = { readChannel = "GUILD", readGestures = "none" }
    fresh()
    click(book.readPage)
    function IsInGuild() return false end
    fire("PLAYER_GUILD_UPDATE", "player")
    IsInGuild = inGuild
    fire("PLAYER_GUILD_UPDATE", "player")
    runTimers()
    assert(#chatSent == 1 and book.say.enabled)
    click(button(FRP.L.BACK))
    function IsInGuild() return false end
    lockdown = true
    click(book.readPage)
    IsInGuild, lockdown = inGuild, false
    runTimers()
    assert(#chatSent == 1)
    -- Another addon is refused something just as a line is sent.
    local send_ = C_ChatInfo.SendChatMessage
    C_ChatInfo.SendChatMessage = function(...) fire("ADDON_ACTION_BLOCKED", "Another", "UNKNOWN()") return send_(...) end
    click(book.say)
    runTimers()
    C_ChatInfo.SendChatMessage = send_
    assert(#chatSent == 4)
    click(button(FRP.L.BACK))
end

-- Launched while the chat is locked: it begins by itself afterwards. A long line leaves time to be read.
ForeverRPDB.settings = { readChannel = "GUILD", readGestures = "none" }
fresh()
lockdown = true
click(book.readPage)
tick()
assert(#chatSent == 0)
lockdown = false
runTimers()
assert(#chatSent == 3)
click(button(FRP.L.BACK))
fresh()
journal[1].entries[1].text = ("a"):rep(180) .. "\nFin."
click(book.readPage)
assert(lastDelay == 10)
journal[1].entries[1].text = "Rien de neuf.\nBu un coup."
-- Its key or its button closes the book: no more of it, even when the interface is hidden and OnHide does not come.
FRP.toggleJournal()
runTimers()
assert(#chatSent == 1)
FRP.toggleJournal()

-- Sad again is not told with zest; a question may end with a closing mark.
do
    ForeverRPDB.settings = { readGestures = "match" }
    local steps = FRP.readingSteps({ { text = "Adieu." }, { text = "Adieu encore." }, { text = "Rien." } })
    assert(steps[1].move == "WAVE" and steps[2].move == nil and steps[3].move == "TALKEX")
    assert(FRP.readingMove("Il a dit : « Qui sait ? »") == "PONDER" and FRP.readingMove("Qui sait ? Moi.") == nil)
    for _, asked in ipairs({ "„Wer?“", "»Wer?«", "『？』", "‘?’", "？」" }) do assert(FRP.readingMove(asked) == "PONDER", asked) end
    ForeverRPDB.settings = { readChannel = "GUILD", readGestures = "none" }
end

-- Ticked: entries of several pages, in the order of the journal, never the drafts; one tick for a whole page.
local function pick(check, on) check:SetChecked(on) click(check) end
table.insert(journal, { date = "later", entries = { { at = now_, hour = 9, text = "Troisième." }, { at = now_, hour = 9, text = "Brouillon.", draft = { kind = "spot" } } } })
click(book.next)
assert(book.rows[1].pick:IsShown() and not book.rows[2].pick:IsShown() and not book.pickPage.checked)
pick(book.pickPage, true)
assert(book.rows[1].pick.checked and book.readPage.text == FRP.L.JOURNAL_READ_PICKED:format(1))
click(book.previous)
pick(book.rows[2].pick, true)
assert(not book.pickPage.checked and book.readPage.text == FRP.L.JOURNAL_READ_PICKED:format(2))
pick(book.rows[1].pick, true)
assert(book.pickPage.checked)
pick(book.rows[1].pick, false)
ForeverRPDB.settings.readGestures = "tell"
click(book.readPage)
click(button(FRP.L.BACK))
assert(book.rows[2].pick.checked, "stopped on the way: still ticked")
fresh()
click(book.readPage)
tick()
assert(#chatSent == 1, "a gesture wants a key, even with the guild")
press("W")
assert(heard() == "GUILD Second./GUILD Troisième." and moved() == "TALKEX TALKEX")
click(button(FRP.L.BACK))
assert(book.readPage.text == reading and not book.rows[2].pick.checked, "read: nothing is ticked any more")
table.remove(journal)
FRP.onJournal()
ForeverRPDB.settings, FRP.journalUnsaved = nil, true

-- Long texts are cut after a sentence, between words, between letters; every byte is said.
local long = ("Une phrase assez courte pour tenir. "):rep(20)
local lines = FRP.spokenLines(long)
for _, line in ipairs(lines) do assert(#line <= 255 and line:find("%.$"), line) end
assert(table.concat(lines, " ") .. " " == long)
for _, text in ipairs({ ("mot "):rep(200), ("é"):rep(400), ("山"):rep(300), ("山。"):rep(100) }) do
    local said = FRP.spokenLines(text)
    for _, line in ipairs(said) do assert(#line <= 255 and not line:find("^[\128-\191]"), line) end
    assert((table.concat(said):gsub(" ", "")) == (text:gsub(" ", "")))
end
for _, line in ipairs(FRP.spokenLines(("Il a dit : « Non ! » "):rep(30))) do assert(not line:find("^»"), line) end

-- Copied: the whole of it.
FRP.toggleJournal()
FRP.toggleJournal()
click(button(FRP.L.BACK))
click(book.copy)
assert(book.all.text == "Premier jour - Le puits\n\nau soir, Le Puits de la forge\nRien de neuf.\nBu un coup.\n\nau soir, Le Puits de la forge\nSecond.", book.all.text)

-- What is being typed when the game reloads is kept.
click(button(FRP.L.BACK))
click(book.write)
book.text:SetText("Pas fini")
click(book.reload)
assert(reloaded and journal[#journal].entries[#journal[#journal].entries].text == "Pas fini")

-- Closing the book with unsaved pages asks to save them; not in combat, not when the whole interface is hidden, not when
-- told not to, not when all is saved.
local function close() popup = nil book:Hide() book.scripts.OnHide(book) return popup ~= nil end
click(book.done)
assert(close() and popup.button2 == "Plus tard")
reloaded = false
popup.OnAccept()
assert(reloaded)
popup = nil
book:Show()
book.scripts.OnHide(book)
assert(popup == nil)
InCombatLockdown = function() return true end
assert(not close())
InCombatLockdown = function() return false end
optionSettings.FOREVERRP_journalAsk.set(false)
assert(not close())
optionSettings.FOREVERRP_journalAsk.set(true)
FRP.journalUnsaved = false
assert(not close())
FRP.toggleJournal()
click(book.write)
assert(not close(), "nothing typed")
book.text:SetText("En cours")
assert(close(), "a text typed and not kept")

-- A page lasts until five in the morning; what was begun before and ends after goes on the new page, without the title of
-- the old one.
local day0 = now_ - now_ % 86400 + 20 * 86400
function date(_, at) return "day " .. math.floor((at or now_) / 86400) end
local function writeAt(hours, text, title, till)
    now_ = day0 + hours * 3600
    click(button(FRP.L.BACK))
    click(book.write)
    book.text:SetText(text)
    if title then book.title:SetText(title) end
    now_ = day0 + (till or hours) * 3600
    click(book.done)
    return journal[#journal]
end
FRP.toggleJournal()
click(book.cancel)
click(book.cancel)
local evening = writeAt(23, "Le soir.", "La veillée")
assert(writeAt(28.9, "La nuit.") == evening and #evening.entries == 2 and evening.title == "La veillée")
local morning = writeAt(28.9, "L'aube.", nil, 29.1)
assert(morning ~= evening and #morning.entries == 1 and morning.title == nil and evening.title == "La veillée", morning.title)

-- Names of the days.
for n, name in pairs({ "Premier jour", "Deuxième jour", [5] = "Cinquième jour", [9] = "Neuvième jour", [12] = "Douzième jour", [20] = "Vingtième jour", [21] = "Vingt-et-unième jour",
    [32] = "Trente-deuxième jour", [40] = "Quarantième jour", [69] = "Soixante-neuvième jour", [70] = "70e jour" }) do assert(FRP.dayName(n) == name, FRP.dayName(n)) end
-- The contents: every page, the latest first; the search: titles, texts, places, whatever the capitals and the accents.
do
    local kept = ForeverRPCharDB.journal
    local function entry(text, place, draft) return { at = 1, hour = 10, place = place, text = text, draft = draft } end
    local pages = {}
    for n = 1, 60 do pages[n] = { date = "d" .. n, entries = { entry("Rien.", "Thelsamar") } } end
    pages[3].title = "La Forêt"
    pages[7].entries[2] = entry("Il pleut. Chez l\226\128\153aubergiste, une ÉPÉE rouillée.", "Lakeshire")
    pages[9].entries[1] = entry("Une épée neuve.", "Austrivage", { kind = "gear" })
    ForeverRPCharDB.journal = pages
    local function found(query)
        local list = {}
        for _, one in ipairs(FRP.findPages(query)) do list[#list + 1] = one.n end
        return table.concat(list, " ")
    end
    assert(#FRP.findPages("") == 60 and FRP.findPages()[1].n == 60 and FRP.findPages("   ")[60].place == "Thelsamar")
    assert(found("epee") == "9 7" and found("foret") == "3" and found("LAKESHIRE") == "7" and found("l'auberg") == "7" and found("dragon") == "")
    assert(found("epee rouillee") == "7" and found("epee foret") == "" and found("%a") == "", "all the words, and nothing but text")
    local one = FRP.findPages("rouillee")[1]
    local line, draft = FRP.foundLine(one)
    assert(line:find("rouillée") and draft == false and select(2, FRP.foundLine(FRP.findPages("epee")[1])) == true)
    assert(FRP.foundLine(FRP.findPages("")[1]) == nil and FRP.foundLine(FRP.findPages("foret")[1]) == nil, "the title alone")
    -- The entry that has all the words, not the first that has one of them; no word of the interface; joined letters, ё, a wide space.
    pages[20].entries = { entry("La pluie tombe sur la route.", "Ici", { kind = "spot" }), entry("Rien. J'ai brisé la lanterne, le cœur lourd. Rien.", "Ici") }
    pages[21].entries = { entry("Ещё один день.", "Ici") }
    pages[22].entries = { entry("湖边有龙。", "Ici") }
    line, draft = FRP.foundLine(FRP.findPages("la lanterne")[1])
    assert(line:find("lanterne") and draft == false, line)
    assert(found("jour") == "" and found("soir") == "" and found("COEUR") == "20" and found("cœur") == "20" and found("еще") == "21" and found("ЕЩЁ") == "21")
    assert(found("湖边　龙") == "22")
    pages[23].entries = { entry("Die Straße nach Süden.", "Ici") }
    assert(found("strasse") == "23" and found("STRAßE") == "23")
    pages[7].entries[2].text = "Une hache."
    assert(found("epee") == "9" and found("hache") == "7", "changed since")
    -- In the book.
    if not book:IsShown() then SlashCmdList.FOREVERRP("journal") end
    click(book.index)
    assert(book.faces.index:IsShown() and not book.faces.page:IsShown() and book.indexRows[1].n == 60 and not book.newer.enabled and book.older.enabled)
    click(book.older)
    assert(book.indexRows[1].n == 10 and book.indexRows[10]:IsShown() and not book.indexRows[11]:IsShown() and book.newer.enabled and not book.older.enabled)
    local function type_(text) book.search:SetText(text) book.search.hooks.OnTextChanged(book.search) end
    type_("hache")
    assert(book.indexRows[1].n == 7 and book.indexRows[1].line.text == "Une hache." and not book.indexRows[2]:IsShown() and not book.none:IsShown())
    local late = entry("Une hache de plus.", "Ici", { kind = "gear" })
    table.insert(pages[60].entries, late)
    FRP.onJournal()
    assert(book.indexRows[1].n == 60 and book.indexRows[1].line.text == "Une hache de plus.", "written while the contents are open")
    table.remove(pages[60].entries)
    type_("dragon")
    assert(book.none:IsShown() and not book.indexRows[1]:IsShown())
    type_("hache")
    click(book.indexRows[1])
    assert(book.faces.page:IsShown() and book.dayName.text == FRP.dayName(7))
    ForeverRPCharDB.journal = {}
    click(book.index)
    assert(book.none:IsShown() and book.none.text == FRP.L.JOURNAL_BLANK)
    click(button(FRP.L.BACK))
    ForeverRPCharDB.journal = kept
end
-- A long day runs over both sides, then overleaf: nothing is lost, no letter is cut, the arrows and the wheel go through it.
do
    local kept = ForeverRPCharDB.journal
    function book.measure:GetStringHeight() return math.ceil(#self.text / 50) * 14 end
    local function entry(text) return { at = 1, hour = 10, place = "Thelsamar", text = text } end
    local function turn(by) book.faces.page.scripts.OnMouseWheel(book.faces.page, -by) end
    for _, text in ipairs({ ("Une phrase assez courte. "):rep(158) .. "Fin.", ("山道。"):rep(440), ("é"):rep(1900) }) do
        ForeverRPCharDB.journal = { { date = "a", entries = { entry("Avant.") } }, { date = "b", title = "Long", entries = { entry(text), entry("Ensuite.") } }, { date = "c", entries = { entry("Après.") } } }
        book.search:SetText("")
        click(book.index)
        click(book.indexRows[2])
        local said, turned, ticks = {}, 0, 0
        while book.dayName.text == FRP.dayName(2) do
            for _, row in ipairs(book.rows) do
                if row:IsShown() then
                    said[#said + 1] = row.text.text
                    if row.pick:IsShown() then ticks = ticks + 1 end
                    assert(-row.point[3] + row.height <= 520 - 78, "stays on the paper")
                    assert(not row.text.text:find("^[\128-\191]") and not row.text.text:find("^。"), "cut in a letter, or before a full stop")
                end
            end
            turned = turned + 1
            click(book.next)
        end
        assert(turned == 2 and ticks == 2 and (table.concat(said):gsub(" ", "")) == (text .. "Ensuite."):gsub(" ", ""), turned .. " " .. ticks)
        assert(book.dayName.text == FRP.dayName(3) and not book.next.enabled)
        turn(1)
        assert(book.dayName.text == FRP.dayName(3), "nothing after the last one")
        turn(-1)
        local last = 0
        for _, row in ipairs(book.rows) do if row:IsShown() then last = last + 1 end end
        assert(book.dayName.text == FRP.dayName(2) and book.rows[last].text.text == "Ensuite.", "back to the end of the day before")
        turn(-1)
        assert(book.dayName.text == FRP.dayName(2) and book.rows[1].moment.text ~= "" and book.previous.enabled)
        turn(-1)
        assert(book.dayName.text == FRP.dayName(1) and not book.previous.enabled)
    end
    -- The box of an entry: seen under the mouse, or ticked.
    local row = book.rows[1]
    row.showTick()
    assert(row.pick.alpha == 0)
    row.mouse = true
    row.scripts.OnEnter(row)
    assert(row.pick.alpha == 1)
    row.mouse = false
    pick(row.pick, true)
    row.scripts.OnLeave(row)
    assert(row.pick.alpha == 1)
    pick(row.pick, false)
    assert(row.pick.alpha == 0)
    ForeverRPCharDB.journal = kept
end
assert(#FRP.errors == 0, table.concat(FRP.errors, "\n"))
