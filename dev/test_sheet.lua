-- The sheet, which is only read; the pages of the options where the identity and the legend are set; which /e lines name you.
local FRP = FRP_NS
skillsByID = { [164] = { name = "Forge", rank = 60 }, [186] = { name = "Minage", rank = 86 } }
fire("ADDON_LOADED", "ForeverRP")
fire("PLAYER_LOGIN")
fire("PLAYER_ENTERING_WORLD")
runTimers()
local create = CreateFrame
function CreateFrame(kind, ...) -- the font strings keep their text
    local f = create(kind, ...)
    function f:CreateFontString() return create("FontString") end
    return f
end
local function open(name)
    local page = FRP.optionPages[name]
    page:Show()
    page.scripts.OnShow()
    return page
end

-- Identity: what is typed is cleaned and saved, shown in the sheet, and there again when the page opens.
FRP.toggleSheet()
local sheet = ForeverRPSheet
assert(sheet.name.text == "Borin Stonehand" and sheet.titleLine.text == "" and sheet.look.text == "" and sheet.point[1] == "CENTER")
local page = open("identity")
local c = page.controls
c.name:SetText(" Borin ")
c.title:SetText("Serg|ent")
c.name.scripts.OnEditFocusLost()
assert(sheet.name.text == "Borin" and sheet.titleLine.text == "Sergent")
c.look:SetText("Un nain massif.")
page.scripts.OnHide()
c.name:SetText("")
open("identity")
assert(c.name.text == "Borin" and c.title.text == "Sergent")
assert(sheet.look.text == "« Un nain massif. »" and sheet.status.text == FRP.L.STATUS_RP)
assert(FRP.tooltipLines()[1][1] == "Sergent" and FRP.tooltipLines()[2][1] == "« Un nain massif. »")
c.title:SetText("Capitaine") -- reloading with the page open
fire("PLAYER_LOGOUT")
assert(FRP.identity().title == "Capitaine")
page:Hide()

-- "Why?": one row per fact, nothing to tick. The boxes are in the options; what they hide shows in the sheet.
sheet.whyButton.scripts.OnClick()
local rows = sheet.why.rows
assert(sheet.why:IsShown() and sheet.whyButton.text == FRP.L.BACK and #rows >= #FRP.legend.all)
assert(rows[1].phrase.text == FRP.legend.all[1].text and rows[1].check == nil)
local row = open("legend").list.rows[1]
assert(row.check:GetChecked() and row.phrase.text == rows[1].phrase.text)
row.check:SetChecked(false)
row.check.scripts.OnClick(row.check)
assert(ForeverRPCharDB.hidden[row.id] == true and not row.check:GetChecked())
assert(rows[1].source.text:find(FRP.L.HIDDEN_FACT, 1, true))
sheet.whyButton.scripts.OnClick()
assert(not sheet.why:IsShown() and sheet.whyButton.text == FRP.L.WHY)
sheet.journalButton.scripts.OnClick()
assert(ForeverRPJournal:IsShown())
sheet.optionsButton.scripts.OnClick()
assert(openedCategory == 7)
FRP.toggleSheet()
assert(not sheet:IsShown())

-- The journal opens where it was left; put back by the options.
function ForeverRPJournal:GetPoint() return "LEFT", UIParent, "RIGHT", 7, 8 end
ForeverRPJournal.scripts.OnDragStop(ForeverRPJournal)
assert(table.concat(ForeverRPDB.positions.ForeverRPJournal, " ") == "LEFT RIGHT 7 8")
FRP.resetJournalPlace()
assert(next(ForeverRPDB.positions) == nil and ForeverRPJournal.point[1] == "CENTER")

-- An /e line answers only to one's whole name.
function UnitExists() return false end
local function said(text)
    fire("PLAYER_REGEN_DISABLED")
    fire("CHAT_MSG_EMOTE", text, "Aldric Ventegris", "", "", "", "", 0, 0, "", 0, 43, "Player-1-0002")
    return FRP.gestureSources.reply ~= nil and ForeverRPBar:IsShown()
end
assert(not said("regarde Borinette.") and not said("regarde éBorin.") and not said("regarde ailleurs."))
assert(said("regarde Borin.") and said("Borin, là") and said("« Borin »") and said("Borinette et Borin"))
assert(#FRP.errors == 0, table.concat(FRP.errors, "\n"))
