# Writing a language

A language is a **pack**: one folder, `ForeverRP/Languages/<locale>/`, gives everything the addon says in that language. No text
is written anywhere else (`node dev/check_texts.mjs`). It is **written in the language, not translated**: an accent, a joke or
an oath does not cross over. `enUS/` is the model for the layout, `frFR/` for the range of situations.

| File | Gives |
|---|---|
| `Interface.lua` | `ui`, `tones`, `gestures`, `emotes`, `kinds`, `salutations`, `grammar`, `roles`, `moves`, `readMoves` |
| `Legend.lua` | `catalog` (first edition), `character`, `characterFrame`, `enemy`, `unknownFace` |
| `Deeds.lua` | `catalog`: the deeds of the later editions, each with its `matter`, the name the character gives it |
| `Pieces.lua` | `pieces`, `voices`, `accents` (French has its gestures and its voices in files apart) |
| `PiecesSituation.lua` | pieces added to these for the weather, the gear worn, a fight just over, a return from the dead |
| `Journal.lua` | `drafts`, by event and tone, and `allusions` |
| `Places.lua` | `places`: drafts that belong to a region or a capital, by map id |
| `PiecesMore.lua` | more acts and speeches for `toast victory thanks farewell`: by tone, eight of each, four for any moment and four tied to one (weather, place, gear, who the other is) |
| `PiecesFeasts.lua`, `Feasts.lua` | pieces and drafts for the feasts of the calendar (World.lua) |
| `Moments.lua` | `moments`: the sentence of the moment added to a draft, by subject and tone: short, alone, true whenever the subject is (rain, inn, a feast...) |
| `Deaths.lua` | `deaths`: how one died, by cause, by kind of creature and by tone; `{killer}` is the killer's name |
| `Turns.lua` | `turns`: the turns of a life, by tone: a hearth, a first ride, duels, someone's death, the `summit` of a craft (300, `{craft}` alone between two marks), a high rank of war (`command`); and `last`, the last page in Hardcore, written by another hand: an opening, how the owner died, a closing |
| `Regulars.lua` | pieces added to the greetings of NPCs, for those one goes back to: `npc regular` (three different days), `npc longgone` (away for a month) |
| `Chapters.lua` | `turns`: `chapter`, a look back in parts drawn apart (`opening lands deeds death deaths people closing`), and the wishes, `dream_see dream_learn` then `dream_land dream_craft` the day they come true |
| `Threads.lua` | `turns`: `thread`, the long stories, by tone: `start` when one begins, `recall` on the page of its end (`today yesterday days long`: how long ago it began), `open` in a chapter for one left unfinished; `{start}` is "who, where", alone between two marks. `class`, by class and for every tone: a sentence that may follow `start`, without a mark |
| `Ways.lua` | `ways`: the way one follows within one's class, by way (keys in `FRP.WAYS`, `Ways.lua`): `legend` (a witness), `note` (one's journal, any tone), `say` (`{ rough, polite }`, or the four tones), `alone` (acts, `think` and `tend`), `toward` (acts with `{target}`, `greet` and `battle`); and by tone `taken` and `changed`, the page of the day one takes a way or another |
| `Traits.lua` | `traits`: the traits of character, by trait (`FRP.TRAITS`, `Traits.lua`): `label` for the options, `note`, `say` and `alone` (`think tend rest look`) as in `Ways.lua` |
| `Books.lua` | `books`: a thought after reading, by object id: `name` as the client shows it, then `{ rough, noble, mysterious, jovial }` or `{ rough, polite }`; `{title}` |
| `GearTexts.lua` | `gear` by item id and `fine` by type: `note` for the journal, `say` to who wears it; and the witness's sentence of each famous piece; `{item}` |
| `Solo.lua` | `solo`: what one does with nobody there, by tone and gesture (`weather rest look tend think`): acts, manners and speech as in `Pieces.lua`, never `{target}`. `scenes`: small scenes (`halt hearthside drink parting`), by tone: three steps, each a list of whole lines `{ text, needs, no }`, quotation marks included. A language without them offers neither |
| `Frames.lua` | `frames`: short sentences that go before (`open`) or after (`close`) a text about gear, a book or a death |
| `Shared.lua` | what makes a thousand draws unlike one another, added once the plain ones have been told: `shared`, by tone, manners that suit any gesture, any scene and anybody, alone or not (no condition, no `{target}`, one `uses`, five for each of `face hand eyes head body voice`, those of `voice` with `mute = true`, at most ten that open with the same word); `frames.page`, around any page of the journal; `frames.words`, around anything one says to anybody |
| `People.lua` | `people`: what one says to the people everyone knows, by creature id: `{ rough, noble, mysterious, jovial }` or `{ rough, polite }` |
| `Spots.lua` | `spots`: drafts for the places that have a name, by area id; `name` (and `region`) as the client shows them. `esMX/SpotNames.lua` gives the names that differ from `esES` |
| `EmoteTexts.lua` | the client's own emote texts, written by `gen_emote_texts.py`; never by hand |

