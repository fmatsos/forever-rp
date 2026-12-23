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
CRY CURIOUS CURTSEY DANCE DISAGREE DOUBT DRINK EAT FLEX FLIRT FOLLOW GASP GIGGLE GLOAT GOLFCLAP GREET GROVEL GROWL
GUFFAW HAIL HELLO INSULT JOKE KISS KNEEL LAUGH LAYDOWN LOST MERCY MOURN NO NOD OBJECT OOPS PLEAD POINT PONDER PRAY PUZZLE RASP
ROAR ROFL RUDE SALUTE SHOUT SHRUG SHY SING SLEEP SURRENDER TALK TALKEX TALKQ TAUNT THANK TRAIN VICTORY VIOLIN WAIT WAVE WELCOME
WHOA YW]]):gmatch("%S+") do FRP.MOVES[#FRP.MOVES + 1] = token end

-- The usual one of each gesture. Those of the player's have none, but the words of their lines may call for one.
local USUAL = { present = "HAIL", greet = "HAIL", npc = "HAIL", friend = "HELLO", toast = "DRINK", battle = "CHEER", victory = "VICTORY",
    thanks = "THANK", farewell = "BYE" }

-- Words of a line that call for another: Lua patterns, lower case, on the line with a space before it; the first one found
-- wins. A refusal comes before the nod it looks like, the head before the bow: "bows his head" is a nod. What is done in
-- silence is a nod too: the usual emotes are loud.
local WORDS = {
    fr = { { "NO", "secoue.- tête", "non de la tête" },
        { "NOD", "hoche", "inclin.- tête", "signe de .-tête", " de tête", "menton", "se taire", "sans un bruit" },
        { "PRAY", "prière" }, { "BOW", "s'incline", "révérence", " buste" }, { "SALUTE", "garde%-à%-vous", "réglementaire" },
        { "CLAP", "applaudi", "tape dans ses mains" }, { "KISS", "envoie un baiser" },
        { "DRINK", " chope", " verre%f[%A]", " sa coupe", " une coupe", "trinqu", " gourde" } },
    en = { { "WAVE", " waves?%f[%A]" }, { "NO", "shakes .-head" },
        { "NOD", " nod", "bows .-head", "bow of the head", "inclines .-head", "chin%f[%A]", "for silence", "without a sound" },
        { "PRAY", " pray" }, { "BOW", " bows?%f[%A]", " curts" }, { "DRINK", " mug", " glass", " tankard", " flask", " cup%f[%A]" },
        { "SALUTE", " salut", "mock attention" }, { "CLAP", " applau", "claps .- hands" }, { "KISS", "blows .-kiss" } },
    de = { { "NO", "schüttel.- kopf" }, { "BOW", "verbeug", "verneigt sich", "knicks", "kratzfuß" },
        { "NOD", "nick", "neigt .-kopf", "kinn", "das haupt", "taucht lautlos", "tritt lautlos" }, { "PRAY", "gebet" }, { "SALUTE", "salutier", "haltung an" },
        { "CLAP", "klatscht beim", "applau" }, { "KISS", "kusshand" }, { "DRINK", "krug", "becher", "glas%f[%A]", "feldflasche" } },
    es = { { "NO", "niega", "sacude la cabeza", "menea la cabeza" },
        { "NOD", "gracias .-con la cabeza", " de cabeza", "inclina.- cabeza", " asiente", "asentimiento", "inclina la frente", " de barbilla" },
        { "PRAY", "plegaria", "oración" }, { "BOW", "reverencia", "se inclina" }, { "SALUTE", "se cuadra" }, { "CLAP", "aplau" },
        { "KISS", " beso" }, { "DRINK", " jarra%f[%A]", " copa%f[%A]", " vaso", "brind", "cantimplora" } },
    pt = { { "NO", "nega com", "sacode a cabeça" },
        { "NOD", "acen.- com a cabeça", " de cabeça", "inclina a cabeça", "inclinando a cabeça", "balança a cabeça ao", " queixo", "aceno solene",
            "único aceno" },
        { "PRAY", " prece", " oração" }, { "BOW", "reverência", "se curva", " mesura" }, { "SALUTE", "continência" },
        { "CLAP", "aplau", "bate palmas" }, { "KISS", " beijo" }, { "DRINK", " caneca", " copo%f[%A]", "brind", " cantil", " taça" } },
    ru = { { "NO", "мотает голов", "отрицательно" }, { "NOD", " кива", "кивк", "кивок", "склоняет голов" }, { "PRAY", "молитв" },
        { "BOW", " кланя", "раскланива", "поклон", "склоняется" }, { "SALUTE", "отдает честь", "салюту", "козыр", "по струнке" },
        { "CLAP", "аплодир", "в ладоши" }, { "KISS", "поцелу" }, { "DRINK", "кружку", "бокал", " фляг" } },
    ko = { { "NO", "고개를 젓", "고개를 저", "고개를 가로" },
        { "NOD", "고개.-끄덕", "고개.-숙", "고개.-까딱", "고개.-꾸벅", "고개.-기울", "목례", "고갯짓", "턱짓" }, { "PRAY", "기도" },
        { "BOW", " 절한다", " 절하", "허리를 숙", "허리를 굽" }, { "SALUTE", "경례" }, { "CLAP", "박수" }, { "DRINK", "술잔", "잔을", "건배" } },
    zh = { { "NO", "摇头", "摇了摇头" }, { "NOD", "点头", "点过头", "颔首", "低了低头" }, { "PRAY", "祈福", "祈祷" }, { "SALUTE", "军礼", "敬了个礼" },
        { "BOW", "鞠", "躬", "欠身", "欠了欠身", "行礼", "揖", "一礼" }, { "CLAP", "鼓掌" }, { "KISS", "飞吻" }, { "DRINK", "杯" } },
    tw = { { "NO", "搖頭", "搖了搖頭" }, { "NOD", "點頭", "頷首", "點了下頭", "點了個頭", "低頭" }, { "PRAY", "祈願", "祈福", "祈禱", "禱詞" },
        { "BOW", "鞠", "躬", "欠身", "行禮", "施禮", "彎了彎腰", "行了個大禮" }, { "CLAP", "鼓掌" }, { "KISS", "飛吻" }, { "DRINK", "杯" } },
}

-- A line parted in what is told and what is said aloud. Any pair of quotation marks will do: the player's keyboard may not
-- have those of the language.
local MARKS = { { "«", "»" }, { "“", "”" }, { "„", "“" }, { "「", "」" }, { '"', '"' } }
local function part(line)
    local told, said = {}, {}
    while true do
        local first, from, to, after -- the first mark that is closed further on
        for _, marks in ipairs(MARKS) do
            local a, b = line:find(marks[1], 1, true)
            local c, d = nil, nil
            if a then c, d = line:find(marks[2], b + 1, true) end
            if c and (not first or a < first) then first, from, to, after = a, b + 1, c - 1, d + 1 end
        end
        if not first then break end
        told[#told + 1] = line:sub(1, first - 1)
        said[#said + 1] = line:sub(from, to):gsub("\194\160", " "):match("^%s*(.-)%s*$")
        line = line:sub(after)
    end
    told[#told + 1] = line
    return table.concat(told, " "), FRP.filled(table.concat(said, " "))
end

-- What a line says aloud; nil when nothing is.
function FRP.spokenPart(line) return select(2, part(line)) end

-- raw: the player's own line, or the pieces of a generated one, whose first is the act. Neither what is said nor what stands
-- for a name counts.
local function called(raw)
    local act = " " .. FRP.lower(part(type(raw) == "table" and raw[1][1] or raw)):gsub("{[^}]*}", ""):gsub("’", "'")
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
    local own = {}
    for _, token in ipairs(FRP.ownMoves(gesture) or {}) do if FRP.canEmote(token) then own[#own + 1] = token end end
    local move = own[1] and own[math.random(#own)] or called(raw) or USUAL[gesture]
    return move and FRP.canEmote(move) and move or nil
end

function FRP.forgetMoves(gesture)
    FRP.charTable("moves")[gesture], FRP.charTable("telling")[gesture] = nil, nil
end
