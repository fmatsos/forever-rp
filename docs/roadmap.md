# Forever RP: roadmap

What comes next, and what is kept for later. Why the addon is made as it is: [design.md](design.md). What each release brought:
[CHANGELOG.md](../CHANGELOG.md).

## 0.4.0: playing alone

Written on 2026-12-24; coded and written in the nine languages the same day, nothing tried in the game yet. Most players are
alone in having the addon, and much of their time is spent with nobody in front of them: this is for them. Released with what 0.4.0 already held.

### 1. Gestures without a target

Today the bar offers nothing when nobody is targeted.

- **Five gestures**: look around, rest, tend one's gear, bear the weather (only in rain, snow, sand, cold or heat), be lost in thought. At
  most four at a time, those that suit the moment.
- **When**: out of combat, on foot, in character, after standing still for five seconds (`PLAYER_STOPPED_MOVING`,
  `PLAYER_STARTED_MOVING`). The bar goes away as soon as one walks. The wheel offers them at any time. A target, an NPC who talks or a reply
  always comes first. A setting turns them off.
- **Code**: a fourth source, `alone`, in `GestureFrames.lua`; a target without a GUID in `sendGesture`, its emote for nobody (`"none"`), as
  is already done for an NPC who is not the target.
- **Trap**: without a GUID, `FRP.situation` answers `stranger`. The flags about the other person must stay empty, and no piece with
  `{target}` or a word said to somebody may be drawn, those of the peoples' voices included.
- **Limit**: no campfire: nothing known tells that one stands near it. No line claims there is one.

### 2. NPCs one knows

The register of encounters only keeps players: the innkeeper seen twenty times is greeted like the first day.

- **Count**: `ForeverRPCharDB.regulars[creature id] = { days, lastDay, last, away }` (`away`: the days gone by before
  the latest visit, which counting it would hide), one visit a day at most, when one talks or trades with them
  (`GOSSIP_SHOW`, the quest events, `MERCHANT_SHOW`, a griffon master, a trainer, the bank...) or makes them a gesture. By character, not by account.
- **Two new flags**: `regular` (three different days) and `longgone` (a regular not seen for thirty days). Not `known` nor `companion`,
  whose pieces are written for players.
- **Only somebody in particular**: one of the known people, or an NPC whose trade can be read. Hundreds of guards or bruisers share one
  creature id, "you again" would be false.
- **Trap**: the count starts with this version. No line says that it is the first time, and only one's own side is told ("here I am again"),
  never what the NPC remembers.
- The words written for the 717 known people keep their share.

### 3. Finding one's pages

- **Contents**: a button of the book opens the list of pages: day, title, first place; the chapters (below) stand out. A click opens the page.
- **Search**: a field above that list, in titles, texts and places, without case or accents (`FRP.lower`, `FRP.fold`). Drafts are found
  too, in pale ink.
- No setting, as everywhere in the journal. Almost no text: a few words of interface.

### 4. Chapters

A look back, written by the character, as a draft one keeps, changes or discards.

- **When**: a level that is a multiple of ten makes it due; it is written at the next rest, in an inn or a city, never in the middle of a
  fight. The text never speaks of levels. At the highest level: every thirty pages.
- **What**: the lands seen, the deaths, the people met, the deeds, since the last chapter. Four to six sentences drawn one by one, and nothing
  about a subject that has nothing to tell.
- **From the journal itself**: today a draft loses what it was about when it is kept. It must keep it (`entry.about`), with the land or
  the deed. What one has discarded is then left out by itself, and there is no second count to maintain.
- **Trap**: older entries do not know what they were about. The first chapter only tells what came after this version, without claiming to
  tell a whole life.

### 5. Aspirations

The character wishes for something; the journal tells the day it comes true.

- **No new window**: the wish is a draft ("One day I will see {place}"). Keeping it adopts it, discarding it refuses it, deleting the entry
  gives it up. None is offered while one is kept, and one a week at most, while resting, after five pages.
- **Which ones**: a region never walked through and within reach, the mastery of a craft already begun. No capital: the client does not
  tell whether one had been there before the addon. No quest: it may be out of reach for this character, and would spoil the story. No dungeon in this version: some players never go.
- **Come true**: the page of arrival, or of the craft, is then the one that recalls the wish: one draft, not two.
- **Levels of the regions**: a table by hand, those of the old world (`Chapters.lua`). The regions Forever has added wait for the probe, which
  reads `C_Map.GetMapLevels`.