`enUS/Interface.lua`, `Legend.lua` and `EmoteTexts.lua` are read in every language; each other file of `enUS` begins with
`if FRP.lang ~= "en" then return end`.

The files that add to `Pieces.lua` use `local add = FRP.addPieces("de")`, then `add(tone, "greet friend", "acts", { ... })`.

Each file ends with `FRP.addLanguage("de", { ... })` and what it gives; add the files to `ForeverRP.toc`, with
`[AllowLoadTextLocale deDE]`. Put together:

    FRP.addLanguage("de", {
        ui = { HELP = "...", ... },                     -- every key of enUS/Interface.lua, same %s and %d in the same order
        tones = { noble = , rough = , mysterious = , jovial = },             -- labels
        gestures = { present = , greet = , friend = , toast = , battle = , victory = , thanks = , farewell = , npc = },
        emotes = { WAVE = , ... },                      -- every key of enUS/Interface.lua
        kinds = { greeting = , ... },                   -- every key of FRP.RESPONSE_KINDS (Phrases.lua)
        salutations = { "good day, from 5 am to 6 pm", "good evening", afternoon = { "text", 12, 18 } },  -- afternoon: optional
        catalog = { city72_honored = { text = , epithet = , past = , matter = }, ... },  -- every fact id of Catalog.lua; those of
                                                        -- Deeds.lua too: an edition is told whole or not at all
        character = { [1] = { [1] = , [0] = , [-1] = }, [0] = { [1] = , [-1] = }, [-1] = { [1] = , [0] = , [-1] = } },
        characterFrame = { "They say {he|she} is %s.", "No one doubts that {he|she} is %s." },
        enemy = { Alliance = "the Horde", Horde = "the Alliance" }, unknownFace = "...",
        grammar = { ... },  roles = { ... },            -- see Languages.lua and frFR/Interface.lua
        moves = { { "NOD", "pattern", ... }, ... },     -- words of a line that call for a movement, first match wins: see Moves.lua
        readMoves = { { "CRY", " tear", ... }, ... },   -- words of the journal that call for a movement when it is read aloud: plain text, lower
                                                        -- case, a space for the edge of a word; same movements, same order in every language
        pieces = { noble = TONE, rough = TONE, mysterious = TONE, jovial = TONE },
        voices = { Dwarf = VOICE, Gnome = , NightElf = , Human = , Orc = , Troll = , Tauren = , Scourge = , Skyborne = },
        accents = { rules = { worn = { { "pattern", "replacement", limit }, ... } }, tones = { worn = { rough = true } } },
        drafts = { ... }, allusions = { ... }, places = { ... },    -- see enUS/Journal.lua and enUS/Places.lua
    })

The chunk is Lua 5.1 with at most 200 local variables: keep the tables literal, or fill `local P = {}` cell by cell.

## Rules of rendering

