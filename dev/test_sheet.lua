-- The windows: what the sheet shows and saves, where the bubble opens, which /e lines name you.
local FRP = FRP_NS
skillsByID = { [164] = { name = "Forge", rank = 60 }, [186] = { name = "Minage", rank = 86 } }
fire("ADDON_LOADED", "ForeverRP")
fire("PLAYER_LOGIN")
fire("PLAYER_ENTERING_WORLD")
runTimers()
local create, made = CreateFrame, {}
function CreateFrame(kind, ...) -- the font strings of the sheet keep their text; its boxes and buttons are listed
    local f = create(kind, ...)
    function f:CreateFontString() return create("FontString") end
    made[kind] = made[kind] or {}
    table.insert(made[kind], f)
    return f
end

-- Identity: what is typed is cleaned and saved, shown at the top, and typed in again when the part opens.
FRP.toggleSheet()
local sheet = ForeverRPSheet
assert(sheet.name.text == "Borin Stonehand" and sheet.titleLine.text == "" and sheet.look.text == "" and sheet.point[1] == "CENTER")
sheet.identityButton.scripts.OnClick()
local name, title, look = unpack(made.EditBox)
local save, tone
for _, b in ipairs(made.Button) do
    if b.text == FRP.L.SAVE then save = save or b elseif tostring(b.text):find("^" .. FRP.L.TONE) then tone = b end
end
name:SetText(" Borin ")
title:SetText("Serg|ent")
look:SetText("Un nain massif.")
assert(tone.text == FRP.L.TONE .. FRP.L.TONE_AUTO)
tone.scripts.OnClick()
assert(tone.text == FRP.L.TONE .. "Noble")
save.scripts.OnClick()
assert(not sheet.identity:IsShown() and FRP.identity().tone == "noble")
name:SetText("")
sheet.identityButton.scripts.OnClick()
assert(name.text == "Borin" and title.text == "Sergent" and tone.text == FRP.L.TONE .. "Noble")
assert(sheet.identity:IsShown() and sheet.identityButton.text == FRP.L.BACK and sheet.whyButton.text == FRP.L.WHY and not sheet.why:IsShown())
assert(sheet.name.text == "Borin" and sheet.titleLine.text == "Sergent" and sheet.look.text == "« Un nain massif. »")
assert(FRP.tooltipLines()[1][1] == "Sergent" and FRP.tooltipLines()[2][1] == "« Un nain massif. »")
sheet.identityButton.scripts.OnClick()
assert(not sheet.identity:IsShown() and sheet.identityButton.text == FRP.L.IDENTITY)

-- "Why?": one row per fact, unticking one hides its subject.
sheet.whyButton.scripts.OnClick()
local row = sheet.rows[1]
assert(#sheet.rows >= #FRP.legend.all and row.phrase.text == FRP.legend.all[1].text and row.check:GetChecked())
row.check:SetChecked(false)
row.check.scripts.OnClick(row.check)
assert(ForeverRPCharDB.hidden[row.id] == true and not row.check:GetChecked())
FRP.toggleSheet()
assert(not sheet:IsShown())

-- The bubble opens where it was left; dragged, its new place is saved.
ForeverRPDB.positions.ForeverRPBubble = { "TOP", "BOTTOM", 5, 6 }
local function said(text)
    if ForeverRPBubble then ForeverRPBubble:Hide() end
    fire("CHAT_MSG_EMOTE", text, "Aldric Ventegris", "", "", "", "", 0, 0, "", 0, 43, "Player-1-0002")
    return ForeverRPBubble ~= nil and ForeverRPBubble:IsShown()
end
-- An /e line answers only to one's whole name.
assert(not said("regarde Borinette.") and not said("regarde éBorin.") and not said("regarde ailleurs."))
assert(said("regarde Borin.") and said("Borin, là") and said("« Borin »") and said("Borinette et Borin"))
local place = ForeverRPBubble.point
assert(place[1] == "TOP" and place[2] == UIParent and place[3] == "BOTTOM" and place[4] == 5 and place[5] == 6)
function ForeverRPBubble:GetPoint() return "LEFT", UIParent, "RIGHT", 7, 8 end
ForeverRPBubble.scripts.OnDragStop(ForeverRPBubble)
assert(table.concat(ForeverRPDB.positions.ForeverRPBubble, " ") == "LEFT RIGHT 7 8")
assert(#FRP.errors == 0, table.concat(FRP.errors, "\n"))
