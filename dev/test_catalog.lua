-- Every text of the catalogue, in both languages and both genders: no leftover markup, no game terms.
local FRP = FRP_NS
local FORBIDDEN = {
    fr = { "niveau", "exalté", "révéré", "quête", "donjon", "réputation", "points", "victoire honorable", "victoires honorables" },
    en = { "level", "exalted", "revered", "quest", "dungeon", "reputation", "points", "honorable kill" },
}
local function check(text, where)
    for _, lang in ipairs({ "fr", "en" }) do
        local variants = type(text[lang]) == "table" and text[lang] or { text[lang] }
        assert(#variants >= 1, where .. " has no " .. lang)
        for _, source in ipairs(variants) do
        assert(type(source) == "string" and source ~= "", where .. " has no " .. lang)
        for _, sex in ipairs({ 2, 3 }) do
            FRP.lang = lang
            local out = FRP.render(source, sex, "Alliance")
            assert(not out:find("[{}|]"), where .. " " .. lang .. ": " .. out)
            local lower = out:lower()
            assert(not lower:find("%f[%a]xp%f[%A]"), where .. ": xp")
            for _, word in ipairs(FORBIDDEN[lang]) do assert(not lower:find(word, 1, true), where .. ": " .. word) end
        end
        end
    end
end
local ids = {}
for _, fact in ipairs(FRP.CATALOG) do
    assert(not ids[fact.id], "duplicate " .. fact.id)
    ids[fact.id] = true
    check(fact, fact.id)
    if fact.epithet then check(fact.epithet, fact.id .. " epithet") end
    if fact.past then check(fact.past, fact.id .. " past") end
    assert(fact.notoriety >= 1 and fact.notoriety <= 4, fact.id)
end
for g, row in pairs(FRP.CHARACTER) do
    for l, adjective in pairs(row) do check(adjective, "character " .. g .. "/" .. l) end
end
check(FRP.UNKNOWN_FACE, "unknown face")
FRP.lang = "fr"
assert(FRP.render("{Il|Elle} a croisé le fer avec {enemy}.", 3, "Horde") == "Elle a croisé le fer avec l'Alliance.")
local count = 0
for _ in pairs(ids) do count = count + 1 end
assert(count > 60, count)

-- Gesture lines: every tone, both languages, the four gender pairs (target, self); a verb first (rule 8).
FRP.lang = "fr"
for _, id in ipairs(FRP.GESTURE_ORDER) do
    local gesture = FRP.GESTURES[id]
    for _, tone in ipairs(FRP.TONES) do -- never a gesture that can only repeat itself
        assert(#gesture.lines[tone].fr >= 2 and #gesture.lines[tone].fr == #gesture.lines[tone].en, id .. " " .. tone)
    end
    assert(gesture.label.fr and gesture.label.en, id)
    for _, tone in ipairs(FRP.TONES) do
        for _, lang in ipairs({ "fr", "en" }) do
            local lines = gesture.lines[tone][lang]
            assert(#lines >= 1, id .. " " .. tone .. " " .. lang)
            for _, line in ipairs(lines) do
                for _, pair in ipairs({ { 2, 2 }, { 2, 3 }, { 3, 2 }, { 3, 3 } }) do
                    playerSex = pair[2]
                    local out = FRP.renderGesture(line, pair[1], { cible = "Aldric", salutation = "Bonsoir", lieu = "Forgefer" })
                    assert(not out:find("[{}%[%]|]"), id .. ": " .. out)
                    assert(out:find("^%l") or out:find("^\195[\160-\190]"), id .. " must start with a verb: " .. out)
                    for _, word in ipairs(FORBIDDEN[lang]) do assert(not out:lower():find(word, 1, true), id .. ": " .. word) end
                end
            end
        end
    end
end
playerSex = 2
-- Every emote the client can aim at you has a kind of reply; every kind is listed, its replies labelled.
for _, row in ipairs(FRP.EMOTE_AT_ME) do assert(FRP.EMOTE_KIND[row[2]], "no kind for " .. row[2]) end
local listed = {}
for _, kind in ipairs(FRP.RESPONSE_ORDER) do listed[kind] = true end
for kind, response in pairs(FRP.RESPONSE_KINDS) do
    assert(listed[kind], kind .. " missing from RESPONSE_ORDER")
    assert(response.label.fr and response.label.en, kind)
    for _, reply in ipairs(response.emotes) do assert(FRP.EMOTE_LABELS[reply], kind .. " -> " .. reply) end
    assert(not response.gesture or FRP.GESTURES[response.gesture], kind)
end
for token, kind in pairs(FRP.EMOTE_KIND) do assert(FRP.RESPONSE_KINDS[kind], token .. " -> " .. kind) end
for token, label in pairs(FRP.EMOTE_LABELS) do assert(label.fr and label.en, token) end
assert(#FRP.EMOTE_AT_ME > 200, "French emote texts loaded")
