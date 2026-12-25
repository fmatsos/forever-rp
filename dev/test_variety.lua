-- Of a thousand texts drawn in a row in the same circumstances, 950 at least are unlike any other: every gesture, scene and page of the
-- journal, in every tone, in the barest moment, in the language that is loaded.
-- A hundred when every test is run, which is quick; a thousand when this one is asked for (fast.py <locale> test_variety.lua): after any
-- change of the generator, of FRP.unsaid or of Shared.lua.
local FRP = FRP_NS
fire("ADDON_LOADED", "ForeverRP")
fire("PLAYER_LOGIN")
math.randomseed(1)
FRP.lastSnapshot = { skills = {} }
gear, resting, indoors, mounted, zoneName, gameHour = {}, false, false, false, "Loch Modan", 14
FRP.feasts = function() return {} end -- whatever the date of the computer
local drawn = DRAWN or 100
local least, poor, LANG = drawn * 0.95, {}, FRP.lang
local function varied(where, draw)
    local seen, n = {}, 0
    for _ = 1, drawn do
        local text = draw()
        assert(text, "nothing: " .. where)
        if not seen[text] then seen[text], n = true, n + 1 end
    end
    if n < least then poor[#poor + 1] = where .. " " .. n end
end
local function click(gesture, target, step)
    local prepared = FRP.prepareGesture(gesture, target, step)
    assert(prepared and FRP.sendGesture(target, prepared), gesture)
    return prepared.text or prepared.line -- what is written in the chat
end

ForeverRPCharDB.encounters.companion = { first = time() - 900000, last = time(), days = 5 }
local function person(gesture)
    local npc = gesture == "npc" or nil
    return { name = "Brenna", full = "Brenna Ventegris", sex = 3, race = not npc and "Human" or nil, class = not npc and "MAGE" or nil, level = 20, npc = npc,
        guid = gesture == "friend" and "companion" or "stranger" }
end
local SKIES = { rain = { "Loch Modan", 1 }, snow = { "Loch Modan", 2 }, sand = { "Loch Modan", 3 }, cold = { "Dun Morogh", 0 }, hot = { "Tanaris", 0 } }
for _, tone in ipairs(FRP.TONES) do
    FRP.identity().tone = tone
    for _, moment in ipairs({ "some", "few", "none", "mounted", "words", "words none" }) do
        ForeverRPDB.settings = { speech = moment:match("few") or moment:match("none"), telling = moment:match("words") }
        mounted = moment == "mounted"
        for _, gesture in ipairs(FRP.GESTURE_ORDER) do
            ForeverRPCharDB.encounters.stranger = nil
            local target = person(gesture)
            local n = 0
            -- "words none" only tells an introduction from "none"; "some" is said to somebody else each time: the name left out, it is as new.
            if moment ~= "words none" or gesture == "present" then
                varied(("%s %s, %s"):format(tone, gesture, moment), function()
                    n = n + 1
                    if moment == "some" and LANG ~= "ru" then target.name = "Brenna" .. string.char(97 + n % 26, 97 + math.floor(n / 26) % 26, 97 + math.floor(n / 676)) end
                    return (click(gesture, target):gsub(target.name, "{target}"))
                end)
            end
        end
    end
    ForeverRPDB.settings, mounted = nil, false
    for _, gesture in ipairs(FRP.ALONE_ORDER) do
        for sky, where in pairs(gesture == "weather" and SKIES or { any = { "Loch Modan", 0 } }) do
            zoneName, weather = where[1], { type = where[2], intensity = 1 }
            for _, telling in ipairs({ "full", "words" }) do
                if telling == "full" or sky == "any" or sky == "rain" then
                    ForeverRPDB.settings = { telling = telling }
                    varied(("%s alone %s, %s, %s"):format(tone, gesture, sky, telling), function() return click(gesture, FRP.NOBODY) end)
                end
            end
        end
    end
    zoneName, weather, ForeverRPDB.settings = "Loch Modan", nil, nil
    for _, scene in ipairs(FRP.SCENE_ORDER) do -- one scene is one text, in three clicks
        local target = FRP.GESTURES[scene].scene.alone and FRP.NOBODY or person("friend")
        varied(tone .. " scene " .. scene, function()
            local lines = {}
            for step = 1, FRP.SCENE_STEPS do lines[step] = click(scene, target, step) end
            return table.concat(lines, "\n")
        end)
    end

    -- The journal. The same text over and over is the worst there can be: whatever a page is made of, it does as well.
    local add, written = FRP.onJournal, nil
    FRP.onJournal = function() end
    local function page(text, kind)
        local moment = FRP.journalMoment()
        FRP.addDraft(text, moment, { kind = kind })
        return moment.text
    end
    for kind, texts in pairs(FRP.DRAFTS[FRP.lang]) do
        if texts[tone] and type(texts[tone][1]) == "string" then
            local text = FRP.renderGesture(texts[tone][1], 2, { place = "Loch Modan", names = "Brenna", deed = "", Deed = "", deeds = "", craft = "", me = "Borin" })
            varied(tone .. " page " .. kind, function() return page(text, "test_" .. kind) end)
        end
    end
    FRP.onJournal = add
end
-- The last page, by another hand.
function FRP.hardcore() return true end
varied("last page", function()
    dead = true
    fire("PLAYER_DEAD")
    runTimers()
    dead = false
    local days = FRP.journal()
    local entries = days[#days].entries
    assert(entries[#entries].draft.kind == "last")
    return entries[#entries].text
end)
table.sort(poor)
assert(#poor == 0, #poor .. " below " .. least .. ": " .. table.concat(poor, "; "))
assert(#FRP.errors == 0, table.concat(FRP.errors, "\n"))