### 6. Small scenes

Third use of the gestures ([design.md, 3.4](design.md)), never made. A sequence of three steps, one click each.

- **Four scenes**: a halt on the road and an evening at the inn, alone; a drink shared and a parting before the road, with someone.
- **How**: a scene is a gesture like the others; once begun, the bar shows its next step ("2/3") and a cross to stop. Each step is drawn
  among several texts, hence different scenes each time. Nothing follows without a click.
- **It ends** with a fight, another target, a walk when alone, or a minute without a click.
- Scenes written by the player: not in this version (done in 0.6.0).

### Texts to write

| | By language, about |
|---|---|
| Gestures without a target | 440 pieces |
| NPCs one knows | 50 |
| Contents and search | 10 |
| Chapters | 100 |
| Aspirations | 100 |
| Scenes | 145 |
| **Total** | **845**, some 7,600 for the nine languages |

### Order

1. **What must start counting early, and the probe** (done, to be tried in the game): `entry.about`, `regulars`; records in `Probe.lua` for standing still, the levels of the
   regions, and the identity of merchants.
2. **Contents and search** (done, to be tried in the game): no text to wait for.
3. **Gestures without a target**, then **scenes**, which rest on them (done, to be tried in the game).
4. **NPCs one knows**, **chapters**, **aspirations** (done, to be tried in the game).
5. The texts, in the nine languages at once: written, proofread by someone else, then read again as assembled lines (done).
6. The trial in the game, corrections, release.

Each step has its tests outside the game: `test_gestures.lua`, `test_drafts.lua`, `test_journal.lua`, `test_saved.lua`, and the counts of
`test_language.lua`.

### Done when

- [ ] Ten minutes alone on a road offer gestures, none of which speaks to somebody or names something that is not there.
- [ ] The bar never blinks while one walks, nor hides a target's gestures.
- [ ] An innkeeper visited on three days is greeted as someone one knows; a guard never is.
- [ ] A word written weeks ago is found in two clicks, whatever its accents.
- [ ] A chapter tells nothing false, nor anything one has discarded.
- [ ] A wish kept is told when it comes true, once; a wish deleted is never spoken of again.
- [ ] A scene interrupted at any step leaves nothing on the screen.

## 0.6.0: long stories, the ways of a class, legacy

Decided on 2026-12-24. One version, three subjects, and the scenes written by the player, added the same day. The texts are written without waiting for the probe, an exception to the rule of
`AGENTS.md`: the code stays silent when the client does not answer as its source says, and **the release waits for the trial in the game**.

### 1. Long stories (done, to be tried in the game)

- **Links**: the client has nearly none (`QuestLine`: 3 lines, 22 quests). They are in `ThreadLinks.lua`, as ids only: 353 threads of
  at least three steps that end with a deed already told, 93 of them with quests of Forever.
- **Beginning**: a page when the first step is handed in: to whom and where, never what is at stake. One a day at most, the others are
  remembered in silence; none when that step is a deed with a page of its own.
- **End**: the last deed of the thread recalls whom and where it began with, and roughly how long ago. The deeds on the way keep their ordinary page.
- **Chapters**: one story left unfinished, the oldest whose page was not deleted, each named once.
- **Variety**: by tone, by age, a sentence by class, or a sentence of the moment.
- **Trap**: a story begun before the addon looked has neither beginning nor recall.

### 2. The ways of a class (done, to be tried in the game)

- **Source**: the points spent in each tree (`C_Traits.GetGroupCurrencyInfo`), by id, never by name. `GetSpecialization` knows one per class.
- **Which way**: the tree with ten points and half of all those spent; else none, as with two equal trees. A setting imposes one of the three, or silence.
- **Where**: speech and gestures, toward others (greeting, before a fight) and alone; a page when a way is first taken and when another has lasted until the next day, once for each way; tinted sentences in the drafts; a witness's
  sentence in the legend, beside the three facts, which can be hidden.
- **Trap**: a way taken before this version is no news. No text names a talent nor counts points.

### 3. Legacy and traits of character (done, to be tried in the game)

- **Challenges**: ranks of war, Darkspear Islands, a craft at 300: nineteen facts (`edition = 6`). Each is proved by the character's own data, the rank by
  `GetPVPLifetimeStats` (the highest ever held): no achievement is asked for, since another character of the account may have earned it.
  A craft at 300 and the ranks 10, 13 and 14 have pages of their own in the journal (`summit`, `command`: 44 texts in each language).
