-- The drafts of the journal: what makes one, what does not, what becomes of it.
local FRP = FRP_NS
local day_ = "2026-12-21"
function date(format, at) return format == "%Y-%m-%d" and day_ or "2026-12-21 12:00:00" end
skillsByID = { [164] = { name = "Forge", rank = 60 }, [186] = { name = "Minage", rank = 86 } }
completedQuests, playerLevel = { 314, 287, 783 }, 16
C_Map.GetMapChildrenInfo = function() return { { mapID = 1425 }, { mapID = 1426 }, { mapID = 1446 } } end
explored = {} -- the maps come after the login, without any event
fire("ADDON_LOADED", "ForeverRP")
fire("PLAYER_LOGIN")
currentMap = nil -- nor does the client know at once where one stands: in a capital, here
fire("PLAYER_ENTERING_WORLD", true, false)
currentMap = 1453
local zoneOf, subZoneOf = GetZoneText, GetSubZoneText
function GetZoneText() return "" end
GetSubZoneText = GetZoneText
runTimers()
assert(ForeverRPCharDB.prologue == nil, "no first page from nowhere")
GetZoneText, GetSubZoneText = zoneOf, subZoneOf
fire("ZONE_CHANGED_NEW_AREA")
explored = { [1425] = { {}, {}, {} }, [1426] = { {}, {}, {} }, [1446] = { {} } }
runTimers()
assert(FRP.lastSnapshot.zoneCount == 2 and FRP.lastSnapshot.answered.map, "read again")
local function last() local j = FRP.journal() local d = j[#j] return d and d.entries[#d.entries] end
local function count() local n = 0 for _, d in ipairs(FRP.journal()) do n = n + #d.entries end return n end

-- The first page: who one is, the craft one knows best, what one has done.
local first = last()
local function oneOf(text, list) for _, source in ipairs(list) do if text:find(FRP.renderGesture(source, 2, {}), 1, true) then return true end end end
local drafts = FRP.DRAFTS.fr
assert(count() == 1 and first.draft.kind == "prologue" and first.text:find("Borin") and oneOf(first.text, drafts.people.Dwarf) and oneOf(first.text, drafts.trade[186]), first.text)
assert(first.text:find("Vagash") and not first.text:find("[{}%[%]|]"), first.text)
assert(not FRP.journalUnsaved, "a draft does not ask to be saved")
FRP.refresh()
assert(count() == 1, "once")

-- Death: written once back, one draft for the day.
local function die() dead = true fire("PLAYER_DEAD") fire("PLAYER_ALIVE") dead = false fire("PLAYER_UNGHOST") end
dead = true
fire("PLAYER_DEAD")
fire("PLAYER_ALIVE")
assert(count() == 1, "not back yet")
dead = false
fire("PLAYER_UNGHOST")
assert(count() == 2 and last().draft.kind == "death" and last().text:find("Le Puits de la forge", 1, true), last().text)
die()
die()
assert(count() == 2 and last().draft.count == 3)
-- Kept, it is the player's: the next death makes another draft.
local kept = last()
FRP.keepDraft(kept)
local text = kept.text
die()
assert(count() == 3 and kept.text == text and kept.draft == nil and FRP.journalUnsaved)
-- What it was about is remembered, however often it is changed.
FRP.changeEntry(kept, "Trois fois.")
FRP.changeEntry(kept, "Trois fois, déjà.")
assert(kept.about.kind == "death" and kept.about.count == 3 and not kept.draft)
FRP.changeEntry(kept, text)

-- Regions: a new one, once; not from the back of a griffon; those known before are not new.
local function go(map) currentMap = map fire("ZONE_CHANGED_NEW_AREA") end
go(1426)
go(1425)
assert(count() == 3, "walked through before the addon")
onTaxi = true
go(1446)
assert(count() == 3)
fire("PLAYER_CONTROL_GAINED")
runTimers()
assert(count() == 3, "still in the air")
onTaxi = false
fire("PLAYER_CONTROL_GAINED") -- landed: no zone changes
runTimers()
assert(count() == 4 and last().draft.kind == "travel" and last().draft.map == 1446)
go(1446)
assert(count() == 4 and last().draft.kind == "travel")
go(1446)
assert(count() == 4)
go(1455)
assert(last().draft.kind == "home", "a dwarf in Ironforge")
playerRace, ForeverRPCharDB.regions[1455] = "Human", nil
FRP.removeEntry(FRP.journal()[#FRP.journal()], last())
go(1455)
assert(last().draft.kind == "capital")
playerRace = "Dwarf"
go(1454)
assert(last().draft.kind == "enemy" and count() == 6)

-- People: gestures in both directions; one draft a day with every name.
local function wave(name, guid) fire("CHAT_MSG_TEXT_EMOTE", name .. " vous fait signe.", name, "", "", "", "", 0, 0, "", 0, 42, guid) end
wave("Aldric Ventegris", "Player-1-0002")
assert(count() == 6, "only one of them made a gesture")
local function bow(name, guid) FRP.sendEmote("BOW", { full = name, guid = guid, name = name }) end
bow("Aldric Ventegris", "Player-1-0002")
bow("Aldric Ventegris", "Player-1-0002")
assert(count() == 7 and last().draft.kind == "met" and last().text:find("Aldric") and not last().text:find("Ventegris"), last().text)
for i, name in ipairs({ "Brenna", "Orik" }) do
    bow(name, "Player-1-001" .. i)
    wave(name, "Player-1-001" .. i)
end
assert(count() == 7 and last().text:find("Aldric, Brenna et Orik", 1, true), last().text)
ForeverRPCharDB.encounters["Player-1-0020"] = { first = 1, last = 1, days = 5, lastDay = day_, name = "Pim" }
wave("Pim", "Player-1-0020")
bow("Pim", "Player-1-0020")
assert(count() == 8 and last().draft.kind == "companion" and ForeverRPCharDB.encounters["Player-1-0020"].companion)
-- Forgotten since, and a companion again: their page is written already (under another id here: a session tells of somebody once).
ForeverRPCharDB.encounters["Player-1-0021"] = { first = 1, last = 1, days = 5, lastDay = day_, name = "Pim" }
wave("Pim", "Player-1-0021")
bow("Pim", "Player-1-0021")
assert(count() == 8 and ForeverRPCharDB.encounters["Player-1-0021"].companion)
-- Somebody else of the same first name has a page of their own.
ForeverRPCharDB.encounters["Player-1-0022"] = { first = 1, last = 1, days = 5, lastDay = day_, name = "Pim Clairval" }
wave("Pim Clairval", "Player-1-0022")
bow("Pim Clairval", "Player-1-0022")
assert(count() == 9 and last().draft.full == "Pim Clairval" and last().draft.names[1] == "Pim")
FRP.removeEntry(FRP.journal()[#FRP.journal()], last())

-- An insult makes no acquaintance: no draft, no name added to the day's.
local rude = {}
for token, kind in pairs(FRP.EMOTE_KIND) do rude[kind] = token end
for i, kind in ipairs({ "hostility", "rudeness", "mockery" }) do
    FRP.gestureReceived("Player-1-003" .. i, "Zed", rude[kind])
    bow("Zed", "Player-1-003" .. i)
end
assert(count() == 8)
for _, entry in ipairs(FRP.journal()[1].entries) do assert(not entry.text:find("Zed"), entry.text) end
-- Nor does hatred: only what these texts tell.
FRP.onDeed({ id = "x", kind = "faction", notoriety = 2, cond = { faction = 21, max = 1 } })
FRP.onDeed({ id = "y", kind = "war", notoriety = 2, cond = { dishonorable = 1 } })
assert(count() == 8)

-- A deed, as it happens.
completedQuests = { 314, 287, 783, 256 }
FRP.refresh()
assert(count() == 9 and last().draft.kind == "deed" and last().text:lower():find("ogre chok'sul", 1, true), last().text)

-- Honoured in one's own city: too common for the legend, and for the journal.
for _, reaction in ipairs({ 5, 6 }) do
    factions[5] = { factionID = 47, name = "Forgefer", reaction = reaction }
    fire("CHAT_MSG_COMBAT_FACTION_CHANGE")
    FRP.refresh()
end
assert(ForeverRPCharDB.facts.city47_honored.since and count() == 9, last().text)
factions[5] = nil

-- One found at login is told in the character's tone, which comes from a legend not computed yet.
do
    local onDeed, tone = FRP.onDeed, nil
    FRP.legend, FRP.onDeed = nil, function() tone = FRP.tone() end
    table.insert(factions, { factionID = 529, name = "Aube d'argent", reaction = 8 })
    fire("CHAT_MSG_COMBAT_FACTION_CHANGE")
    FRP.refresh()
    assert(tone == "noble" and FRP.tone() == "noble", tone)
    table.remove(factions)
    fire("CHAT_MSG_COMBAT_FACTION_CHANGE")
    FRP.onDeed = onDeed
    FRP.refresh()
    assert(FRP.tone() == "jovial")
end

-- Three small deeds a day at most; the great ones always. The page is put back as it was.
do
    local page = FRP.todaysPage()
    local before = #page.entries
    local function deed(id, notoriety) FRP.onDeed({ id = id, kind = "deed", notoriety = notoriety, matter = "le croc", cond = { quest = 1 } }) end
    for i = 1, 5 do deed("small" .. i, 1) end
    local told = 0
    for _, entry in ipairs(page.entries) do if entry.draft and entry.draft.kind == "deed" then told = told + 1 end end
    assert(told == 3, told)
    deed("better", 2) -- takes the place of a lesser one
    local best
    for _, entry in ipairs(page.entries) do if entry.draft and entry.draft.notoriety == 2 and entry.text:find("croc") then best = entry end end
    assert(#page.entries == before + 2 and best, "in place: the book may be open on it")
    assert(best.draft.fact == "better", "it is about the new deed, not the one it replaces")
    for _, entry in ipairs(page.entries) do if entry.draft and entry.draft.kind == "deed" then FRP.keepDraft(entry) end end
    deed("later", 2)
    assert(#page.entries == before + 2, "kept or not, three a day")
    deed("great", 3)
    assert(#page.entries == before + 3, #page.entries - before)
    while #page.entries > before do table.remove(page.entries) end
end

-- A draft from before 0.4.0 says less of what it is about: kept or replaced all the same.
do
    local old = { text = "Le croc.", at = 1, hour = 3, draft = { kind = "deed", notoriety = 1 } }
    table.insert(FRP.todaysPage().entries, old)
    ForeverRPCharDB.smallDeeds = { date = FRP.today(), n = 3 }
    FRP.onDeed({ id = "newer", kind = "deed", notoriety = 2, matter = "le croc", cond = { quest = 1 } })
    assert(old.draft.fact == "newer" and old.draft.kind == "deed")
    table.remove(FRP.todaysPage().entries)
end

-- Another day, another page.
day_ = "2026-12-22"
die()
assert(#FRP.journal() == 2 and #FRP.journal()[2].entries == 1)

-- Out of character, or when told not to: nothing.
FRP.identity().status = "hrp"
die()
go(1451)
wave("Odile", "Player-1-0040")
bow("Odile", "Player-1-0040")
FRP.identity().status = "rp"
optionSettings.FOREVERRP_drafts.set(false)
die()
optionSettings.FOREVERRP_drafts.set(true)
assert(#FRP.journal()[2].entries == 1)
-- In character again, the same person may be met.
wave("Odile", "Player-1-0040")
assert(#FRP.journal()[2].entries == 1, "one gesture, the other was out of character")
bow("Odile", "Player-1-0040")
assert(#FRP.journal()[2].entries == 2 and last().text:find("Odile"))
FRP.removeEntry(FRP.journal()[2], last())

-- In the book: pale, kept or discarded in one click, neither copied nor read before that.
FRP.toggleJournal()
local book = ForeverRPJournal
local function click(b) b.scripts.OnClick(b) end
assert(FRP.journalText():find(text, 1, true) and not FRP.journalText():find("Tanaris"))
click(book.rows[1])
assert(book.done.text == FRP.L.JOURNAL_KEEP and book.delete.text == FRP.L.JOURNAL_DISCARD and not book.read:IsShown())
click(book.cancel)
assert(last().draft, "looked at, still a draft")
click(book.rows[1])
click(book.done)
assert(last().draft == nil)
click(book.rows[1])
assert(book.done.text == FRP.L.SAVE and book.delete.text == FRP.L.DELETE and book.read:IsShown())
click(book.cancel)
click(book.previous)
click(book.rows[1])
click(book.delete)
assert(#FRP.journal()[1].entries == 8 and book.faces.page:IsShown(), "discarded at once")

-- By boat: behind a loading screen. A battleground is no region.
local before = count()
currentMap, instanceType = 1460, "pvp"
fire("PLAYER_ENTERING_WORLD", false, false)
fire("ZONE_CHANGED_NEW_AREA")
assert(count() == before)
currentMap, instanceType = 1445, "none"
fire("PLAYER_ENTERING_WORLD", false, false)
fire("ZONE_CHANGED_NEW_AREA")
assert(count() == before + 1 and last().draft.kind == "travel", last().text)

-- A draft that the addon changes while the book shows it: still a draft, nothing typed to ask about or to save.
die()
click(book.next)
local shown = #book.rows
while not book.rows[shown]:IsShown() do shown = shown - 1 end
click(book.rows[shown])
local open = last()
assert(book.text.text == open.text and open.draft.kind == "death")
die()
assert(book.text.text ~= open.text)
fire("PLAYER_LOGOUT")
assert(open.draft and open.draft.count == 2 and book.text.text ~= open.text)
click(book.cancel)
assert(book.faces.page:IsShown(), "nothing typed: no question")
die()
assert(book.rows[shown].text.text == open.text, "the page shown follows")

-- A draft replaced while the book shows it, then kept as it was read: it is about what one read.
do
    local entry = { text = "Le loup.", at = 1, hour = 3, draft = { kind = "deed", notoriety = 1, fact = "wolf" } }
    table.insert(FRP.todaysPage().entries, entry)
    FRP.onJournal()
    local row
    for _, r in ipairs(book.rows) do if r.entry == entry and r:IsShown() then row = r end end
    row.scripts.OnClick(row)
    ForeverRPCharDB.smallDeeds = { date = FRP.today(), n = 3 }
    FRP.onDeed({ id = "newer", kind = "deed", notoriety = 2, matter = "le croc", cond = { quest = 1 } })
    assert(entry.draft.fact == "newer")
    book.done.scripts.OnClick(book.done)
    assert(entry.text == "Le loup." and entry.about.fact == "wolf" and not entry.draft)
    FRP.removeEntry(FRP.todaysPage(), entry)
end

-- Allusions: rarely, never to a hidden deed.
local function share(gesture)
    local n, spoken = 0, 0
    math.randomseed(3)
    for _ = 1, 4000 do
        local line, pieces = FRP.chooseLine(gesture, { name = "Aldric", sex = 2, race = "Human", guid = "x" })
        FRP.markPieces(pieces)
        if line:find("«") then spoken = spoken + 1 end
        if FRP.lower(line):find("vagash", 1, true) or line:find("Chok'sul") or FRP.lower(line):find("repaire des crins", 1, true) or line:find("ats du tram") then n = n + 1 end
    end
    return n / spoken
end
local rate = share("greet")
assert(rate > 0.05 and rate < 0.15, rate)
printed[#printed + 1] = rate
-- With a single deed to tell, never the same turn of phrase twice running.
for _, id in ipairs({ "vagash", "frostmane", "choksul", "q_deeprun_rats" }) do FRP.setHidden(id, id ~= "vagash") end
local previous, recalled = nil, 0
for _ = 1, 3000 do
    local line, pieces = FRP.chooseLine("greet", { name = "Aldric", sex = 2, race = "Human", guid = "x" })
    FRP.markPieces(pieces)
    if FRP.lower(line):find("vagash", 1, true) then
        assert(pieces[#pieces] ~= previous, line)
        previous, recalled = pieces[#pieces], recalled + 1
    end
end
assert(recalled > 50, recalled)
FRP.setHidden("vagash", true)
assert(share("greet") == 0)
assert(#FRP.errors == 0, table.concat(FRP.errors, "\n"))
-- A land with two names in the French client has one in the journal.
assert(FRP.placeName("Marche de l'Ouest (Westfall)") == "Marche de l'Ouest" and FRP.placeName("Tanaris") == "Tanaris" and FRP.placeName(nil) == nil)

-- A name with a full stop or a comma of its own.
assert(FRP.drafting.write("J'ai vu {place}. {place}... Et {place}.", { place = "Mine Cie." }) == "J'ai vu Mine Cie. Mine Cie.... Et Mine Cie.")
local grammar, names = FRP.grammar(), { "a", "b, dit c", "d" }
assert(FRP.drafting.listed(names) == "a, b, dit c et d")
grammar.closes = true
assert(FRP.drafting.listed(names) == "a, b, dit c, et d" and FRP.drafting.listed({ "a", "d" }) == "a et d")
grammar.closes = nil
