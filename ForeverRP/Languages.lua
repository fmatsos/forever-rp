local _, FRP = ...

-- What changes with the language (docs/design.md 3.7). No text is written in the code: everything a player reads is in
-- the packs, Languages/<locale>/, which FRP.addLanguage takes in. English is the reference, always loaded: what a language
-- lacks is shown in English. dev/LANGUAGES.md tells how to write one.

local LANGS = { frFR = "fr", deDE = "de", esES = "es", esMX = "es", ptBR = "pt", ruRU = "ru", koKR = "ko", zhCN = "zh", zhTW = "tw" }
FRP.lang = LANGS[GetLocale()] or "en" -- English and Italian clients (the game has no Italian text)

FRP.L = {} -- the interface, in the player's language: L.KEY
-- By language: { fr = ..., en = ... }, or by key and then by language for the labels.
for name in ([[PIECES VOICES ACCENTS ROLES GRAMMAR SALUTATIONS CHARACTER CHARACTER_FRAME ENEMY UNKNOWN_FACE TONE_LABELS EMOTE_LABELS
    MOVE_WORDS READ_WORDS DRAFTS PLACES ALLUSIONS PEOPLE SPOTS SPOT_NAMES FEAST_DRAFTS MOMENTS DEATHS BOOKS GEAR FINE FRAMES SHARED SOLO SCENES WAY_TEXTS TRAIT_TEXTS]]):gmatch("%S+") do FRP[name] = {} end

-- The text of the player's language in { fr = ..., en = ... }.
function FRP.tr(texts) return texts[FRP.lang] or texts.en end
function FRP.grammar() return FRP.GRAMMAR[FRP.lang] or FRP.GRAMMAR.en end
-- Between two sentences: nothing in the languages without spaces.
function FRP.space() return FRP.grammar().pairs and "" or " " end
-- A text written for the three polite tones, as one's own tone addresses people (grammar.familiar).
function FRP.addressed(text)
    local tone = FRP.tone()
    if tone ~= "mysterious" and tone ~= "jovial" then return text end
    for _, pair in ipairs(FRP.grammar().familiar or {}) do text = text:gsub(pair[1], pair[2]) end
    return text
end
-- Texts given in the order { rough, noble, mysterious, jovial }, or { rough, polite }: the one of a tone.
local ORDER = { rough = 1, noble = 2, mysterious = 3, jovial = 4 }
function FRP.byTone(texts, tone) return texts[ORDER[tone]] or texts[2] end

