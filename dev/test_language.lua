-- The language that is loaded (node run.mjs <locale>): nothing is missing, every piece is well formed, and lines drawn in
-- thousands of situations fit the chat. What the texts mean is for a reader to judge (sample.mjs).
local FRP = FRP_NS
fire("ADDON_LOADED", "ForeverRP")
fire("PLAYER_LOGIN")
local LANG = FRP.lang
assert(FRP.PIECES[LANG] and FRP.VOICES[LANG] and FRP.ACCENTS[LANG] and FRP.GRAMMAR[LANG] and FRP.ROLES[LANG], "language not loaded: " .. LANG)
-- Game terms never told by a character (rendering rule 1), lower case.
local FORBIDDEN = FRP.GRAMMAR[LANG].forbidden
local COMPLETE = { en = true, fr = true, de = true, es = true, pt = true, ru = true, ko = true, zh = true, tw = true } -- the languages that must have what one does alone, the scenes, the chapters and the wishes

-- Legend, labels: all there, no markup left, both genders.
local function check(texts, where)
    local own = texts[LANG]
    assert(own and own ~= "" and #own > 0, where .. " has no " .. LANG)
    for _, source in ipairs(type(own) == "table" and own or { own }) do
        for sex = 2, 3 do
            for _, side in ipairs({ "Alliance", "Horde" }) do
                local out = FRP.render(source, sex, side)
                assert(not out:find("[{}|]"), where .. ": " .. out)
                for _, word in ipairs(FORBIDDEN) do assert(not FRP.lower(out):find(word, 1, true), where .. ": " .. word) end
            end
        end
    end
end
for _, fact in ipairs(FRP.CATALOG) do
    if fact.cond.worn then check({ [LANG] = fact[LANG]:gsub("{item}", "Sulfuras") }, fact.id) else check(fact, fact.id) end
    if fact.epithet then check(fact.epithet, fact.id .. " epithet") end
    if fact.past then check(fact.past, fact.id .. " past") end
end
for g, row in pairs(FRP.CHARACTER) do for l, adjective in pairs(row) do check(adjective, "character " .. g .. "/" .. l) end end
check(FRP.UNKNOWN_FACE, "unknown face")
for i = 1, 2 do assert(FRP.CHARACTER_FRAME[LANG][i]:find("%%s") and FRP.SALUTATIONS[LANG][i], "frame, salutation " .. i) end
assert(FRP.ENEMY[LANG].Alliance and FRP.ENEMY[LANG].Horde)
for _, tone in ipairs(FRP.TONES) do check(FRP.TONE_LABELS[tone], tone) end
for id, gesture in pairs(FRP.GESTURES) do check(gesture.label, id) end
for kind, response in pairs(FRP.RESPONSE_KINDS) do check(response.label, kind) end
for token, label in pairs(FRP.EMOTE_LABELS) do check(label, token) end
for key, text in pairs(FRP.L) do -- the same %d and %s in the same order as in English: string.format would fail
    local function formats(t) local list = {} for f in t:gsub("%%%%", ""):gmatch("%%[%+%.%d]*%a") do list[#list + 1] = f end return table.concat(list, " ") end
    assert(formats(text) == formats(FRP.ENGLISH[key]), key .. ": " .. text)
    assert(LANG == "en" or text ~= FRP.ENGLISH[key] or key == "SHEET_TITLE" or #text < 12, "not translated: " .. key)
end
for _, row in ipairs(FRP.EMOTE_AT_ME) do assert(FRP.EMOTE_KIND[row[2]], "no kind for " .. row[2]) end
assert(#FRP.EMOTE_AT_ME > 200, #FRP.EMOTE_AT_ME .. " emote texts")
for race in pairs(FRP.VOICES[LANG]) do assert(({ Dwarf = 1, Gnome = 1, NightElf = 1, Human = 1, Orc = 1, Troll = 1, Tauren = 1, Scourge = 1, Skyborne = 1 })[race], race) end
for _, race in ipairs({ "Dwarf", "Gnome", "NightElf", "Human", "Orc", "Troll", "Tauren", "Scourge", "Skyborne" }) do
    local voice = FRP.VOICES[LANG][race]
    assert(voice and #voice.manners > 0, "no voice for " .. race)
    for gesture in ("greet present friend toast battle victory thanks farewell"):gmatch("%a+") do assert(voice.speech[gesture] and #voice.speech[gesture] >= 3, race .. " " .. gesture) end
end

-- The journal: enough drafts of each kind in every tone, none twice, nothing left of the markup for a man or a woman. A place
-- or a deed stands alone between two marks: the client gives any article, gender or number, and nothing can agree with it.
local DRAFTS = { travel = 16, deed = 16, death = 12, met = 10, deaths = 8, capital = 8, home = 6, enemy = 6, met_many = 6, companion = 6, craft = 6,
    faction = 6, war = 6, opening = 5, closing = 5, done = 4 }
local NEEDED = { travel = "place", capital = "place", home = "place", enemy = "place", death = "place", deaths = "place", met = "names", met_many = "names",
    companion = "names", deed = "deed", opening = "me", done = "deeds" }
local MARKS = { ".", "!", "?", "…", "。", "！", "？" }
local function ends(text, marks) for _, mark in ipairs(marks) do if text:sub(-#mark) == mark then return true end end end
local told, journalVars = {}, { place = "Tanaris", me = "Borin", names = "Aldric, Brenna", deed = "le croc", Deed = "Le croc", deeds = "le croc", killer = "Vagash", title = "Le dernier Gardien", item = "Sulfuras", places = "Tanaris, Durotar", craft = "Forge", start = "Brenna, Tanaris" }
local function checkDraft(source, where, key, free)
    where = where .. ": " .. source
    assert(not told[source], "twice, " .. where)
    told[source] = true
    local keys = 0
    for before, found, after in source:gmatch("()({%a+})()") do
        found, before, after = found:sub(2, -2), source:sub(1, before - 1):gsub("%s+$", ""), source:sub(after):gsub("^%s+", "")
        assert(found:lower() == key, "{" .. found .. "}, " .. where)
        keys = keys + 1
        if not free and (key == "place" or key == "deed" or key == "killer" or key == "title" or key == "item" or key == "places" or key == "craft" or key == "start") then
            local colon = ends(before, { ":", "：" })
            assert(before == "" or colon or ends(before, MARKS), "before {" .. found .. "}, " .. where)
            local stop
            for _, mark in ipairs(MARKS) do stop = stop or after:sub(1, #mark) == mark end
            assert(stop, "after {" .. found .. "}, " .. where)
            assert(key ~= "deed" or (found == "deed") == (colon or false), "capital, " .. where)
        end
    end
    assert((keys > 0) == (key ~= nil), "{" .. tostring(key) .. "}, " .. where)
    for sex = 2, 3 do
        playerSex = sex
        local out = FRP.renderGesture(source, 2, journalVars)
        assert(not out:find("[{}%[%]|]") and ends(out, MARKS), out)
        for _, word in ipairs(FORBIDDEN) do assert(not FRP.lower(out):find(word, 1, true), word .. ", " .. where) end
    end
    playerSex = 2
end
do
    local drafts = FRP.DRAFTS[LANG]
    for kind, least in pairs(DRAFTS) do
        for _, tone in ipairs(FRP.TONES) do
            local list = drafts[kind][tone]
            assert(#list >= least, kind .. " " .. tone .. ": " .. #list .. " texts, " .. least .. " wanted")
            for _, source in ipairs(list) do checkDraft(source, kind .. " " .. tone, NEEDED[kind]) end
        end
    end
    for race in pairs(FRP.VOICES[LANG]) do
        assert(#drafts.people[race] >= 3, "people " .. race)
        for _, source in ipairs(drafts.people[race]) do checkDraft(source, "people " .. race) end
    end
    for _, skill in ipairs({ 164, 186, 182, 393, 171, 333, 202, 165, 197, 185, 129, 356 }) do
        assert(#drafts.trade[skill] >= 3, "trade " .. skill)
        for _, source in ipairs(drafts.trade[skill]) do checkDraft(source, "trade " .. skill) end
    end
    -- The sentences of the moment: every subject, in every tone, short, no name nor place in them.
    local MOMENTS = { rain = 5, snow = 5, sand = 3, morning = 5, day = 4, evening = 5, night = 5, inn = 5, city = 4, cold = 4, hot = 4, grim = 4,
        woods = 4, afterfight = 5, returned = 4, mounted = 4, metal = 3, cloak = 3, group = 5, fullday = 4, winterveil = 3, midsummer = 2, hallowsend = 2,
        love = 2, children = 2, fireworks = 2, noblegarden = 2, lunar = 2, harvest = 2, darkmoon = 2 }
    for flag, tones in pairs(FRP.MOMENTS[LANG]) do
        assert(MOMENTS[flag], "moment " .. flag)
        for _, source in ipairs(FRP.TONES) do for _, text in ipairs(tones[source]) do
            checkDraft(text, "moment " .. flag .. " " .. source)
            assert(#text <= 240, #text .. " bytes: " .. text)
        end end
    end
    for flag, least in pairs(MOMENTS) do
        for _, tone in ipairs(FRP.TONES) do
            local list = (FRP.MOMENTS[LANG][flag] or {})[tone] or {}
            assert(#list >= least, "moment " .. flag .. " " .. tone .. ": " .. #list .. " sentences, " .. least .. " wanted")
        end
    end
    -- The turns of a life, and the last page, which another hand writes.
    for kind, need in pairs({ hearth = { 5, "place" }, mount = { 5 }, duel_won = { 5, "names" }, duel_lost = { 5, "names" }, duel_mortal = { 4, "names" }, mourning = { 5, "names" },
        summit = { 6, "craft" }, command = { 5 } }) do
        for _, tone in ipairs(FRP.TONES) do
            assert(#drafts[kind][tone] >= need[1], kind .. " " .. tone)
            for _, source in ipairs(drafts[kind][tone]) do checkDraft(source, kind .. " " .. tone, need[2]) end
        end
    end
    for part, least in pairs({ opening = 8, closing = 8, creature = 5, pack = 4, player = 4, fall = 4, drowning = 4, fire = 4, slime = 3, fatigue = 3, unknown = 4 }) do
        assert(#drafts.last[part] >= least, "last " .. part)
        for _, source in ipairs(drafts.last[part]) do checkDraft(source, "last " .. part, (part == "creature" or part == "pack") and "killer" or nil) end
    end
    -- Looking back, and ahead (Chapters.lua): a language has all of it or none.
    if drafts.chapter or COMPLETE[LANG] then
        for part, need in pairs({ opening = { 4 }, lands = { 4, "places" }, deeds = { 4, "deeds" }, death = { 3 }, deaths = { 3 }, people = { 4, "names" }, closing = { 4 } }) do
            for _, tone in ipairs(FRP.TONES) do
                assert(#drafts.chapter[part][tone] >= need[1], "chapter " .. part .. " " .. tone)
                for _, source in ipairs(drafts.chapter[part][tone]) do checkDraft(source, "chapter " .. part .. " " .. tone, need[2]) end
            end
        end
        for kind, need in pairs({ dream_see = { 6, "place" }, dream_learn = { 4, "craft" }, dream_land = { 6, "place" }, dream_craft = { 4, "craft" } }) do
            for _, tone in ipairs(FRP.TONES) do
                assert(#drafts[kind][tone] >= need[1], kind .. " " .. tone)
                for _, source in ipairs(drafts[kind][tone]) do checkDraft(source, kind .. " " .. tone, need[2]) end
            end
        end
    end
    -- Long stories (Threads.lua): a language has all of it or none.
    if drafts.thread or COMPLETE[LANG] then
        local function all(list, least, where, key)
            assert(#list >= least, where .. ": " .. #list .. " texts, " .. least .. " wanted")
            for _, source in ipairs(list) do checkDraft(source, where, key) end
        end
        for _, tone in ipairs(FRP.TONES) do
            all(drafts.thread.start[tone], 8, "thread start " .. tone, "start")
            all(drafts.thread.open[tone], 5, "thread open " .. tone, "start")
            for age, least in pairs({ today = 4, yesterday = 2, days = 6, long = 6 }) do all(drafts.thread.recall[age][tone], least, "thread " .. age .. " " .. tone, "start") end
        end
        for class in ("WARRIOR PALADIN HUNTER ROGUE PRIEST SHAMAN MAGE WARLOCK DRUID"):gmatch("%a+") do all(drafts.thread.class[class], 4, "thread " .. class) end
    end
    -- How one died, what one read, what is worn, and the frames around them.
    local function name(source, key, where) -- {key} at most, alone between two marks: any name, with or without an article
        assert(not source:gsub("{" .. key .. "}", ""):find("{%a+}"), where .. ": " .. source)
        checkDraft(source, where, source:find("{" .. key .. "}", 1, true) and key or nil)
    end
    local NAMELESS = { fall = true, drowning = true, fire = true, slime = true, fatigue = true, player = true }
    for cause, least in pairs({ fall = 12, drowning = 10, fire = 10, slime = 8, fatigue = 8, creature = 16, pack = 12, player = 10,
        beast = 5, dragon = 5, demon = 5, elemental = 5, giant = 5, undead = 5, humanoid = 5, machine = 5 }) do
        for _, tone in ipairs(FRP.TONES) do
            local list = FRP.DEATHS[LANG][cause][tone]
            assert(#list >= least, cause .. " " .. tone .. ": " .. #list)
            for _, source in ipairs(list) do
                assert((not NAMELESS[cause]) == (source:find("{killer}", 1, true) ~= nil), source)
                name(source, "killer", "death " .. cause)
            end
        end
    end
    local books = 0
    for id, book in pairs(FRP.BOOKS[LANG]) do
        books = books + 1
        assert(book.name ~= "" and (#book == 2 or #book == 4), "book " .. id)
        for _, source in ipairs(book) do name(source, "title", "book " .. id) end
    end
    assert(books >= 89, books .. " books")
    local pieces = {}
    for _, known in pairs(FRP.FAMOUS) do pieces[known.id] = true end
    for id in pairs(pieces) do
        local own = FRP.GEAR[LANG][id]
        assert(own and #own.note >= 1 and #own.say >= 1, "gear " .. id)
        for _, what in ipairs({ "note", "say" }) do for _, source in ipairs(own[what]) do name(source, "item", what .. " " .. id) end end
    end
    for _, kind in ipairs({ "sword", "axe", "mace", "dagger", "staff", "polearm", "bow", "gun", "crossbow", "wand", "fist", "shield", "head", "shoulders", "chest", "cloak" }) do
        local fine = FRP.FINE[LANG][kind]
        assert(#fine.note == 4 and (#fine.say == 2 or #fine.say == 4), kind)
        for _, what in ipairs({ "note", "say" }) do for _, list in ipairs(fine[what]) do
            assert(#list >= 2, kind .. " " .. what)
            for _, source in ipairs(list) do name(source, "item", what .. " " .. kind) end
        end end
    end
    for _, kind in ipairs({ "say", "gear", "book", "death", "page", "words" }) do for _, side in ipairs({ "open", "close" }) do for _, tone in ipairs(FRP.TONES) do
        local list = FRP.FRAMES[LANG][kind][side][tone]
        assert(#list >= 12, kind .. " " .. side .. " " .. tone .. ": " .. #list)
        for _, source in ipairs(list) do checkDraft(source, "frame " .. kind) end
    end end end
    -- Those of a place: two a tone for a region, one for a capital, {place} or not.
    local places = FRP.PLACES[LANG]
    local function checkPlace(texts, least, where)
        for _, tone in ipairs(FRP.TONES) do
            assert(texts and texts[tone] and #texts[tone] >= least, "place " .. where .. " " .. tone)
            for _, source in ipairs(texts[tone]) do checkDraft(source, "place " .. where, source:find("{", 1, true) and "place" or nil) end
        end
    end
    local regions = 0
    for map, texts in pairs(places) do
        if type(map) == "number" then
            regions = regions + 1
            assert(not FRP.CAPITALS[map], map)
            checkPlace(texts, 2, map)
        end
    end
    assert(regions == 44, regions .. " regions")
    for _, kind in ipairs({ "capital", "home", "enemy" }) do for map in pairs(FRP.CAPITALS) do checkPlace(places[kind][map], 1, kind .. " " .. map) end end
    for kind, lists in pairs(FRP.ALLUSIONS[LANG] or {}) do
        for tone, list in pairs(lists) do
            assert(#list > 0, kind .. " " .. tone)
            for _, source in ipairs(list) do checkDraft(source, "allusion " .. kind .. " " .. tone, "deed", true) end
        end
    end
    -- A deed that can be told has a name in the journal: a noun phrase, whatever the language.
    assert(#FRP.untold == 0, #FRP.untold .. " facts untold, " .. (FRP.untold[1] and FRP.untold[1].id or ""))
    local matters = 0
    for _, fact in ipairs(FRP.CATALOG) do
        if fact.matter then
            matters = matters + 1
            assert(not fact.matter:find("[{}%[%]|%.!%?]") and not fact.matter:find("。", 1, true), fact.id .. ": " .. fact.matter)
            for _, word in ipairs(FORBIDDEN) do assert(not FRP.lower(fact.matter):find(word, 1, true), fact.id .. ": " .. word) end
        end
    end
    assert(matters > 1300, matters .. " deeds have a name")
end

-- Every piece: known flags, a manner that belongs to the character, no markup left in the four gender pairs.
local flags = {}
for flag in FRP.SITUATION_FLAGS:gmatch("%S+") do flags[flag] = true end
local vars = { target = "Aldric", salutation = "Bonsoir", me = "Borin" }
local french = LANG == "fr"
local NEVER_TOGETHER = { { "night", "evening" }, { "night", "day" }, { "night", "morning" }, { "evening", "day" }, { "evening", "morning" }, { "day", "morning" },
    { "hot", "cold" }, { "hot", "night" }, { "hot", "inn" }, { "cold", "inn" }, { "outdoors", "inn" }, { "city", "inn" }, { "short", "tall" }, { "man", "woman" }, { "hood", "helmet" }, { "sword", "mace" }, { "rain", "snow" }, { "rain", "inn" }, { "snow", "inn" }, { "snow", "hot" } }
-- The people everyone knows and the places that have a name: no markup left, no game term, the same ones in every language.
do
    local n = 0
    local function look(texts, where, place)
        assert(#texts == 2 or #texts == 4, where .. ": " .. #texts .. " texts")
        for _, text in ipairs(texts) do
            for sex = 2, 3 do
                playerSex = sex
                local out = FRP.renderGesture(text, 2, { place = "Thelsamar" })
                assert(not out:find("[{}%[%]|]") and (place or not text:find("{", 1, true)), where .. ": " .. text)
                assert(not out:find(FRP.GRAMMAR[LANG].close, 1, true) or place, where .. ": " .. text)
                for _, word in ipairs(FORBIDDEN) do assert(not FRP.lower(out):find(word, 1, true), where .. ": " .. word .. ": " .. text) end
            end
        end
        playerSex, n = 2, n + 1
    end
    for id, texts in pairs(FRP.PEOPLE[LANG]) do look(texts, "people " .. id) end
    assert(n > 700, n .. " people")
    n = 0
    -- One never gets the text of another place: a name found twice in a region would.
    local seen, names = {}, GetLocale() == "esMX" and FRP.SPOT_NAMES.es or {}
    for id, spot in pairs(FRP.SPOTS[LANG]) do
        local own = names[id] or { spot.name, spot.region }
        local key = (own[2] or "") .. "|" .. own[1]
        assert(not seen[key] or LANG == "es", id .. " and " .. (seen[key] or 0) .. ": " .. key)
        seen[key] = id
        assert(spot.name and spot.name ~= "", "spot " .. id)
        look(spot, "spot " .. id, true)
    end
    assert(n > 580, n .. " spots")
end

-- The mysterious and the jovial address people their own way, also in what is written once for the polite tones.
for _, pair in ipairs(FRP.GRAMMAR[LANG].familiar or {}) do
    for _, tone in ipairs({ "mysterious", "jovial" }) do
        FRP.identity().tone = tone
        for id in pairs(FRP.PEOPLE[LANG]) do assert(not FRP.wordsFor(id, tone)[1][1]:find(pair[1], 1, true), tone .. " " .. id) end
    end
    FRP.identity().tone = "noble"
    assert(FRP.addressed(pair[1]) == pair[1])
    FRP.identity().tone = nil
end

-- Something for every moment and every piece of gear, in each tone for the weather, the fight and the return.
do
    local count = {}
    for tone, source in pairs(FRP.PIECES[LANG]) do
        local seen = {} -- a piece may be in several lists
        local function look(lists)
            for _, kind in ipairs({ "acts", "manners", "speech" }) do
                for _, piece in ipairs(lists[kind]) do
                    if not seen[piece] then
                        seen[piece] = true
                        local needs = piece.needs or piece[2] or ""
                        for flag in (type(needs) == "table" and table.concat(needs, " ") or needs):gmatch("%a+") do
                            count[flag] = (count[flag] or 0) + 1
                            count[tone .. flag] = (count[tone .. flag] or 0) + 1
                        end
                    end
                end
            end
        end
        look(source)
        for _, lists in pairs(source.gestures) do look(lists) end
    end
    for _, flag in ipairs({ "rain", "snow", "sand", "afterfight", "returned" }) do
        for _, tone in ipairs(FRP.TONES) do assert((count[tone .. flag] or 0) >= 4, tone .. " " .. flag .. ": " .. (count[tone .. flag] or 0)) end
    end
    for flag, least in pairs({ regular = 6, longgone = 3 }) do -- the NPCs one goes back to
        for _, tone in ipairs(FRP.TONES) do assert(not COMPLETE[LANG] or (count[tone .. flag] or 0) >= least, tone .. " " .. flag) end
    end
    for _, flag in ipairs({ "cloak", "helmet", "sword", "axe", "mace", "dagger", "staff", "shield" }) do assert((count[flag] or 0) >= 2, flag .. ": " .. (count[flag] or 0)) end
end
-- The gestures that had the fewest acts (PiecesMore.lua).
for _, tone in ipairs(FRP.TONES) do
    for _, gesture in ipairs({ "toast", "victory", "thanks", "farewell" }) do
        local source, free = FRP.PIECES[LANG][tone].gestures[gesture], 0
        for _, act in ipairs(source.acts) do if #act.needs == 0 then free = free + 1 end end
        assert(#source.acts >= 14 and free >= 8 and #source.speech >= 22, ("%s %s: %d acts, %d for any moment, %d speeches"):format(tone, gesture, #source.acts, free, #source.speech))
    end
end
local sources = {}
-- The ways of a class (Ways.lua): a language has the 27 or none. Their acts and speeches follow the rules of the others.
if FRP.WAY_TEXTS[LANG] or COMPLETE[LANG] then
    local texts = FRP.WAY_TEXTS[LANG]
    for _, kind in ipairs({ "taken", "changed" }) do
        for _, tone in ipairs(FRP.TONES) do
            assert(#texts[kind][tone] >= 4, "way " .. kind .. " " .. tone)
            for _, source in ipairs(texts[kind][tone]) do checkDraft(source, "way " .. kind .. " " .. tone) end
        end
    end
    local heard = {} -- no way speaks, acts or is told like another
    local function once(text, key)
        assert(not heard[text], "twice, ways " .. key .. " and " .. tostring(heard[text]) .. ": " .. text)
        heard[text] = key
    end
    for _, ways in pairs(FRP.WAYS) do
        for _, way in ipairs(ways) do
            local key = way[2]
            local own = assert(texts[key], "no way " .. key)
            assert(#own.legend >= 2 and #own.note >= 4 and #own.say >= 3 and #own.alone.think >= 2 and #own.alone.tend >= 1, "too few for the way " .. key)
            check({ [LANG] = own.legend }, "way " .. key)
            for _, source in ipairs(own.note) do checkDraft(source, "way " .. key) end
            for _, text in ipairs(own.legend) do once(text, key) end
            for _, acts in pairs(own.alone) do for _, act in ipairs(acts) do once(act[1], key) end end
            local speech = {}
            for _, pair in ipairs(own.say) do
                once(pair[1], key)
                assert(#pair == 2 or #pair == 4, "way " .. key .. ": rough and polite, or the four tones")
                for _, text in ipairs(pair) do
                    assert(not text:find("{", 1, true) and #text <= 110, #text .. " bytes, way " .. key .. ": " .. text)
                    speech[#speech + 1] = { text, needs = {}, no = {}, uses = {} }
                end
            end
            sources["alone way " .. key] = { acts = own.alone.think, manners = {}, speech = speech }
            for gesture, least in pairs({ greet = 2, battle = 1 }) do
                local acts = own.toward and own.toward[gesture] or {}
                assert(#acts >= least, "too few acts toward somebody, " .. gesture .. ", way " .. key)
                for _, act in ipairs(acts) do once(act[1], key) end
                sources["toward " .. gesture .. " way " .. key] = { acts = acts, manners = {}, speech = {} }
            end
            sources["alone tend way " .. key] = { acts = own.alone.tend, manners = {}, speech = {} }
        end
    end
end
-- The traits (Traits.lua), the same way: a language has the ten or none.
if FRP.TRAIT_TEXTS[LANG] or COMPLETE[LANG] then
    local texts, heard = FRP.TRAIT_TEXTS[LANG], {}
    local function once(text) assert(not heard[text], "twice in the traits: " .. text) heard[text] = true end
    for _, trait in ipairs(FRP.TRAITS) do
        local own = assert(texts[trait], "no trait " .. trait)
        assert(own.label and own.label ~= "" and #own.note >= 6 and #own.say >= 5, "too few for the trait " .. trait)
        once(own.label)
        for _, source in ipairs(own.note) do checkDraft(source, "trait " .. trait) end
        for _, pair in ipairs(own.say) do
            assert(#pair == 2 or #pair == 4, "trait " .. trait .. ": rough and polite, or the four tones")
            once(pair[1])
            local speech = {}
            for i, text in ipairs(pair) do
                assert(not text:find("{", 1, true) and #text <= 110, #text .. " bytes, trait " .. trait .. ": " .. text)
                speech[i] = { text, needs = {}, no = {}, uses = {} }
            end
            sources["alone say " .. pair[1]] = { acts = {}, manners = {}, speech = speech }
        end
        for gesture, least in pairs({ think = 2, tend = 1, rest = 1, look = 1 }) do
            local acts = own.alone[gesture] or {}
            assert(#acts >= least, "too few acts, " .. gesture .. ", trait " .. trait)
            for _, act in ipairs(acts) do once(act[1]) end
            sources["alone " .. gesture .. " trait " .. trait] = { acts = acts, manners = {}, speech = {} }
        end
    end
end
for tone, source in pairs(FRP.PIECES[LANG]) do
    sources[tone] = source
    for gesture, own in pairs(source.gestures) do sources[tone .. " " .. gesture] = own end
end
for tone, gestures in pairs(FRP.SOLO[LANG] or {}) do for gesture, own in pairs(gestures) do sources["alone " .. tone .. " " .. gesture] = own end end
-- The manners that suit any gesture, any scene and anybody: without condition, five for each thing they take up, and few that open alike.
for _, tone in ipairs(FRP.TONES) do
    local list, by, openings = FRP.SHARED[LANG][tone], {}, {}
    sources["shared " .. tone] = { acts = {}, manners = list, speech = {} }
    for _, piece in ipairs(list) do
        local where, thing, opening = "shared " .. tone .. ": " .. piece[1], piece.uses[1], piece[1]:match("^[^%s']+")
        assert(#piece.needs + #piece.no == 0 and #piece.uses == 1 and not piece[1]:find("{") and not piece.voiced and not piece.after, where)
        assert((thing == "voice") == (piece.mute == true), "voice is mute: " .. where)
        assert(#piece[1] <= (FRP.GRAMMAR[LANG].mannerFirst and 45 or LANG == "ru" and 60 or 40), "long: " .. where)
        by[thing], openings[opening] = (by[thing] or 0) + 1, (openings[opening] or 0) + 1
        assert(FRP.GRAMMAR[LANG].mannerFirst or openings[opening] <= 10, "opens like ten others: " .. where)
    end
    for _, thing in ipairs({ "face", "hand", "eyes", "head", "body", "voice" }) do assert((by[thing] or 0) >= 5, "shared " .. tone .. ": " .. (by[thing] or 0) .. " " .. thing) end
end
for race, voice in pairs(FRP.VOICES[LANG]) do -- the voices: same rules, no act
    for gesture, speech in pairs(voice.speech) do sources[race .. " " .. gesture] = { acts = {}, manners = {}, speech = speech } end
    sources[race] = { acts = {}, manners = voice.manners, speech = {} }
end
for cell, source in pairs(sources) do
    local seen, solo = {}, cell:find("^alone") ~= nil
    for _, kind in ipairs({ "acts", "manners", "speech" }) do
        for _, piece in ipairs(source[kind]) do
            local text, where = piece[1], cell .. " " .. kind .. ": " .. piece[1]
            assert(not seen[text], "twice: " .. where)
            seen[text] = true
            for _, list in ipairs({ piece.needs, piece.no }) do
                for _, flag in ipairs(list) do assert(flags[flag], "unknown flag " .. flag .. " in " .. where) end
            end
            for _, need in ipairs(piece.needs) do for _, no in ipairs(piece.no) do assert(need ~= no, "never fits: " .. where) end end
            local function has(list, flag) for _, f in ipairs(list) do if f == flag then return true end end end
            for _, pair in ipairs(NEVER_TOGETHER) do
                assert(not (has(piece.needs, pair[1]) and has(piece.needs, pair[2])), "never fits: " .. where)
            end
            assert(not (has(piece.no, "short") and has(piece.no, "tall")) or has(piece.needs, "npc"), "never fits a player: " .. where)
            -- No comma in an act: "..., half serious" and "et lâche : ..." would read as one description.
            if kind == "acts" then
                assert(not text:find(",") and (solo or text:find("{target", 1, true) or LANG == "ru") and not text:find("^%u"), where)
                for _, thing in ipairs(piece.uses) do assert(thing ~= "depart" or piece.mute, "speaks once gone: " .. where) end
            end
            if kind ~= "speech" and french then -- gear is only named when it is worn
                for word, flag in pairs({ [" cape"] = "cloak", capuche = "hood", casque = "helmet", ["couvre%-chef"] = "headgear", ["%f[%a]gants?%f[%A]"] = "gloves", ["ses bottes"] = "boots", ceinture = "belt",
                    [" son arme"] = "weapon", bouclier = "shield", [" sa hache"] = "axe", [" sa masse"] = "mace", [" sa lame"] = "sword", [" sa dague"] = "dagger", [" son bâton"] = "staff" }) do
                    assert(not text:find(word) or has(piece.needs, flag), "worn? " .. where)
                end
            end
            if kind == "manners" and french then
                local first = text:match("^[^%s']+")
                assert(({ en = 1, sans = 1, d = 1, avec = 1, comme = 1, du = 1, et = piece.voiced })[first] and (first == "et") == (piece.voiced == true), "whose? " .. where)
            end
            if kind ~= "speech" then assert(not text:find(FRP.GRAMMAR[LANG].close, 1, true), "a speech in the act: " .. where) end
            if kind == "speech" then assert((text:find("[%.!%?]$") or text:find("。$") or text:find("！$") or text:find("？$")), where) end
            for _, pair in ipairs({ { 2, 2 }, { 2, 3 }, { 3, 2 }, { 3, 3 } }) do
                playerSex = pair[2]
                assert(not FRP.renderGesture(text, pair[1], vars):find("[{}%[%]|]"), where)
            end
        end
    end
end
playerSex = 2

-- What one does alone: nobody in it, something for every weather, and for the barest moments. The scenes: three steps, whole lines.
assert(not COMPLETE[LANG] or FRP.SOLO[LANG] and FRP.SCENES[LANG], "nothing to do alone")
local function fitting(pieces, f)
    local n = 0
    for _, piece in ipairs(pieces) do
        local ok = true
        for _, flag in ipairs(piece.needs) do ok = ok and f[flag] end
        for _, flag in ipairs(piece.no) do ok = ok and not f[flag] end
        if ok then n = n + 1 end
    end
    return n
end
local ABOUT_ONE = {} -- the flags that tell of somebody else
for flag in ([[npc stranger known companion guild younger seasoned liked man woman short tall samepeople dwarf gnome elf human orc troll tauren undead skyborne warrior
    paladin hunter rogue priest shaman mage warlock druid healer armored counter outofreach regular longgone]]):gmatch("%a+") do ABOUT_ONE[flag] = true end
local owned = {}
for _, packs in ipairs({ FRP.WAY_TEXTS[LANG] or {}, FRP.TRAIT_TEXTS[LANG] or {} }) do for key, own in pairs(packs) do owned[key] = own end end
for key, way in pairs(owned) do
    for _, acts in pairs(way.alone or {}) do
        for _, act in ipairs(acts) do
            assert(not act[1]:find("{%a"), "to nobody: way " .. key .. ": " .. act[1])
            for _, flag in ipairs(act.needs) do assert(not ABOUT_ONE[flag], flag .. " tells of somebody else, way " .. key .. ": " .. act[1]) end
        end
    end
end
if FRP.SOLO[LANG] then
    for _, tone in ipairs(FRP.TONES) do
        for _, gesture in ipairs(FRP.ALONE_ORDER) do
            local source, where = FRP.SOLO[LANG][tone][gesture], "alone " .. tone .. " " .. gesture
            assert(#source.acts >= (gesture == "weather" and 14 or 12) and #source.manners >= 5 and #source.speech >= 5, where)
            for _, kind in ipairs({ "acts", "manners", "speech" }) do for _, piece in ipairs(source[kind]) do
                assert(not piece[1]:find("{%a") and not piece.weak, "to nobody: " .. where .. ": " .. piece[1])
                for _, flag in ipairs(piece.needs) do assert(not ABOUT_ONE[flag], flag .. ", " .. where) end
            end end
            local skies = gesture == "weather" and { rain = 3, snow = 3, cold = 3, hot = 3, sand = 2 } or { outdoors = 6 }
            for sky, least in pairs(skies) do
                for _, part in ipairs({ "morning", "day", "evening", "night" }) do
                    if not (sky == "hot" and part == "night") then
                        local f = { alone = true, outdoors = true, [sky] = true, [part] = true, [tone] = true }
                        assert(fitting(source.acts, f) >= least and fitting(source.speech, f) >= (gesture == "weather" and 1 or 3), where .. " " .. sky .. " " .. part)
                    end
                end
            end
            if gesture ~= "weather" then for _, place in ipairs({ "inn", "city" }) do assert(fitting(source.acts, { alone = true, [place] = true, night = true }) >= 5, where .. " " .. place) end end
        end
    end
    local linesOf = {}
    for _, id in ipairs(FRP.SCENE_ORDER) do
        for _, tone in ipairs(FRP.TONES) do
            local steps = FRP.SCENES[LANG][id][tone]
            assert(#steps == FRP.SCENE_STEPS, id .. " " .. tone)
            for n, step in ipairs(steps) do
                local free = 0
                for _, piece in ipairs(step) do
                    local text, where = piece[1], ("%s %s %d: %s"):format(id, tone, n, piece[1])
                    assert(not linesOf[text], "twice: " .. where)
                    linesOf[text] = true
                    if #piece.needs + #piece.no == 0 then free = free + 1 end
                    for _, list in ipairs({ piece.needs, piece.no }) do for _, flag in ipairs(list) do assert(flags[flag] and not (FRP.GESTURES[id].scene.alone and ABOUT_ONE[flag]), flag .. ", " .. where) end end
                    assert(not text:gsub("{target:?%d?}", ""):find("{%a+}") and not (FRP.GESTURES[id].scene.alone and text:find("{target", 1, true)), where)
                    for sex = 2, 3 do
                        playerSex = sex
                        local out = FRP.renderGesture(text, 5 - sex, vars)
                        assert(not out:find("[{}%[%]|]") and #out <= 220 and not out:find("^%u"), where)
                        assert(ends(out, MARKS) or ends(out, { FRP.GRAMMAR[LANG].close:gsub("^%s+", "") .. "" }), "end, " .. where)
                        for _, word in ipairs(FORBIDDEN) do assert(not FRP.lower(out):find(word, 1, true), word .. ", " .. where) end
                    end
                    playerSex = 2
                end
                assert(#step >= 3 and free >= 2, ("%s %s %d: %d lines, %d for any moment"):format(id, tone, n, #step, free))
            end
        end
    end
end

-- Every speech in every accent: none is broken by a rule, and a people that speaks in full never drops a "ne".
for race, voice in pairs(FRP.VOICES[LANG]) do
    for _, tone in ipairs(FRP.TONES) do
        local lists = { FRP.PIECES[LANG][tone].speech }
        for _, source in pairs(FRP.PIECES[LANG][tone].gestures) do lists[#lists + 1] = source.speech end
        for _, speech in pairs(voice.speech) do lists[#lists + 1] = speech end
        for _, list in ipairs(lists) do
            for _, piece in ipairs(list) do
                local said = FRP.accent(race, tone, piece[1])
                local where = race .. " " .. tone .. ": " .. said
                assert(#said > 3 and not said:find("^%s") and not said:find("  ") and (not french or not said:find("[%.!%?] %l")), where)
                if voice.accent == "calm" then assert(not said:find("!") and not said:find("！") and not said:find("¡"), where) end
                assert(not french or not said:find("ne n'") and not said:find(" ne ne ") and not said:find("[Ii]l ne il") and not said:find("[Jj]e tu ") and not said:find(" ne tu "), where)
                if french and voice.accent == "unworn" and tone == "rough" then
                    for sentence in said:gsub("[nmtls]os? pas%f[%A]", ""):gsub("[tmsl]es pas%f[%A]", ""):gmatch("[^%.!%?]+") do
                        local denies = sentence:find("[%l'] pas%f[%A]") or sentence:find("[%l'] rien%f[%A]")
                        assert(not denies or sentence:find("[Nn]e ") or sentence:find("[Nn]'"), where)
                    end
                    assert(not (" " .. said):find(" [Tt]'[ae]s ") and not said:find("Y a "), where)
                end
            end
        end
    end
end
-- The barest situations (nothing known of the target, on horseback or not, at the inn or not) leave a choice of acts,
-- and a speech for each of them.
for _, tone in ipairs(FRP.TONES) do
    FRP.identity().tone = tone
    for gesture in ("friend toast battle victory thanks farewell"):gmatch("%a+") do
        for n = 0, 31 do
            local function bit(i) return math.floor(n / 2 ^ i) % 2 == 1 end
            local target = { name = "Pim", npc = bit(0) or nil, role = bit(0) and "merchant" or nil }
            if bit(1) and not bit(0) then target.race, target.class, target.level = "Human", "WARRIOR", 60 end
            mounted, resting, gameHour = bit(2), bit(3), bit(4) and 23 or 7
            if not (target.npc and (gesture == "friend" or gesture == "toast" or gesture == "battle" or gesture == "victory")) then
                local f, source = FRP.situation(gesture, target), FRP.generatorPieces(gesture)
                assert(fitting(source.acts, f) >= 3 and fitting(source.speech, f) >= 5, ("too few: %s %s %d"):format(tone, gesture, n))
            end
        end
    end
end
mounted, resting, gameHour = false, false, 14

-- Random situations: well formed, short enough for the chat, no game terms, no mute act followed by a speech.
FRP.lastSnapshot = { skills = { [164] = 60, [186] = 86 } }
local function any(list) return list[math.random(#list)] end
math.randomseed(1)
local count, longest = 0, 0
for _ = 1, 4000 do
    FRP.identity().tone = any(FRP.TONES)
    zoneName, gameHour = any({ "Loch Modan", "Dun Morogh", "Forgefer", "Tanaris", "Bois de la Pénombre" }), math.random(0, 23)
    playerRace = any({ "Dwarf", "Gnome", "Human", "NightElf", "Orc", "Troll", "Tauren", "Scourge", "Skyborne", "Unknown" })
    resting, mounted, playerSex = math.random() < 0.3, math.random() < 0.2, any({ 2, 3 })
    playerClass = any({ "PALADIN", "WARRIOR", "MAGE" })
    gear = any({ {}, { 401, [5] = 401, [6] = 401, [8] = 402, [10] = 401, [15] = 401, [16] = 210 }, { 404, [5] = 404, [15] = 401, [16] = 207, [17] = 406 }, { 403, [5] = 403, [16] = 205 },
        { [16] = 200 }, { 402, [16] = 215, [17] = 215 } })
    weather = { type = math.random(0, 4), intensity = any({ 0, 0.5 }) }
    dead = true
    fire("PLAYER_DEAD")
    dead, now = false, now + 10000
    if math.random() < 0.3 then fire("PLAYER_UNGHOST") end
    if math.random() < 0.3 then fire("PLAYER_REGEN_ENABLED") end
    local npc = math.random() < 0.4
    local target = { name = any({ "Aldric", "Brenna", "Élise" }), sex = any({ 2, 3 }), guid = "x" .. math.random(3), npc = npc }
    if npc then target.role, target.welcome = any({ "innkeeper", "guard", "smith", "merchant", "trainer", "none" }), math.random() < 0.5
    else
        target.race, target.class, target.level = any({ "Dwarf", "Gnome", "Human", "NightElf", "Orc", "Troll", "Tauren", "Scourge", "Skyborne" }), any({ "ROGUE", "MAGE", "PALADIN", "DRUID" }), math.random(1, 60)
    end
    if FRP.SOLO[LANG] and math.random() < 0.25 then
        target, npc = FRP.NOBODY, false
    end
    local gesture = target.alone and any({ "rest", "look", "tend", "think" }) or npc and any({ "npc", "thanks", "farewell" }) or any({ "greet", "present", "friend", "toast", "battle", "victory", "thanks", "farewell" })
    local class = any({ "WARRIOR", "PALADIN", "HUNTER", "ROGUE", "PRIEST", "SHAMAN", "MAGE", "WARLOCK", "DRUID" })
    local way = FRP.WAYS[class][math.random(3)][2]
    function FRP.way() return way end
    local trait, other = any(FRP.TRAITS), any(FRP.TRAITS)
    function FRP.traits() return FRP.TRAIT_TEXTS[LANG] and { trait, other } or {} end
    local line, pieces = FRP.chooseLine(gesture, target)
    FRP.markPieces(pieces)
    count = count + 1
    assert(not line:find("[{}%[%]|]") and not line:find("  ") and not line:find(" ,") and (LANG ~= "fr" or not line:find("%f[%a]de [AEIOU]")), line)
    assert(#line <= 255, #line .. " bytes: " .. line)
    longest = math.max(longest, #line)
    for _, word in ipairs(FORBIDDEN) do assert(not FRP.lower(line):find(word, 1, true), line) end
        if pieces[1].weak then assert(line:find(FRP.grammar().close, 1, true), "no greeting: " .. line) end
    if pieces[1].mute then assert(not line:find(FRP.grammar().close, 1, true), line) end
    if gesture == "present" then assert(line:find("Borin", 1, true), "an introduction gives the name: " .. line) end
    if gesture ~= "present" then assert(not line:find("Borin", 1, true), line) end
end
playerSex, playerRace, playerClass, resting, mounted, zoneName, gameHour = 2, "Dwarf", "PALADIN", false, false, "Loch Modan", 14
gear, weather = { [15] = 401 }, { type = 0, intensity = 0 }

if LANG == "ru" then -- the preposition grows before two consonants
    local finish = FRP.grammar().finish
    assert(finish("чокается с стражником") == "чокается со стражником" and finish("чокается с Стефаном") == "чокается со Стефаном")
    assert(finish("чокается с Семеном") == "чокается с Семеном" and finish("чокается с Борином") == "чокается с Борином")
    assert(finish("чокается с Всеволодом") == "чокается со Всеволодом" and finish("чокается с Виктором") == "чокается с Виктором")
end

for _ = 1, 30 do -- the examples keep the markup, cases included
    local example = FRP.exampleLines("greet", 1)[1]
    for _, ending in ipairs({ "а", "у", "е", "ом" }) do assert(not example:find("{target}" .. ending, 1, true), example) end
end
assert(#FRP.exampleLines("greet", 3) == 3 and FRP.exampleLines("greet", 1)[1]:find("{target", 1, true) or LANG == "ru")
-- One's name in someone's /e line, whatever the signs around it.
for _, text in ipairs({ "x Borin.", "Borin", "« Borin »", "«Borin»", "„Borin“", "“Borin”", "¡Borin!", "¿Borin?", "x Borin…", "l’ami—Borin" }) do assert(FRP.namesMe(text), text) end
for _, text in ipairs({ "x", "Borinette", "«Borinette»", "éBorin", "Boring!" }) do assert(FRP.namesMe(text) == (FRP.grammar().glued == true and text:find("Borin", 1, true) ~= nil), text) end
local decline = DeclineName
function DeclineName() return "", "", "", "", "" end -- a client that declines nothing: no endless search, the name as it is
assert(not FRP.namesMe("x") and FRP.renderGesture("{target:4}", 2, { target = "Aldric" }) == "Aldric")
DeclineName = decline

-- The windows in this language: every emote text of the client offers replies, the target gets gestures, the pages hold.
for _, emote in ipairs(FRP.EMOTE_AT_ME) do
    local text = emote[1]:gsub("^%^", ""):gsub("%$$", ""):gsub("%(%.%-%)", "Aldric"):gsub("%.%-", "Aldric"):gsub("%%(.)", "%1")
    if ForeverRPBar then ForeverRPBar:Hide() end
    fire("CHAT_MSG_TEXT_EMOTE", text, "Aldric Ventegris", "", "", "", "", 0, 0, "", 0, 42, "Player-1-0002")
    assert(ForeverRPBar:IsShown() and FRP.gestureSources.reply.title == text, text)
end
fire("PLAYER_TARGET_CHANGED")
local offered = FRP.gestureSources.target.entries[1].preview
assert(offered:find("Aldric", 1, true) or LANG == "ru", offered)
-- However much one wants to talk, every tone has a line for every gesture.
ForeverRPDB.settings = {}
for _, tone in ipairs(FRP.TONES) do
    FRP.identity().tone = tone
    for _, speech in ipairs({ "none", "few", "many" }) do
        ForeverRPDB.settings.speech = speech
        for _, gesture in ipairs(FRP.GESTURE_ORDER) do
            for _ = 1, 2 do assert(#FRP.chooseLine(gesture, { name = "Aldric", sex = 2, npc = gesture == "npc" or nil }) > 3) end
        end
    end
end
ForeverRPDB.settings, FRP.identity().tone = nil, nil
-- Movements: words of the acts that call for one, in every language; what is said is found between the marks.
local called, moves = {}, 0
for _, tone in ipairs(FRP.TONES) do
    FRP.identity().tone = tone
    for _, gesture in ipairs(FRP.GESTURE_ORDER) do
        for _, act in ipairs(FRP.generatorPieces(gesture).acts) do
            local move = FRP.moveFor(gesture, { act })
            if move and move ~= FRP.usualMove(gesture) then called[move], moves = true, moves + 1 end
        end
    end
end
FRP.identity().tone = nil
assert(called.NOD and called.BOW and moves > 25, moves .. " acts with a movement of their own")
-- Words of the journal that call for a movement when it is read: the same movements in every language, that the client has.
do
    local known, rows = {}, {}
    for _, token in ipairs(FRP.MOVES) do known[token] = true end
    for _, row in ipairs(FRP.READ_WORDS[FRP.lang]) do
        assert(known[row[1]] and #row > 1, row[1])
        for i = 2, #row do
            assert(FRP.lower(row[i]) == row[i] and not row[i]:find("%p"), row[i])
            assert(FRP.readingMove(row[i]) == row[1], row[i])
        end
        rows[#rows + 1] = row[1]
    end
    assert(table.concat(rows, " ") == "MOURN CRY LAUGH DRINK PRAY VICTORY ANGRY GASP THANK WAVE PONDER", table.concat(rows, " "))
end
local EXPECTED = { -- act -> its movement
    fr = { ["hoche la tête"] = "NOD", ["fait signe à {target} de se taire"] = "NOD", ["s'incline devant {target}"] = "BOW" },
    en = { ["bows [his|her] head to {target}"] = "NOD", ["shakes [his|her] head"] = "NO", ["bows to {target}"] = "BOW", ["rises with [his|her] cup to salute {target}"] = "DRINK",
        ["offers a warm {salutation}"] = "HAIL", ["looks {target} over from head to foot"] = "HAIL" },
    de = { ["stößt mit der Faust gegen die von {target}"] = "HAIL", ["schüttelt den Kopf"] = "NO", ["nickt {target} zu"] = "NOD", ["macht einen Knicks"] = "BOW" },
    es = { ["niega con la cabeza"] = "NO", ["inclina la cabeza ante {target}"] = "NOD", ["se planta con los brazos en jarras"] = "HAIL" },
    pt = { ["nega com a cabeça"] = "NO", ["acena com a cabeça para {target}"] = "NOD", ["examina {target} da cabeça aos pés"] = "HAIL", ["pousa a mão no coração"] = "HAIL" },
    ru = { ["стискивает {target:2} руку"] = "HAIL", ["кивает {target:2}"] = "NOD", ["рассказывает о своем из клана"] = "HAIL", ["кланяется {target:2}"] = "BOW" },
    ko = { ["{target}의 부탁을 거절한다"] = "HAIL", ["고개를 젓는다"] = "NO", ["{target}에게 고개를 끄덕인다"] = "NOD", ["{target}에게 넙죽 절한다"] = "BOW" },
    zh = { ["朝{target}摇了摇头"] = "NO", ["冲{target}点点头"] = "NOD", ["向{target}行礼"] = "BOW" },
    tw = { ["朝{target}搖頭"] = "NO", ["向{target}點頭"] = "NOD", ["向{target}行禮"] = "BOW" },
}
for act, expected in pairs(EXPECTED[LANG]) do
    local got = FRP.moveFor("greet", { { act } })
    assert(got == expected, act .. " " .. tostring(got))
end
local grammar = FRP.grammar()
assert(FRP.spokenPart("x" .. grammar.open .. "Borin" .. grammar.close) == "Borin" and FRP.spokenPart("x" .. grammar.stop) == nil)
FRP.refresh()
-- Only the editions this language has are looked for: the next one it gets will find old deeds, not new ones.
local latest = 1
for _, fact in ipairs(FRP.CATALOG) do latest = math.max(latest, fact.edition or 1) end
assert(ForeverRPCharDB.lookedFor.quest == latest, ForeverRPCharDB.lookedFor.quest)
FRP.toggleSheet()
ForeverRPSheet.whyButton.scripts.OnClick()
for _, page in pairs(FRP.optionPages) do page:Show() page.scripts.OnShow() page.scripts.OnHide() page:Hide() end
FRP.toggleJournal()
assert(ForeverRPJournal:IsShown() and FRP.addEntry("Borin", FRP.journalMoment()) and #FRP.dayName(1) > 3 and #FRP.dayName(12) > 3)
for hour = 0, 23 do assert(not FRP.momentName({ hour = hour, place = "Loch Modan" }):find("%%")) end
for _, line in ipairs(FRP.spokenLines(FRP.L.JOURNAL_BLANK:rep(40))) do assert(#line <= 255) end
FRP.toggleJournal()
FRP.identity().look = "Aldric"
local look = FRP.tooltipLines()[1][1]
assert(look:find("Aldric", 1, true) and #look > 7 and not look:find("^[ :%.]") and not look:find("^："), look)
FRP.identity().look = nil
assert(#FRP.errors == 0, table.concat(FRP.errors, "\n"))
printed[#printed + 1] = ("%d lines drawn, the longest %d bytes"):format(count, longest)