- The point of view of someone living in the world. No game terms (level, quest, dungeon, exalted, player, NPC...): list
  them in `grammar.forbidden`, lower case. **Names of places, peoples and factions are the client's**, never from memory.
- A character says `/e` lines: the game writes the character's name, then the line. So a line starts with a verb, in the
  present, third person ("Borin *raises a mug to Orik.*"), or with what the language puts first.
- Legend (`catalog`): whole sentences told by a witness about the character, `{masculine|feminine}` for agreement,
  `{enemy}` for the other faction. `past` and `epithet` only where `enUS/Legend.lua` has one.
- Nothing states what the addon cannot know: no wound, no loot, no reason for the thanks, no crowd, no weather beyond the
  flags. Natural, sober, varied. No modern words, nothing sexual, no mocking spelling.

## Respect

Real people read this, of every origin, sex, body, faith and love. **No text insults, discriminates, or calls to hatred, in any tone, in any mouth, in
any country where the language is spoken.** This comes before variety, wit and the colour of a character. A doubt about a real person is a no: write something else.

- **Never**: a word used against people for their origin, colour, faith, sex, love, body, illness, disability, age or poverty, whatever was meant by it. A word
  innocent in one country and an insult in another is an insult ("bichinha" is a small creature, and a slur in Brazil; so are "coger", "concha" coarse in America).
- **Never**: an old hatred of our world under a fantasy name, or made a joke: camps and slavery (the internment camps of the orcs are grave), well-poisoners, usurers, thieving
  fairground folk, "savages", the drunken native and his firewater (say brew), "go back where you came from", "noise and smells", what one hides under a turban, a people that should
  "know its place" or disappear, a motto or a salute of the Nazis. No word of these is an insult: **only the whole sentence shows it**.
- **Never**: what a real person would take for themselves: "sturdy, for a human", blindness, madness, a limp, a belly, a size or an age laughed at; `younger` tells of experience. A woman told to
  smile, whistled at, followed, stared up and down, offered a drink "with nothing in it this time"; a familiar touch asks for `no = "stranger"`.
- **What remains, and must: the black humour of Warcraft.** Death and its jokes, the undead who lose a bit of themselves, trophies, ears and bounties, a torturer's confessions, peons woken with a club,
  **ogres too dim to count to three or to talk so well**, goblins who would sell the shade and one's hand on one's purse, stinking gnolls, "pig-men", beer, the war and its sides, a grudge for a deed, hard words for
  a villain. It wounds nobody real. Decided by the author on 2026-12-26, when
  3,000 corrections were sorted: two of three had only bleached the game.
- **The test**: is there somebody, outside the game, who would feel it aimed at them? If yes, it goes. If the only one hurt is an ogre, it stays. A doubt on a real person is a no; a doubt on taste is a yes.
- **The game's own words** stay in names (`name`, `region`, titles of books, items and quests), and only there.

`dev/respect.json` holds, by language, words that never stand in a pack; `node dev/check_texts.mjs` fails on them. It knows words, not contempt: the reader does the rest.

## Pieces

A line is an **act**, sometimes a **manner**, sometimes a **speech**: `{ text, needs, no, uses, w = weight, ... }`.

    TONE = { acts = {...}, manners = {...}, speech = {...},          -- greet, present (introduce oneself), npc
             gestures = { friend = { acts, manners, speech }, toast = , battle = , victory = , thanks = , farewell = } }

- `needs`, `no`: flags, separated by spaces, that must all / must not be there. `FRP.SITUATION_FLAGS` in Generator.lua has
  the list: gestures and tones; the target: `npc`, `stranger` never met, `known` met before, `companion` met on several days, `guild`
  same guild, `younger` / `seasoned` much less / more seasoned than oneself, `man` `woman`, peoples `dwarf gnome elf human orc troll
  tauren undead skyborne`, `short` `tall`, `samepeople` as oneself, classes `warrior paladin hunter rogue priest shaman mage warlock
  druid`, `healer`, `armored` heavy armour; NPC: `liked` one is well liked there, `innkeeper smith merchant guard stables trainer
  fisher banker`, `counter` stands behind one, `regular` one has seen them on three days, `longgone` and not for a month; oneself: `selfdwarf selfgnome selfelf selfhuman selforc selftroll selftauren selfundead
  selfskyborne selfshort selfpaladin selfman selfwoman`, `beard`, `smithing mining fishing herbs` knows that craft, `mounted`,
  `outofreach` the target's shoulder is too high; place and hour: `inn city outdoors cold hot`, `grim` land, `woods` of the elves,
  `morning day evening night`.