-- For the files that add to Pieces.lua: add(tone, "greet friend", "acts", pieces).
function FRP.addPieces(lang)
    local P = FRP.PIECES[lang]
    return function(tone, gestures, kind, pieces)
        for gesture in gestures:gmatch("%a+") do
            local source = gesture == "greet" and P[tone] or P[tone].gestures[gesture]
            for _, piece in ipairs(pieces) do source[kind][#source[kind] + 1] = piece end
        end
    end
end

-- T: the whole of a pack, or the part one of its files gives.
function FRP.addLanguage(lang, T)
    local function whole(target, texts) if texts then target[lang] = texts end end
    local function each(targets, texts)
        for key, text in pairs(texts or {}) do
            targets[key] = targets[key] or {}
            targets[key][lang] = text
        end
    end
    if lang == "en" and T.ui then FRP.ENGLISH = T.ui end -- for the tests
    if lang == "en" or lang == FRP.lang then for key, text in pairs(T.ui or {}) do FRP.L[key] = text end end
    for _, fact in ipairs(FRP.CATALOG) do
        local texts = T.catalog and T.catalog[fact.id]
        if texts then
            fact[lang] = texts.text
            for _, part in ipairs({ "epithet", "past" }) do
                if texts[part] then
                    fact[part] = fact[part] or {}
                    fact[part][lang] = texts[part]
                end
            end
            if lang == FRP.lang then fact.matter = texts.matter end
        end
    end
    for good, row in pairs(T.character or {}) do
        FRP.CHARACTER[good] = FRP.CHARACTER[good] or {}
        each(FRP.CHARACTER[good], row)
    end
    each(FRP.TONE_LABELS, T.tones)
    each(FRP.EMOTE_LABELS, T.emotes)
    for id, text in pairs(T.gestures or {}) do each(FRP.GESTURES[id], { label = text }) end
    for kind, text in pairs(T.kinds or {}) do each(FRP.RESPONSE_KINDS[kind], { label = text }) end
    whole(FRP.CHARACTER_FRAME, T.characterFrame)
    whole(FRP.ENEMY, T.enemy)
    whole(FRP.UNKNOWN_FACE, T.unknownFace)
    whole(FRP.SALUTATIONS, T.salutations)
    whole(FRP.GRAMMAR, T.grammar)
    whole(FRP.ROLES, T.roles)
    whole(FRP.MOVE_WORDS, T.moves)
    whole(FRP.READ_WORDS, T.readMoves)
    whole(FRP.PIECES, T.pieces)
    whole(FRP.VOICES, T.voices)
    whole(FRP.ACCENTS, T.accents)
    whole(FRP.DRAFTS, T.drafts)
    for kind, texts in pairs(T.turns or {}) do FRP.DRAFTS[lang][kind] = texts end -- after Journal.lua
    whole(FRP.PLACES, T.places)
    whole(FRP.ALLUSIONS, T.allusions)
    whole(FRP.PEOPLE, T.people)
    whole(FRP.SPOTS, T.spots)
    whole(FRP.FEAST_DRAFTS, T.feasts)
    whole(FRP.MOMENTS, T.moments)
    whole(FRP.DEATHS, T.deaths)
    whole(FRP.BOOKS, T.books)
    whole(FRP.GEAR, T.gear)
    whole(FRP.FINE, T.fine)
    for kind, texts in pairs(T.frames or {}) do -- from two files
        FRP.FRAMES[lang] = FRP.FRAMES[lang] or {}
        FRP.FRAMES[lang][kind] = texts
    end
    whole(FRP.SHARED, T.shared)
    whole(FRP.SPOT_NAMES, T.spotNames)
    whole(FRP.SOLO, T.solo)
    whole(FRP.SCENES, T.scenes)
    whole(FRP.WAY_TEXTS, T.ways)
    whole(FRP.TRAIT_TEXTS, T.traits)
end

-- The facts of a later edition that the player's language does not tell yet: out, until it does. The first edition is told in
-- English at worst.
function FRP.dropUntold()
    FRP.untold = {} -- for the tests
    for i = #FRP.CATALOG, 1, -1 do
        local fact = FRP.CATALOG[i]
        if fact.edition and not fact[FRP.lang] then FRP.untold[#FRP.untold + 1] = table.remove(FRP.CATALOG, i) end
    end
end

---------------------------------------------------------------- Letters (UTF-8, no library in the game)

local function shift(lead, by) return function(c) return lead .. string.char(c:byte() + by) end end
function FRP.lower(text) -- Latin and Cyrillic
    return (text:lower():gsub("\195([\128-\150\152-\158])", shift("\195", 32)):gsub("\208([\144-\159])", shift("\208", 32))
        :gsub("\208([\160-\175])", shift("\209", -32)):gsub("\208\129", "\209\145"))
end
-- Without Latin accents: tête and tete, saúda and saudação begin alike.
function FRP.fold(text)
    return (text:gsub("\195[\160-\165]", "a"):gsub("\195\167", "c"):gsub("\195[\168-\171]", "e"):gsub("\195[\172-\175]", "i"):gsub("\195\177", "n")
        :gsub("\195[\178-\182]", "o"):gsub("\195[\185-\188]", "u"))
end
-- A line as a sentence, for the tooltips: capital first letter. What is said keeps its lower case: the game puts the
-- character's name before it.
function FRP.sentence(line)
    local first = line:match("^[%z\1-\127\194-\244][\128-\191]*") or ""
    local upper = first:upper():gsub("^\195([\160-\182\184-\190])$", shift("\195", -32)):gsub("^\208([\176-\191])$", shift("\208", -32))
        :gsub("^\209([\128-\143])$", shift("\208", 32)):gsub("^\209\145$", "\208\129")
    return upper .. line:sub(#first + 1)
end

---------------------------------------------------------------- Grammar

-- How a line is put together:
--   open, close, stop   around the speech, and what ends a line without one
--   comma, voiced       between the act and a manner, and before a manner of speaking
--   mannerFirst         the manner goes before the act (Korean, Chinese)
--   last                last(manner): can it only stand right before the act, when there are several (Chinese)?
--   echo                length of the beginning two words share when one hears a repetition; nil: not looked at
--   pairs               without spaces (Chinese): two signs in a row are looked at instead
--   common              words, or pairs of signs, that may be repeated
--   guard               what a guard without a name is called, man and woman ("the guard"); absent: the name the game gives
--   dayName(n)          "Twelfth day" in the journal; absent: L.JOURNAL_DAY
--   and                 before the last of several names, ", " when absent
--   closes              a comma before "and" when the name ahead of it holds one (German and Russian clauses)
--   longAgo(text)       a deed of the legend, told as an old story; absent: the text as it is
--   finish(line)        last touch once the names are in (elisions, particles)
--   glued               no spaces around a name (Korean, Chinese)
--   forbidden           game terms a character never says, lower case (tests)
--   date                day, month and year as the language writes them, "%d/%m/%Y" when absent
--   list                between the items of a list, ", " when absent
--   familiar            { { "polite pronoun", "familiar one" }, ... }: what the mysterious and the jovial say, in a text written once for the
--                       three polite tones; absent: the same words for the three
--   label               "faction: standing", "%s: %s" when absent
--   declines            names are declined: the client's DeclineName is asked for
--   inn                 words that name an inn in a place's name, lower case

-- "a b" -> { a = true, b = true }, for the words that may be repeated.
function FRP.wordSet(text)
    local words = {}
    for word in FRP.fold(text):gmatch("%S+") do words[word] = true end
    return words
end
