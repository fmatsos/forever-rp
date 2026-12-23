local _, FRP = ...

-- What changes with the language (docs/conception.md 3.7). A language is one table, given to FRP.addLanguage by its
-- file in Languages/ (French, the first written, is spread over Catalog, Phrases, Pieces, PiecesGestures and Voices).
-- English is the reference: what a language lacks is shown in English. dev/LANGUAGES.md tells how to write one.

FRP.PIECES, FRP.VOICES, FRP.ACCENTS, FRP.ROLES, FRP.GRAMMAR = {}, {}, {}, {}, {}

-- The text of the player's language in { fr = ..., en = ... }.
function FRP.tr(texts) return texts[FRP.lang] or texts.en end
function FRP.grammar() return FRP.GRAMMAR[FRP.lang] or FRP.GRAMMAR.en end
-- The marks around what is said, without what comes before them in a line.
function FRP.quotes()
    local grammar = FRP.grammar()
    return (grammar.open:gsub("^[ :%.]+", ""):gsub("^：", "")), grammar.close
end

function FRP.addLanguage(lang, T)
    local function each(targets, texts) for key, text in pairs(texts or {}) do targets[key][lang] = text end end
    if FRP.lang == lang then for key, text in pairs(T.ui or {}) do FRP.L[key] = text end end
    for _, fact in ipairs(FRP.CATALOG) do
        local texts = T.catalog and T.catalog[fact.id]
        if texts then
            fact[lang] = texts.text
            if fact.past then fact.past[lang] = texts.past end
            if fact.epithet then fact.epithet[lang] = texts.epithet end
        end
    end
    for good, row in pairs(T.character or {}) do each(FRP.CHARACTER[good], row) end
    FRP.CHARACTER_FRAME[lang], FRP.ENEMY[lang], FRP.UNKNOWN_FACE[lang] = T.characterFrame, T.enemy, T.unknownFace
    each(FRP.TONE_LABELS, T.tones)
    each(FRP.EMOTE_LABELS, T.emotes)
    for id, text in pairs(T.gestures or {}) do FRP.GESTURES[id].label[lang] = text end
    for kind, text in pairs(T.kinds or {}) do FRP.RESPONSE_KINDS[kind].label[lang] = text end
    FRP.SALUTATIONS[lang] = T.salutations
    FRP.GRAMMAR[lang], FRP.ROLES[lang] = T.grammar, T.roles
    FRP.PIECES[lang], FRP.VOICES[lang], FRP.ACCENTS[lang] = T.pieces, T.voices, T.accents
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
--   echo                length of the beginning two words share when one hears a repetition; nil: not looked at
--   pairs               without spaces (Chinese): two signs in a row are looked at instead
--   common              words, or pairs of signs, that may be repeated
--   guard               what a guard without a name is called, man and woman ("the guard"); absent: the name the game gives
--   dayName(n)          "Twelfth day" in the journal; absent: L.JOURNAL_DAY
--   and                 before the last of several names, ", " when absent
--   longAgo(text)       a deed of the legend, told as an old story; absent: the text as it is
--   finish(line)        last touch once the names are in (elisions, particles)
--   glued               no spaces around a name (Korean, Chinese)
--   forbidden           game terms a character never says, lower case (tests)
--   date                day, month and year as the language writes them, "%d/%m/%Y" when absent
--   list                between the items of a list, ", " when absent
--   inn                 words that name an inn in a place's name, lower case

-- "a b" -> { a = true, b = true }, for the words that may be repeated.
function FRP.wordSet(text)
    local words = {}
    for word in FRP.fold(text):gmatch("%S+") do words[word] = true end
    return words
end

local VOWEL = { "[AEIOU]", "\195[\128-\150\153-\156]" }
FRP.GRAMMAR.fr = {
    open = " : « ", close = " »", stop = ".", comma = ", ", voiced = " ", echo = 4, inn = { "auberge", "taverne" },
    common = FRP.wordSet("avec pour sans dans vous votre plus bien tout comme cible moi elle leur salutation"),
    forbidden = { "niveau", "exalté", "révéré", "quête", "donjon", "réputation :", "points", "pnj", "joueur", "victoire honorable" },
    guard = { "le garde", "la garde" }, ["and"] = " et ",
    longAgo = function(text) return (text:gsub("^On raconte ", "On raconte encore "):gsub("^On dit ", "On dit encore "):gsub("^On murmure ", "On murmure encore ")) end,
    dayName = function(n) -- Premier jour, Douzième jour, Trente-deuxième jour, 100e jour
        local UNITS = { "un", "deux", "trois", "quatr", "cinqu", "six", "sept", "huit", "neuv", "dix", "onz", "douz", "treiz", "quatorz", "quinz", "seiz", "dix-sept", "dix-huit", "dix-neuv" }
        local TENS = { nil, "vingt", "trent", "quarant", "cinquant", "soixant" }
        if n == 1 then return "Premier jour" elseif n > 69 then return n .. "e jour" end
        local tens, units = math.floor(n / 10), n % 10
        local name = UNITS[n] or units == 0 and TENS[tens] or TENS[tens] .. (tens > 2 and "e" or "") .. (units == 1 and "-et-un" or "-" .. UNITS[units])
        return FRP.sentence(name) .. "ième jour"
    end,
    finish = function(line) -- d'Aldric, qu'Élise, du garde
        for _, vowel in ipairs(VOWEL) do line = line:gsub("%f[%a]de (" .. vowel .. ")", "d'%1"):gsub("%f[%a]que (" .. vowel .. ")", "qu'%1") end
        return (line:gsub("%f[%a]de le garde", "du garde"):gsub("%f[%a\195]à le garde", "au garde"))
    end,
}
FRP.ROLES.fr = {
    { "aubergiste", "aubergiste", "tavernier", "barman", "serveuse", "serveur" }, { "banquier", "banqu" }, { "ecurie", "écurie", "étable", "griffon", "hippogriff", "chauve%-souris" },
    { "pecheur", "pêche" }, { "forgeron", "forgeron", "forge%f[%A]", "armur" }, { "maitre", "maître", "maitre", "instruct", "entraîneur" },
    { "marchand", "marchand", "vendeu", "fournitur", "négoc", "fabricant" }, { "garde", "garde", "sentinelle", "montagnard", "patrouill" },
}
