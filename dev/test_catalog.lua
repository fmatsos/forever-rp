-- Every text of the catalogue, in both languages and both genders: no leftover markup, no game terms.
local FRP = FRP_NS
local FORBIDDEN = {
    fr = { "niveau", "exalté", "révéré", "quête", "donjon", "réputation", "points", "victoire honorable", "victoires honorables" },
    en = { "level", "exalted", "revered", "quest", "dungeon", "reputation", "points", "honorable kill" },
}
-- The second edition is French only until the other packs have its texts (Deeds.lua).
local LANGS = { { "fr", "en" }, { "fr" } }
local function check(text, where, edition)
    for _, lang in ipairs(LANGS[edition or 1]) do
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
    check(fact, fact.id, fact.edition)
    if fact.epithet then check(fact.epithet, fact.id .. " epithet", fact.edition) end
    if fact.past then check(fact.past, fact.id .. " past", fact.edition) end
    assert(fact.kind and fact.group, fact.id)
    if fact.matter then assert(not fact.matter:find("[{}|%.!%?]"), fact.matter) end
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
assert(count > 300, count)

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
for _, fact in ipairs(FRP.CATALOG) do
    for _, source in ipairs(type(fact.fr) == "table" and fact.fr or { fact.fr }) do
        for sex = 2, 3 do
            local out = " " .. FRP.render(source, sex, "Alliance"):lower()
            for _, bad in ipairs({ " que il", " que elle", " de elle", " de d'", " que qu'", " la a ", " le a ", " si il", " la est ", " le est " }) do assert(not out:find(bad, 1, true), out) end
        end
    end
end
