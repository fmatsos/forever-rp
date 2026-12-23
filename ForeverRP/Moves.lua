local _, FRP = ...

-- What the body does while a gesture is told. On Forever only the game's own emotes move the character, and each of them
-- writes its own line in the chat, which an addon can neither change nor hide from the others. So for each gesture the
-- player chooses what goes with what (options, Gestures and Movements):
--   full    the movement, then the whole line with /e
--   words   the movement, then only what is said, with /say
--   text    the whole line with /e and no movement
-- ForeverRPCharDB.telling[gesture]: one of these, nil for the general setting "telling".
-- ForeverRPCharDB.moves[gesture]: the emotes the player chose, one drawn each time; nil: the one that suits the line.

FRP.TELLINGS = { "full", "words", "text" }

-- The emotes that move the character, from the client's tables Emotes and EmotesText (wago.tools, product wowf), without
-- the calls of a fight (HEALME, CHARGE...) and the two that say nothing (SIT, STAND).
FRP.MOVES = {}
for token in ([[
ANGRY APPLAUD BASHFUL BEG BLAME BLUSH BOGGLE BOOP BOW BYE CACKLE CHEER CHICKEN CHUCKLE CLAP COMMEND CONFUSED CONGRATULATE
CRY CURIOUS CURTSEY DANCE DISAGREE DOUBT DRINK EAT FAIL FLEX FLIRT FOLLOW GASP GIGGLE GLOAT GOLFCLAP GREET GROVEL GROWL
GUFFAW HAIL HELLO INSULT JOKE KISS KNEEL LAUGH LAYDOWN LOST MERCY MOURN NO NOD OBJECT OOPS PLEAD POINT PONDER PRAY PUZZLE RASP
ROAR ROFL RUDE SALUTE SHOUT SHRUG SHY SING SLEEP SURRENDER TALK TALKEX TALKQ TAUNT THANK TRAIN VICTORY VIOLIN WAIT WAVE WELCOME
WHOA YW]]):gmatch("%S+") do FRP.MOVES[#FRP.MOVES + 1] = token end

-- The usual one of each gesture. Those of the player's have none, but the words of their lines may call for one.
local USUAL = { present = "HAIL", greet = "HAIL", npc = "HAIL", friend = "HELLO", toast = "DRINK", battle = "CHEER", victory = "VICTORY",
    thanks = "THANK", farewell = "BYE" }

-- Words of a line that call for another: Lua patterns, lower case; the first one found wins. The head comes first: "bows
-- his head" is a nod.
local WORDS = {
    fr = { { "NOD", "tête", "menton" }, { "BOW", "s'incline", "révérence", "buste" }, { "SALUTE", "garde%-à%-vous", "réglementaire" },
        { "CLAP", "applaudi", "tape dans ses mains" }, { "KISS", "baiser" }, { "DRINK", "chope", "verre%f[%A]", "coupe%f[%A]", "trinqu", "gourde" } },
    en = { { "WAVE", "%f[%a]waves?%f[%A]" }, { "NOD", "%f[%a]nod", "%] head%f[%A]", "h%a+ head%f[%A]", "bow of the head", "chin%f[%A]" }, { "BOW", "%f[%a]bows?%f[%A]", "curts" }, { "SALUTE", "salut", "mock attention" },
        { "CLAP", "applau", "claps .- hands" }, { "KISS", "%f[%a]kiss" }, { "DRINK", "%f[%a]mug", "%f[%a]glass", "tankard", "flask", "%f[%a]cup%f[%A]" } },
    de = { { "BOW", "verbeug", "verneigt sich" }, { "NOD", "nick", "kopf", "kinn" }, { "SALUTE", "salutier" }, { "CLAP", "klatscht beim", "applau" }, { "KISS", "kusshand" },
        { "DRINK", "krug", "becher", "glas%f[%A]", "stößt mit", "feldflasche" } },
    es = { { "NOD", "con la cabeza", "de cabeza", "inclina.- cabeza", "asiente", "inclina la frente" }, { "BOW", "reverencia", "se inclina" }, { "SALUTE", "se cuadra" }, { "CLAP", "aplau" },
        { "KISS", "beso" }, { "DRINK", "jarra%f[%A]", "copa%f[%A]", "vaso", "brind", "cantimplora" } },
    pt = { { "NOD", "com a cabeça", "de cabeça", "inclina a cabeça", "inclinando a cabeça", "balança a cabeça" }, { "BOW", "reverência", "se curva" },
        { "SALUTE", "continência" }, { "CLAP", "aplau", "bate palmas" }, { "KISS", "beijo" }, { "DRINK", "caneca", "copo%f[%A]", "brind", "cantil", "taça" } },
    ru = { { "NOD", "кива", "кивк", "склоняет голов" }, { "BOW", "клан", "поклон", "склоняется" }, { "SALUTE", "отдает честь" }, { "CLAP", "аплодир", "в ладоши" },
        { "KISS", "поцелу" }, { "DRINK", "кружку", "бокал", "фляг" } },
    ko = { { "NOD", "고개" }, { "BOW", "절한다", "절하고", "절하며", "허리를 숙", "허리를 굽" }, { "SALUTE", "경례" }, { "CLAP", "박수" }, { "DRINK", "술잔", "잔을", "건배" } },
    zh = { { "NOD", "点头", "点过头", "颔首", "低了低头" }, { "BOW", "鞠", "躬", "欠身", "欠了欠身", "行礼" }, { "CLAP", "鼓掌" }, { "KISS", "飞吻" }, { "DRINK", "杯" } },
    tw = { { "NOD", "點頭", "頷首", "點了下頭", "點了個頭" }, { "BOW", "鞠", "躬", "欠身", "行禮" }, { "CLAP", "鼓掌" }, { "KISS", "飛吻" }, { "DRINK", "杯" } },
}

-- What a line says aloud, between the marks of the language; nil when nothing is.
function FRP.spokenPart(line)
    local open, close = FRP.quotes()
    local _, from = line:find(open, 1, true)
    local to = from and line:find(close, from + 1, true)
    return to and FRP.filled(line:sub(from + 1, to - 1)) or nil
end

-- raw: the player's own line, or the pieces of a generated one, whose first is the act. What is said does not count.
local function called(raw)
    local act = type(raw) == "table" and raw[1][1] or raw
    act = FRP.lower(act)
    local quote = act:find((FRP.quotes()), 1, true)
    if quote then act = act:sub(1, quote - 1) end
    for _, row in ipairs(WORDS[FRP.lang] or {}) do
        for i = 2, #row do if act:find(row[i]) then return row[1] end end
    end
end

function FRP.ownMoves(gesture) return ForeverRPCharDB.moves and ForeverRPCharDB.moves[gesture] end
function FRP.usualMove(gesture) return USUAL[gesture] end

-- Ticks or unticks an emote; none left: the addon chooses again.
function FRP.setMove(gesture, token, on)
    local list = {}
    for _, other in ipairs(FRP.ownMoves(gesture) or {}) do if other ~= token then list[#list + 1] = other end end
    if on then list[#list + 1] = token end
    FRP.charTable("moves")[gesture] = #list > 0 and list or nil
end

function FRP.telling(gesture) return ForeverRPCharDB.telling and ForeverRPCharDB.telling[gesture] or FRP.setting("telling") end

function FRP.moveFor(gesture, raw)
    local own = FRP.ownMoves(gesture)
    local move = own and own[math.random(#own)] or called(raw) or USUAL[gesture]
    return move and FRP.canEmote(move) and move or nil
end

function FRP.forgetMoves(gesture)
    FRP.charTable("moves")[gesture], FRP.charTable("telling")[gesture] = nil, nil
end