- `uses`: what a piece takes up; two pieces of a line never share one. `hand head body voice face eyes`, `contact` touches, `mug` drink,
  `cold`, `hot`, `craft`, `gone` has left. A language may add its own, in English too, for what it must not say twice.
- **Acts** name the target (`{target}`), have no comma, and **make the gesture by themselves**; one that does not ("stops in
  front of {target}", a nod for a thanks) is `weak = true`: a speech always follows. `mute = true`: no speech can follow
  (murmurs a greeting; whoever has left: `gone`). `no = "mounted"` for what cannot be done on horseback, `no = "outofreach"` for
  touching a shoulder or a back.
- **Manners** follow the act and can only be about the character. `voiced = true`: a way of speaking, right before the speech ("and growls"),
  one or two per tone at least; `asks`: only before a question; `loud`: only before an exclamation; `quiet`: never before one ("and whispers"); `mute`; `after = "contact"`: only
  with an act that uses that. In `gestures`, the tone's voiced manners are added by the generator.
- **Speech** is what is between the quotes: one to three short sentences ending with a mark. In introductions
  (`needs = "present"`) and only there, it has `{me}`, one's name. `{salutation}` is good morning or good evening. Mark with `npc` what is said to an
  NPC, and exclude `npc` where it would be odd. It must suit nearly any situation its flags allow.
- `{ rough, polite }` serves three tones with one text. Where these do not address people alike, either `grammar.familiar` changes the pronoun
  for the mysterious and the jovial (Chinese), or the four texts are written (Korean, whose verbs carry it).
- Agreement: `{m|f}` with the target, `[m|f]` with oneself. The rough tone is familiar, the others polite, in whatever way
  the language does it; keep the same address within a tone.
- Tones: noble (courteous, grave), rough (warm under it), mysterious (hints, secrets, dry), jovial (cheerful, self-mocking).

**How much**: for each tone, at the top level 14 acts, 10 manners, 45 speeches (of which 5 introductions, 8 for `npc`, one for most
NPC roles, some for races and classes with `w = 2`); for each of the six gestures 6 acts, 4 manners, 14 speeches (8 or more with no
condition). Tests want at least 3 acts and 5 speeches left in the barest situation.

## Voices

`python3 -I dev/npc_voices.py <locale> <folder>` prints how the game's NPCs of each race speak in that language. Read it,
get the feel, then write: do not copy sentences. Set phrases (Ishnu-alah, Lok'tar...) in the client's spelling.

    VOICE = { accent = "worn", manners = { { "and rumbles", nil, nil, "voice", voiced = true }, ... },   -- 2 or 3
              speech = { greet = { 5 }, present = { 4, with {me} }, friend = { 4 }, toast = , battle = , victory = , thanks = , farewell = } }

Voices are shared by the four tones: avoid familiar or polite address, or use `rough` in needs / no. `greet` is also used for NPCs.
Half of the speeches come from there. `accent` (optional) names rules that wear down or straighten *any* speech of the
language: only what the game's own texts do, light enough to read at once, and only in the tones it suits. They are Lua patterns run in order on
the speech with a space put before it, markup still in place: check every speech they change.

## Checking

    cd dev && node run.mjs <locale>                                  form: nothing missing, nothing malformed
    cd dev && node sample.mjs 288 <seed> "" "" <locale>              then read what it says, all of it

Then someone else reads 288 lines: at most 6 may be wrong. The writer never judges their own.