- **Traits** (`Traits.lua`): ten, two at most, chosen in the options: gourmand, diplomat, traveller, studious, cautious, hardworking, superstitious, boastful,
  melancholy, miserly. Each adds its own pieces and notes, and doubles the weight of the pieces and moments that suit it.
- **The legacy trees only suggest**: the options mark the two traits that the ranks bought speak for. Nothing is chosen for the player, since the
  trees may be the whole account's (the probe will tell).

### 4. Scenes written by the player (done, to be tried in the game)

- **How**: a gesture of the player's own (options, Lines) whose lines are played in order, one click each: `custom.scene`. As many steps as lines, at
  least two. The movement of each step comes from its words, as for any line.
- **When**: alone, if no line names or agrees with a target; with the target, if the player ticks it. Never as a reply, nor while an NPC talks.

### 5. Four gestures, richer (done, to be tried in the game)

Decided on 2026-12-25. Farewell, toast, victory and thanks have 6 to 14 acts by tone, where a reunion has 25 to 40: 8 more acts and 8 more speeches for each
gesture and tone, half of them for any moment, half tied to one (`PiecesMore.lua`, 256 texts in each language).

### Texts to write

By language, about: long stories 150, ways 400 (some 15 for each of 27 trees), traits 220, challenges 30. **800**, some 7,200 for the nine languages.

### Order

1. The probe (done, to be played on **two characters of one account**), the links and the mechanism of the long stories (done).
2. Texts of the long stories (done: 152 in each language).
3. Ways (done: some 520 texts in each language), then traits and challenges (done, some 240 texts in each language).
4. The four gestures, written while the trial goes on (done).
5. The trial in the game, corrections, release. **Enough to release**: no error in the log, the probe read on two characters, the images and the font seen, each
   novelty tried once. What takes days of play, or a second player, goes to the known limits. Nothing else is added to this version.

### Done when

- [ ] A story begun with the addon is recalled at its end, with the right person and place.
- [ ] A story begun before it never claims a beginning.
- [ ] A new set of talents changes what is said, and a mixed one says nothing.
- [ ] No deed of another character of the account is told.

## 0.7.0: where one comes from

Decided on 2026-12-25. One choice, the **origin**: two dwarven paladins no longer speak alike.

- **Four for each of the nine peoples**, in a closed list in the options; none by default. That of the undead is their life before death.
- **Only to whom it fits**: an origin may ask for a sex or some classes, and is not offered to the others. The Sisterhood of Elune: women only. The
  Frostwolf valley: shamans and hunters only, never a warlock nor a mage. The internment camps: any orc, man or woman, but a Frostwolf, whose clan was never held there. In their place: Feathermoon Stronghold, in Feralas, for the
  men of the night elves, without a word on when it was founded; the Warsong band for the orcs who are neither shamans nor hunters, but mages and warlocks, who keep three.
- **The thirty-six** were chosen on 2026-12-25 from a report with its sources, kept in the workshop.
- **Sources**: Forever first, then Classic, then Chronicle, then the novels. When they disagree or leave a doubt, nothing is written. The present is that of Classic.
- **Where it is heard**: the prologue, where it takes the place of the sentence on one's people; memories in the journal; what one does alone; now and then an
  allusion toward others, as for the traits. Never in the legend, which only tells what was done in the game.
- **Chosen after the prologue**: a memory is offered once, as a draft. Changing one's mind is free, and leaves the pages already written as they are.
- **Images**: those of the workshop that serve (the seal on pages handed over, a bookmark or a quill in the book, the icon of scenes), once the client has shown it loads ours.
- **Texts**: about 15 by origin, some 540 in each language.

## Later

### A past

A belief and a fear, chosen like the origin. The flaws are the business of the traits.

### Companions of hunters and warlocks

Nothing is said today of the hunter's beast or the warlock's demon: gestures toward it, mentions in the journal, its name. To be probed first:
its name, its kind and its death, as the client lets an addon read them, and whether an emote can be aimed at it.

### Between players

- Try what exists with a second player: pages handed over, letters.
- Legends shown to other players, then testimonies ([design.md, 3.3 and 6](design.md)).
- Replication in a guild, an MSP bridge.

### Also

- Proofreading by native speakers of the languages other than French.

## Left aside

- **Always more facts and places**: the gain has become small for what it costs.
- **Anything that rests on health**: the client keeps it secret, even out of combat.
