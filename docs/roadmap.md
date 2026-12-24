# Forever RP: roadmap

What comes next, and what is kept for later. Why the addon is made as it is: [design.md](design.md). What each release brought:
[CHANGELOG.md](../CHANGELOG.md).

## 0.5.0: playing alone

Written on 2026-12-24; coded and written in the nine languages the same day, nothing tried in the game yet. Most players are alone in having the addon, and much of their time is spent with nobody in
front of them: this version is for them. It starts once 0.4.0 has been tried in the game and released.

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
- Scenes written by the player: not in this version.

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

## Later

### A past and traits of character

Identity holds a name, a title and a first sight. A few choices (origin, belief, flaw, fear) would weigh in the draw of the lines, the prologue
and the drafts: two dwarven paladins would no longer speak alike. It touches the generator and every kind of text, hence a version of its own.
To be decided: how many traits, and whether they add pieces or only change the weight of those that exist.

### Companions of hunters and warlocks

Nothing is said today of the hunter's beast or the warlock's demon: gestures toward it, mentions in the journal, its name. To be probed first:
its name, its kind and its death, as the client lets an addon read them, and whether an emote can be aimed at it.

### Between players

- Try what exists with a second player: pages handed over, letters.
- Legends shown to other players, then testimonies ([design.md, 3.3 and 6](design.md)).
- Replication in a guild, an MSP bridge.

### Also

- Proofreading by native speakers of the languages other than French.
- **What the review of 2026-12-24 has not read**: `People`, `Spots` and `GearTexts` in Russian; `Spots`, `GearTexts` and the end of `People` in
  German; `Spots` in Korean and most of them in Portuguese; most of `GearTexts` in Spanish and Korean; the end of `Deeds` in Portuguese.
- **A third text for the two-text entries** of `People` and `GearTexts` (`{ rough, polite }`): in Korean and Chinese, jovial and mysterious
  characters speak there with the politeness of the noble one, unlike everywhere else.
- Small scenes written by the player.

## Left aside

- **Always more facts and places**: the gain has become small for what it costs.
- **Anything that rests on health**: the client keeps it secret, even out of combat.
