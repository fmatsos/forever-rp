-- Pages of the journal handed to someone, received, put in a letter. The stub brings back what one whispers to oneself.
local FRP = FRP_NS
local ME = "Borin Stonehand"
fire("ADDON_LOADED", "ForeverRP")
fire("PLAYER_LOGIN")
local now = 1000
function GetTime() return now end
local popup
function StaticPopup_Show(name, who) popup = { dialog = StaticPopupDialogs[name], who = who } end
local function yes() local p = popup popup = nil p.dialog.OnAccept() end
local function no() local p = popup popup = nil p.dialog.OnCancel() end
local function page(date_, title, ...) -- entries: texts; false before a draft
    local day = { date = date_, title = title, entries = {} }
    for _, text in ipairs({ ... }) do day.entries[#day.entries + 1] = { at = 1, hour = 20, place = "Thelsamar", text = text } end
    table.insert(FRP.journal(), day)
    return day
end
local odd = "Une barre \\ et\nune ligne; deux, trois \\; \\, \\n « çà »"
page("2026-12-20", nil, "Le premier jour.")
local second = page("2026-12-21", "La forge", odd, "Rien que pour moi.")
second.entries[2].draft = { kind = "deed" }

-- There and back, without the drafts.
local days = FRP.unpackPages(FRP.packPages(1, 2))
assert(#days == 2 and days[1].n == 1 and days[2].title == "La forge" and #days[2].entries == 1, #days)
assert(days[2].entries[1].text == odd and days[2].entries[1].place == "Thelsamar" and days[2].entries[1].hour == 20, days[2].entries[1].text)
assert(#FRP.unpackPages("n'importe quoi \\") == 0 and #FRP.unpackPages("E\\,3\\,x\\,y\\;") == 0 and #FRP.unpackPages("D\\,x\\,\\;") == 0)

-- Offered, accepted, sent by the logged channel, kept apart, opened.
FRP.toggleJournal()
local book = ForeverRPJournal
local function click(b) b.scripts.OnClick(b) end
click(book.share)
assert(book.faces.share:IsShown() and book.hint.text == FRP.L.SHARE_HINT)
click(book.scope)
assert(book.scope.text == FRP.L.SHARE_LATEST)
local status
local tell = FRP.onShareStatus
function FRP.onShareStatus(text) status = text tell(text) end
local function round() deliver() local t = timers timers = {} return t end
local function send(text)
    FRP.offerPages(ME, text)
    deliver() -- the offer
end
send(FRP.packPages(1, 2))
assert(popup and popup.who == ME and status == FRP.L.SHARE_OFFERED:format(ME))
timers = {}
yes()
deliver() -- yes
local logged = 0
local function carry() -- the parts, one timer after the other
    for _ = 1, 400 do
        for _, m in ipairs(sent) do if m.logged then logged = logged + 1 assert(#m.text <= 255 and m.text:find("^PAGE"), #m.text) end end
        deliver()
        if #timers == 0 or FRP.L.SHARE_DONE:format(ME) == status then break end
        table.remove(timers)()
    end
end
carry()
assert(#FRP.shelf() == 1 and logged > 0 and status == FRP.L.SHARE_DONE:format(ME), status)
assert(FRP.shelf()[1].from == ME and FRP.shelf()[1].days[2].entries[1].text == odd and #FRP.journal() == 2)
assert(book.faces.others:IsShown() and book.theirs.text:find("une ligne", 1, true) and book.from.text == FRP.L.SHARE_FROM:format(ME))
click(book.back)
assert(book.theirs.text:find("Le premier jour", 1, true))

-- Declined; asked again too soon; declined for the player when the option is off, or from someone ignored.
now, timers = now + 100, {}
send(FRP.packPages(1, 1))
no()
deliver()
assert(status == FRP.L.SHARE_REFUSED:format(ME), status)
send(FRP.packPages(1, 1))
assert(not popup, "too soon")
now = now + 100
optionSettings.FOREVERRP_receivePages.set(false)
send(FRP.packPages(1, 1))
assert(not popup)
deliver()
assert(status == FRP.L.SHARE_REFUSED:format(ME), status)
optionSettings.FOREVERRP_receivePages.set(true)
fire("CHAT_MSG_ADDON", FRP.PREFIX, "SHARE 77 3", "WHISPER", "Zed Lefourbe", ME)
assert(not popup)
-- Nobody answers.
sent, timers, status = {}, {}, nil
FRP.offerPages("Aldric Ventegris", "x")
sent = {}
runTimers()
assert(status == FRP.L.SHARE_SILENT:format("Aldric Ventegris"), status)

-- What was not asked for is not taken: parts out of the blue, from someone else, too many.
fire("CHAT_MSG_ADDON_LOGGED", FRP.PREFIX, "PAGE 77 1 D\\,1\\,\\;", "WHISPER", "Aldric Ventegris", ME)
for _, n in ipairs({ "0", "61", "1.5", "x", "" }) do fire("CHAT_MSG_ADDON", FRP.PREFIX, "SHARE 78 " .. n, "WHISPER", "Brenna " .. n, ME) end
assert(not popup and #FRP.shelf() == 1)
fire("CHAT_MSG_ADDON", FRP.PREFIX, "SHARE 79 2", "WHISPER", "Aldric Ventegris", ME)
yes()
fire("CHAT_MSG_ADDON_LOGGED", FRP.PREFIX, "PAGE 79 1 D\\,1\\,\\;E\\,3\\,", "WHISPER", "Autre Personne", ME)
fire("CHAT_MSG_ADDON_LOGGED", FRP.PREFIX, "PAGE 79 1 D\\,1\\,\\;E\\,3\\,Ici\\,Bon", "WHISPER", "Aldric Ventegris", ME)
fire("CHAT_MSG_ADDON_LOGGED", FRP.PREFIX, "PAGE 79 2 jour |cffff0000.\\;", "WHISPER", "Aldric Ventegris", ME)
assert(#FRP.shelf() == 2 and FRP.shelf()[2].days[1].entries[1].text == "Bonjour cffff0000.", #FRP.shelf())

-- One deletes what one no longer wants.
click(book.forget)
assert(#FRP.shelf() == 2, "a second click")
click(book.forget)
assert(#FRP.shelf() == 1)

-- A long page: as many entries as fit, never more than the reader takes; in the middle of no sign.
local long = page("2026-12-22", nil)
for i = 1, 6 do long.entries[i] = { at = 1, hour = 9, place = "Ici", text = ("é"):rep(1900) .. i } end
now, timers, sent, popup = now + 100, {}, {}, nil
local packed = FRP.packPages(1, 3)
assert(#packed < 12000 and #FRP.unpackPages(packed) == 1 and #FRP.unpackPages(packed)[1].entries == 3, #packed)
send(packed)
assert(popup)
timers = {}
yes()
deliver()
carry()
assert(#FRP.shelf() == 2 and FRP.shelf()[2].days[1].entries[3].text == ("é"):rep(1900) .. 3)

-- A letter: only with a mailbox open, in pieces the game takes, nothing lost.
FRP.toggleJournal()
FRP.toggleJournal()
click(book.next)
click(book.share)
local subject, letters = FRP.letters(3)
for _, text in ipairs(letters) do
    local _, signs = text:gsub("[^\128-\191]", "")
    assert(signs <= 480, signs)
end
assert(#letters > 6 and subject:find("Borin"), #letters)
assert(not FRP.fillLetter(subject, letters[1]), "no mailbox")
MailFrame, SendMailFrame, SendMailSubjectEditBox, SendMailBodyEditBox = CreateFrame("Frame"), CreateFrame("Frame"), CreateFrame("EditBox"), CreateFrame("EditBox")
fire("MAIL_SHOW")
click(book.letter)
assert(SendMailBodyEditBox.text ~= "" and book.letter.text:find("2/"), book.letter.text)
click(book.letter)
assert(SendMailBodyEditBox.text == letters[2] and SendMailSubjectEditBox.text == subject and book.letter.text:find("3/"))
assert(#FRP.errors == 0, table.concat(FRP.errors, "\n"))
