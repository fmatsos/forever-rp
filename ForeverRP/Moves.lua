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
-- the calls of a fight (HEALME, CHARGE...) and the two that say nothing (SIT, STAND): the first goes with a rest, which writes no line of its own.
FRP.MOVES = {}
for token in ([[
ANGRY APPLAUD BASHFUL BEG BLAME BLUSH BOGGLE BOOP BOW BYE CACKLE CHEER CHICKEN CHUCKLE CLAP COMMEND CONFUSED CONGRATULATE
CRY CURIOUS CURTSEY DANCE DISAGREE DOUBT DRINK EAT FLEX FLIRT FOLLOW GASP GIGGLE GLOAT GOLFCLAP GREET GROVEL GROWL
GUFFAW HAIL HELLO INSULT JOKE KISS KNEEL LAUGH LAYDOWN LOST MERCY MOURN NO NOD OBJECT OOPS PLEAD POINT PONDER PRAY PUZZLE RASP
ROAR ROFL RUDE SALUTE SHOUT SHRUG SHY SING SLEEP SURRENDER TALK TALKEX TALKQ TAUNT THANK TRAIN VICTORY VIOLIN WAIT WAVE WELCOME
WHOA YW]]):gmatch("%S+") do FRP.MOVES[#FRP.MOVES + 1] = token end

-- The usual one of each gesture. Those of the player's have none, but the words of their lines may call for one.
local USUAL = { present = "HAIL", greet = "HAIL", npc = "HAIL", friend = "HELLO", toast = "DRINK", battle = "CHEER", victory = "VICTORY",
    thanks = "THANK", farewell = "BYE", rest = "SIT", think = "PONDER" }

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

-- The movement the words of a line call for (FRP.MOVE_WORDS, from the language packs), if any.
-- FRP.MOVE_WORDS[lang]: { { "EMOTE", "pattern", ... }, ... }, Lua patterns in lower case on the line with a space before it; the
-- first one found wins. A refusal comes before the nod it looks like, the head before the bow: "bows his head" is a nod. What
-- is done in silence is a nod too: the usual emotes are loud.
-- raw: the player's own line, or the pieces of a generated one, whose first is the act. Neither what is said nor what stands
-- for a name counts.
local function called(raw)
    local act = " " .. FRP.lower(part(type(raw) == "table" and raw[1][1] or raw)):gsub("{[^}]*}", ""):gsub("’", "'")
    for _, row in ipairs(FRP.MOVE_WORDS[FRP.lang] or {}) do
        for i = 2, #row do if act:find(row[i]) then return row[1] end end
    end
end

-- The movement that suits a line of the journal read aloud, by its words, if any. FRP.READ_WORDS[lang]: { { "EMOTE", "word", ... },
-- ... }, plain texts in lower case, looked for in the line without its punctuation and with a space at both ends; the first one found
-- wins. Else a question is pondered.
-- The others read what the client writes of an emote for nobody ("cries.", "ponders the situation."): it must suit someone who reads.
FRP.TELLING_MOVE = "TALKEX" -- "talks excitedly with everyone"; TALK would "talk to himself since no one else seems interested"
function FRP.readingMove(line)
    local tail = "[%s%p\194\160\187\226\128\153\156\157\171\227\141\143]*$" -- spaces and closing marks: » « ” “ ’ 」 』
    local asks = line:find("%?" .. tail) or line:find("\239\188\159" .. tail) -- ？
    line = " " .. FRP.lower(line):gsub("\226\128[\128-\191]", " "):gsub("\194[\128-\191]", " "):gsub("[%p%s]+", " ") .. " "
    for _, row in ipairs(FRP.READ_WORDS[FRP.lang] or {}) do
        for i = 2, #row do if line:find(row[i], 1, true) then return FRP.canEmote(row[1]) and row[1] or nil end end
    end
    return asks and FRP.canEmote("PONDER") and "PONDER" or nil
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

-- usual: that of the step, in a scene.
function FRP.moveFor(gesture, raw, usual)
    local own = {}
    for _, token in ipairs(FRP.ownMoves(gesture) or {}) do if FRP.canEmote(token) then own[#own + 1] = token end end
    local move = own[1] and own[math.random(#own)] or called(raw) or usual or USUAL[gesture]
    return move and FRP.canEmote(move) and move or nil
end

function FRP.forgetMoves(gesture)
    FRP.charTable("moves")[gesture], FRP.charTable("telling")[gesture] = nil, nil
end
