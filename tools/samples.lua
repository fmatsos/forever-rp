-- Real lines of the addon for the site: one character, one place, one hour; only chance changes. Loaded by samples.py.
local FRP = FRP_NS
fire("ADDON_LOADED", "ForeverRP")
fire("PLAYER_LOGIN")
math.randomseed(1914)
FRP.lastSnapshot = { skills = {} }
gear, resting, indoors, mounted, zoneName, gameHour = {}, false, false, false, "Loch Modan", 14
FRP.feasts = function() return {} end -- whatever the date of the computer
local NAMES = { ruRU = { "Борин", "Бренна", "Эдда", "Лок Модан" }, koKR = { "보린", "브렌나", "에다", "모단 호수" },
    zhCN = { "博林", "布伦娜", "艾达", "洛克莫丹" }, zhTW = { "博林", "布倫娜", "艾達", "洛克莫丹" } }
local me, she, npc, place = unpack(NAMES[LOCALE] or { "Borin", "Brenna", "Edda", "Loch Modan" })
playerRace, playerSex = "Dwarf", 2
FRP.identity().name = me
ForeverRPCharDB.encounters = ForeverRPCharDB.encounters or {}
ForeverRPCharDB.encounters.companion = { first = time() - 900000, last = time(), days = 5 }
local out = {}
local function put(...) out[#out + 1] = table.concat({ ... }, "\t") end
put("name", "me", me)
for _, tone in ipairs(FRP.TONES) do
    FRP.identity().tone = tone
    put("tone", tone, FRP.tr(FRP.TONE_LABELS[tone]))
    for _, list in ipairs({ FRP.GESTURE_ORDER, { "rest", "look", "tend", "think" } }) do
        for _, gesture in ipairs(list) do
            local alone = list ~= FRP.GESTURE_ORDER
            local target = alone and FRP.NOBODY or gesture == "npc" and { name = npc, full = npc, sex = 3, npc = true, role = "innkeeper", guid = "edda" }
                or { name = she, full = she, sex = 3, race = "Human", class = "MAGE", level = 20, guid = gesture == "friend" and "companion" or "stranger" }
            for _ = 1, 16 do
                ForeverRPCharDB.encounters.stranger = nil
                local prepared = FRP.prepareGesture(gesture, target)
                assert(FRP.sendGesture(target, prepared), gesture)
                put("line", tone, gesture, prepared.line, prepared.move or "")
            end
        end
    end
    -- The journal, as the drafts write it.
    local add = FRP.onJournal
    FRP.onJournal = function() end
    for _, kind in ipairs({ "travel", "death", "met" }) do
        local texts = FRP.DRAFTS[FRP.lang][kind][tone]
        for i = 1, 5 do
            local moment = FRP.journalMoment()
            FRP.addDraft(FRP.renderGesture(texts[(i - 1) % #texts + 1], 2, { place = place, names = she, me = me, deed = "", Deed = "" }), moment, { kind = "site_" .. kind })
            put("page", tone, kind, moment.text)
        end
    end
    FRP.onJournal = add
end
local function label(gesture) return FRP.tr(FRP.GESTURES[gesture].label) end
for _, list in ipairs({ FRP.GESTURE_ORDER, FRP.ALONE_ORDER, FRP.SCENE_ORDER }) do
    for _, gesture in ipairs(list) do put("gesture", gesture, label(gesture)) end
end
-- What Brenna answers: she speaks too, to a dwarf she has just met.
playerRace, playerSex = "Human", 3
FRP.identity().name, FRP.identity().tone = she, "jovial"
for _, gesture in ipairs({ "present", "greet", "toast", "battle", "victory", "farewell" }) do
    for _ = 1, 16 do
        ForeverRPCharDB.encounters.stranger = nil
        local borin = { name = me, full = me, sex = 2, race = "Dwarf", class = "PALADIN", level = 20, guid = "stranger" }
        local prepared = FRP.prepareGesture(gesture, borin)
        assert(FRP.sendGesture(borin, prepared), gesture)
        put("reply", "-", gesture, prepared.line, prepared.move or "")
    end
end
put("name", "she", she)
-- How many pieces the language holds, each one once.
local n, seen = 0, {}
local function count(t)
    for _, kind in ipairs({ "acts", "manners", "speech" }) do
        for _, piece in ipairs(t[kind] or {}) do if not seen[piece] then seen[piece] = true n = n + 1 end end
    end
end
for _, source in pairs(FRP.PIECES[FRP.lang]) do count(source) for _, g in pairs(source.gestures) do count(g) end end
put("count", "pieces", tostring(n))
put("count", "facts", tostring(#FRP.CATALOG))
-- A thousand greetings in a row, the very same circumstances (roll-<locale>.json).
FRP.identity().tone = "jovial"
for _ = 1, 1000 do
    local target = { name = she, full = she, sex = 3, race = "Human", class = "MAGE", level = 20, guid = "stranger" }
    ForeverRPCharDB.encounters.stranger = nil
    local prepared = FRP.prepareGesture("greet", target)
    assert(FRP.sendGesture(target, prepared))
    put("roll", prepared.line)
end
OUTPUT = table.concat(out, "\n")
assert(#FRP.errors == 0, table.concat(FRP.errors, "\n"))
