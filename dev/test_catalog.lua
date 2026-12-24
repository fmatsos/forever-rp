-- Every text of the catalogue in both genders: no leftover markup, no game terms. The other languages: test_language.lua.
local FRP = FRP_NS
local FORBIDDEN = { "niveau", "exalté", "révéré", "quête", "donjon", "réputation", "points", "victoire honorable", "victoires honorables" }
local function check(text, where)
    local variants = type(text.fr) == "table" and text.fr or { text.fr }
    assert(#variants >= 1, where .. " has no text")
    for _, source in ipairs(variants) do
        assert(source ~= "", where .. " has no text")
        for sex = 2, 3 do
            local out = FRP.render(source:gsub("{item}", "Sulfuras"), sex, "Alliance")
            assert(not out:find("[{}|]"), where .. ": " .. out)
            local lower = out:lower()
            assert(not lower:find("%f[%a]xp%f[%A]"), where .. ": xp")
            for _, word in ipairs(FORBIDDEN) do assert(not lower:find(word, 1, true), where .. ": " .. word) end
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
    assert(fact.kind and fact.group, fact.id)
    if fact.matter then assert(not fact.matter:find("[{}|%.!%?]"), fact.matter) end
    assert(fact.notoriety >= 1 and fact.notoriety <= 4, fact.id)
end
for g, row in pairs(FRP.CHARACTER) do
    for l, adjective in pairs(row) do check(adjective, "character " .. g .. "/" .. l) end
end
check(FRP.UNKNOWN_FACE, "unknown face")
assert(FRP.render("{Il|Elle} a croisé le fer avec {enemy}.", 3, "Horde") == "Elle a croisé le fer avec l'Alliance.")
local count = 0
for _ in pairs(ids) do count = count + 1 end
assert(count > 1400, count)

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

-- French elisions in both genders: the legend does not go through the gestures' finishing touch.
local told = {}
for _, fact in ipairs(FRP.CATALOG) do told[#told + 1] = fact.fr end
for _, way in pairs(FRP.WAY_TEXTS.fr) do told[#told + 1] = way.legend end
for _, texts in ipairs(told) do
    for _, source in ipairs(type(texts) == "table" and texts or { texts }) do
        for sex = 2, 3 do
            local out = " " .. FRP.render(source, sex, "Alliance"):lower()
            for _, bad in ipairs({ " que il", " que elle", " de elle", " de d'", " que qu'", " la a ", " le a ", " si il", " la est ", " le est " }) do assert(not out:find(bad, 1, true), out) end
        end
    end
end
assert(#FRP_NS.errors == 0, table.concat(FRP_NS.errors, "\n"))
