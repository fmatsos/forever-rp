# Forever RP

A roleplay addon for **World of Warcraft: Forever**. It gives your character a living legend, drawn from
what you really did in game, and helps you act out your encounters without typing. Its texts are generated from the data extracted
from the game itself: its quests, its people, its places, its feasts.

**See it at work:** [fmatsos.github.io/forever-rp](https://fmatsos.github.io/forever-rp/), also [in French](https://fmatsos.github.io/forever-rp/fr/).

**Languages:** English, French, German, Spanish, Portuguese, Russian, Korean, Simplified and Traditional Chinese.

**Contents:** [What it does](#what-it-does) · [Where the texts come from](#where-the-texts-come-from) ·
[How the lines are made](#how-the-lines-are-made) · [The journal](#the-journal) · [Install](#install) · [Use](#use) · [Settings](#settings) · [State](#state) ·
[Development](#development) · [Licence](#licence) · [Changelog](CHANGELOG.md)

> [!IMPORTANT]
> Nothing is ever said or played until you ask for it with a click or a key press. Only a reading of the journal, once you have
> launched it, goes on by itself, until its end or until you stop it.

## What it does

| | |
|---|---|
| **Legend** | Your reputations, crafts, deeds and honour, told the way people of the world would: "He is often heard at the anvil", never "Blacksmithing 60". Some 1,500 facts, from every land and both sides, the stories of Forever included. A newcomer has a modest legend; an epithet and a character come with time. *Why?* shows where each line comes from. |
| **Gestures** | Target a friendly player or NPC: a small bar offers what suits the moment, such as introducing yourself, greeting, raising a glass or taking leave. Hover to read the line, click to play it. |
| **Alone** | Stand still for a moment with nobody targeted: rest, look around, tend your gear, bear the rain. The bar goes away as soon as you walk. |
| **Scenes** | Three steps, one click each: a halt on the road, an evening at the inn, a drink shared, a parting. Or write your own, alone or with someone, with two steps or more. |
| **Movements** | Each gesture comes with a game emote that moves your character: a nod, a bow, a wave, a raised glass. |
| **Replies** | When someone aims an emote at you, the same bar offers fitting answers, one click each. |
| **Journal** | A book with a page for each day you play, one click away on the minimap: write in it, read it aloud, hand its pages to another player or send them by letter. The addon drafts what happens to you, for you to keep, change or discard. [More](#the-journal). |
| **Encounters** | The tooltip of a player reminds you where and when you last met. The options list the players this character has met, with their class, the first and the last time, and the last group, dungeon, raid or battleground in common: search them, rate them out of five, write a note that comes back in their tooltip, forget one or all of them. |
| **Identity** | A name, a title and a "first sight" line, and an *out of character* status that turns the suggestions off. |

The bar sits above your action bars. It can also stand against the chat, shrink to one button on the target's frame, or give
way to a wheel on a key. It is hidden in combat, and when there is nothing to do.

> [!NOTE]
> On Forever, only the game's own emotes move a character, and each one writes its own line in the chat. A gesture therefore
> gives two lines by default: the game's, then yours. You can keep only the spoken words, or the line without the movement.

## Where the texts come from

What the addon says is generated from the data extracted from the game, so that it speaks of the world as it is on Forever:

| From the game | In the addon |
|---|---|
| Quests: the 5,636 whose text or objective can be read, sorted one by one, those of Forever included | Some 1,500 facts of the legend, proven by quests, reputations, crafts and statistics |
| People: 924 looked at, those with a role or something to say | Words written for 717 of them |
| Named places: 920 looked at | A draft of the journal for about 600 of them, 44 regions and six capitals |
| Calendar | Gestures, words and a page of the journal for the feasts |
| Books, plaques, tombs: 89 | What your character thinks of them, in the journal |
| Gear: every rare and epic piece | 285 famous ones have their own words, the others those of their type |
| Names in each language | The client's own, for places, peoples, factions and characters, even those it leaves in English |

1. **Extract.** The tables of the client, and public databases for the texts of quests and people, give the facts: who, where, what.
2. **Write.** AI models write each text in the language itself, in the voice of the world, from those facts. It is
   not a translation of the English.
3. **Check.** Another model reads each text against the data, then each language as a whole. Tests refuse a missing text, a
   game term, leftover markup or a line too long for the chat.

Nothing is generated while you play: the texts come with the addon, which only draws and assembles them. The texts of the quests
themselves are not in this repository. Not everything in the game is used, and some quests of Forever are only known by their title and
objective. Scripts tell what each update of the game changes: see [dev/UPDATING.md](dev/UPDATING.md).

## How the lines are made

The addon has no list of ready-made sentences. Each time a gesture is offered, it draws a few pieces at random and puts them
together, so that greeting ten people does not mean saying the same thing ten times.

### Three pieces

| Piece | Role | Example |
|---|---|---|
| **Act** | What your character does. Always there. | *stops in front of Aldric* |
| **Manner** | How they do it, or how they speak. | *and says with a rolling burr* |
| **Speech** | What they say. | *"Ye ain't from around here."* |

> Borin stops in front of Aldric and says with a rolling burr: "Ye ain't from around here."

Restraint is part of the draw. Toward a player, with the default settings, it gives about:

| Line | Share |
|---|---|
| Act alone | 30 % |
| Act and manner | 28 % |
| Act and speech | 35 % |
| All three | 7 % |

An NPC is spoken to more often, and an introduction always gives a name.

### Chance, but not anything

```mermaid
flowchart LR
    A[All the pieces] --> B[Those of your tone and people]
    B --> C[Those true here and now]
    C --> D[Those not said lately]
    D --> E[Random draw]
    E --> F[Pieces that go together]
    F --> G[Shown on hover, played on click]
```

- **Your character.** Four tones (noble, rough, mysterious, jovial) have their own pieces, and each people has its own way of
  speaking. When your character speaks, about one time in two the words are those of their people.
- **The moment.** A piece is only drawn if it is true: the time of day, the inn, the cold, your mount, your crafts, the class
  or the people of the person in front of you, the trade of an NPC, whether you have met before. Also the rain or
  the snow, the gear you wear, a fight just over or a return from the dead.
- **What fits the moment comes up more often.** Many of the pieces tied to a situation weigh more in the draw than those that
  suit any occasion.
- **What goes together.** The pieces of a line are checked against each other: a silent act gets no speech, the same hand does
  not do two things, a word is not repeated.
- **Your legend.** About one speech in ten, in a greeting, a reunion or a toast, alludes to something you really did. Never to a
  fact you have hidden.
- **The movement** follows the words: a nod if the line speaks of the head, a bow if it bows, a raised glass for a toast.
- **The person.** Some 700 people of the world have words written for them: one does not talk to a king as one does to the
  brewer of Kharanos.
- **What they wear.** Greeting a player near you, your character may remark on a famous or an epic piece of theirs.
- **Your tongue.** If you wish, your character sometimes speaks Dwarvish, Darnassian or Troll to their own people. The others
  hear it without understanding.
- **Someone you go back to.** An innkeeper, a smith or a trainer seen on three different days is no longer greeted like a stranger.
- **The feasts.** Winter Veil, Hallow's End or the Midsummer Fire Festival bring their own acts and words while they last.

### Few repeats

- Pieces already used stay out of the draw until half of those that fit have been heard.
- The last thousand texts of each kind are remembered, from one session to the next, whoever they were for: a text found there
  is set aside and another is drawn.
- Once the plain lines have been told, more pieces are put together: up to three manners, sentences before or after a page of
  the journal or what you say.
- After each click, another line is ready.

**Out of 1,000 texts drawn in a row in the very same circumstances, at least 950 are unlike any other.** Measured outside the game in 3,321
situations (nine languages, four tones), the worst gave 963, and 3,315 of them gave 1,000. The tests check it.

The library holds 3,000 to 3,600 pieces depending on the language, besides the words for well-known people. For one character, in one
place and at one hour, the rules let them make:

| One text, in one tone | Usual number of different texts | In the poorest case |
|---|---|---|
| A gesture toward someone | 58,000 to 78,000 | 19,000 |
| A gesture alone | 27,000 to 127,000 | 2,000, in a sandstorm |
| A page of the journal, for one event | 100,000 to 190,000 | 30,000 |

That is 6 to 9 million texts in each language, for nine gestures toward someone, five alone and five kinds of pages. Another people, hour, sky, gear or legend
brings other pieces. Two texts count as different as soon as one word or the order of two pieces changes: most of these are
variations, kept for when the plain lines have been used.

> [!TIP]
> The line you read on hover is exactly the one that will be said: chance plays before the click, never after.

### What you control

| You want | Where |
|---|---|
| Another tone, or the one that suits your character | Options > Forever RP |
| Another way within your class, up to two traits of character | Options > Forever RP |
| To speak more, less, or never | Gestures |
| More or fewer allusions to your legend | Gestures |
| Your own lines: one of them is drawn each time, instead of the addon's | Lines |
| Your own gestures, with their name and their lines | Lines |
| Your own movements: with several, one is drawn each time | Movements |

## The journal

A book that belongs to your character, opened with `/frp journal`, with its button on the minimap, with the *Journal* button
of the sheet, or with a key. You
write in it, and the addon also notes what happens to you.

### Pages

- **One page per day played.** Pages are counted, not calendar days: "Day 12" is the twelfth page, whatever time has gone by. A
  day ends at 5 in the morning, so that an evening stays on its page. The real date is in the tooltip.
- **Several entries per page**, each with its moment and its place ("in the evening, Thelsamar"), and an optional title for the
  day.
- **An open book.** A day runs over two facing pages; when it is longer, turn them with the arrows in the corners or the mouse
  wheel.
- **Easy to find again.** The magnifying glass lists every page, and searches titles, texts and places.
- **Yours to change.** Click an entry to rewrite or delete it. Deleting an entry, or leaving a text you have changed without
  saving it, asks for a second click.

### Drafts

The addon writes what it saw happen, in the first person and in your character's tone, in **pale ink**:

| Draft | When |
|---|---|
| Prologue | Once, on a blank journal: who you are, your craft, what you have already done |
| Deaths | One per day, completed if you die again: a fall, drowning, fire, or the creature that did it, by its name |
| Regions and cities | The first time you set foot in a region you had not explored, or in a capital with the addon; never from the back of a gryphon |
| Named places | When you linger somewhere that has a story: about 600 villages, ruins, mines and camps; two a day at most |
| Feasts | Once per feast, when you rest |
| Books, plaques, tombs | The first time you read one of 89 of them; three a day at most |
| People met | When gestures went both ways with another player; one per day, with every name |
| Turns of a life | An inn made your home, your first ride, a duel won or lost |
| Chapters | Every ten levels, at the next rest, then every thirty pages at the highest level: a look back on the pages written since, without what you have discarded |
| Long stories | When the first step of a story turns out to lead further: with whom and where. Its end recalls how it began; one beginning a day at most |
| Your way | The day your talents settle on one way of your class, and the day another has taken its place |
| Wishes | One a week at most, a land to see or a craft to master. Keep it, and the day it comes true is told |
| Hardcore | The last page, written by another hand when you die; the news that someone you had met is dead |
| Deeds, crafts, factions, gear | When a new fact enters your legend, or the first time you wear a remarkable piece; three small ones a day at most, the great ones always |

Each language has more than 5,000 texts for them, spread over the four tones. Two times in three, the text for a region or a
capital is one written for that very place: 44 regions and six capitals, seen by a visitor, by an enemy or by one of their own.

Most drafts also get a sentence of the moment, before or after: the rain, the hour, the inn, the company, a feast. The same event
is therefore rarely told twice the same way.

Each one waits for you: **keep** it, **change** it or **discard** it. Once you have, the addon does not touch it again. A draft
only states what the addon knows, never what others said or did, and never the name of a player who killed you. Nothing is noted out of character, and each kind
can be turned off.

### Sharing it

- **Read aloud.** Tick one or several entries, or whole pages, and launch the reading; with nothing ticked, the page shown is
  read. It then goes on by itself, at a pace people can follow. By default with `/say`, after your character has opened the
  notebook; also with `/e`, or to your group or guild. *Back*, or closing the book, stops it.
  - **With gestures**, as you choose: those that suit what is read (tears, laughter, a raised glass...), only the one of
    telling a story, or none.
  - **What the game asks for**: it wants a key or a click for each line said with `/say` or `/e`, and for each gesture. When its
    time comes, the line goes with the next key you press, even to walk. The other lines, to your group or guild, need nothing.
    If you leave the group or the guild on the way, it stops until you click again.
- **Hand pages over.** Target a player who has the addon and offer the page you are on, or the latest ones. They are asked
  first; if they accept, the pages open in their own book, apart from their journal.
- **Write a letter.** With a mailbox open, the page is copied into a letter of the game: whoever gets it can read it, with or
  without the addon. A long page takes several letters. You choose who it is for, and you send it.
- **Copy it all.** The whole journal as plain text, ready for Ctrl+C.

Drafts are never read aloud, shared or copied until you keep them.

> [!WARNING]
> The game only saves addon data when the interface reloads or when you log out: after a crash, what you wrote since then is
> lost. The book tells you when some pages are not saved yet, has a button to save them (it reloads the interface), and can
> offer it each time you close it. What you are typing is kept when you log out or reload.

The journal stays on your computer, one per character. Its settings are in *Options > AddOns > Forever RP > Journal*.

## Install

1. Download the addon from the [latest release](https://github.com/fmatsos/forever-rp/releases/latest).
2. Extract it into `World of Warcraft/_forever_/Interface/AddOns/`. To update, delete the old `ForeverRP/` folder first: your
   legend and your journal are kept elsewhere by the game.
3. Restart the game: a reload of the interface is not enough when files have been added.

This page describes the `main` branch, which may be ahead of the latest release: to try it, copy the `ForeverRP/` folder of
[its archive](https://github.com/fmatsos/forever-rp/archive/refs/heads/main.zip) instead. The [changelog](CHANGELOG.md) tells
what each release brings.

## Use

| Command | |
|---|---|
| `/frp` | Character sheet: your legend, and where each fact comes from |
| `/frp journal` | Your character's journal: write pages, read them aloud, copy them |
| `/frp options` | All the settings |
| `/frp help` | All commands, including the diagnostic ones (`probe`, `rate`, `ping`, `click`, `timer`, `simulate`, `log`) |

The wheel, the first six gestures or replies, the sheet and the journal can each have a key, in the game's key bindings. None
has one at first.

## Settings

Everything is set in *Options > AddOns > Forever RP*, never in the sheet or the journal.

<details>
<summary>The pages</summary>

| Page | What it sets |
|---|---|
| Forever RP | Status, tone, your way, your traits of character, position of the journal |
| Identity | Name, title, first sight |
| Gestures | Where the gestures are shown and how they look, when (alone too), which ones, the scenes, how much you speak |
| Lines | Your own lines, your own gestures and your own scenes |
| Movements | For each gesture, its game emotes and what is written in the chat |
| Replies | The answers offered, for a whole kind of emote or for a single one |
| Legend | The facts that may be told |
| Players met | Search them by name, class, place or date, rate them, write notes, forget one or all of them, and how long they are kept |
| Tooltips | Your legend, the players you met |
| Journal | The drafts, the channel and the gestures for reading aloud, the button on the minimap, pages from other players |

</details>

## State

Played by one person so far, in French.

- [x] French read in game
- [ ] Movements tried in game
- [ ] Gestures alone, scenes, chapters, wishes, long stories, search in the journal
- [ ] The way followed in one's class, read from the talents
- [ ] Traits of character, and the ones the legacy suggests; ranks of war in the legend
- [x] Full legend, allusions and journal drafts in every language
- [x] Lines that suit the weather, the gear and the moment in every language
- [ ] The memory of what was said, from one session to the next
- [ ] The page of the players met, in the options; the dungeons, raids and battlegrounds in common
- [x] The journal as an open book
- [x] The journal read aloud with /say, with its gestures
- [ ] The journal read aloud to the group or the guild
- [ ] Pages handed over between two players, letters
- [ ] Speaking the tongue of one's people
- [ ] Hardcore: prepared from the client's own code, before the ruleset opens
- [ ] Legends shown to other players: yours stays on your side for now

No native speaker has proofread the other languages yet. Corrections are welcome: see [how a language is written](dev/LANGUAGES.md).

> [!NOTE]
> **Your data.** The addon keeps the players you met, the last emotes seen and a short log in its saved variables, on your
> computer. It only sends addon messages when you hand pages of your journal over or answer such an offer, when you run a
> diagnostic command (`probe`, `rate`, `ping`, `simulate`), or to answer another player's `ping` with its version and your
> faction. Pages go through the game's logged channel, so that they can be reported like any other text.

## Development

`ForeverRP/` is the addon, `ForeverRP/Languages/` its texts (one folder per language, nothing readable in the code itself),
`dev/` its tests, which run outside the game against a fake client (Node.js):

```sh
cd dev && npm install
npm test                                # every language
node run.mjs frFR                       # one language
python3 fast.py                         # the same on Lua 5.1, much faster; its header says how to install it
node run.mjs frFR test_gestures.lua     # one test
```

`dev/update/` follows the updates of the game: what is new, gone or renamed, and how to add texts ([guide](dev/UPDATING.md)).

The design, the rules the texts follow and what was measured on the Forever client are in
[docs/design.md](docs/design.md).

## Licence

Licensed under the [EUPL 1.2](LICENSE), the European Union Public Licence, which is
[equally valid in 23 languages](https://interoperable-europe.ec.europa.eu/collection/eupl/eupl-text-eupl-12). You may use,
change and share the addon; a changed version that you distribute stays under the EUPL, or a licence it lists as compatible.

The emote texts in `ForeverRP/Languages/*/EmoteTexts.lua` come from the game's data and belong to Blizzard Entertainment. This
project is not affiliated with Blizzard Entertainment.

The images in `ForeverRP/Media/` were made for the addon with an AI image generator; none is taken from the game.

The journal is set in TeX Gyre Pagella, by B. Jackowski and J. M. Nowacki, under the
[GUST Font License](ForeverRP/Media/Fonts/LICENSE.txt).
