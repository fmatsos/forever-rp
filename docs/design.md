# Forever RP: design notes

RP addon for WoW Forever (`## Interface: 16001, 16002`), named "Forever RP". The "legend" is the layer of automatic stories (section 3.2).

Written on 2026-12-21 from a first list of ideas and a feasibility study. MSP, TRP3 and MyRolePlay are left aside on purpose: the addon has its own identity and its own protocol. An MSP bridge may come later.

Where the technical facts come from: the API dumps of the `forever` branch (Gethe/wow-ui-source, Ketho/BlizzardInterfaceResources), the knowledge base `ericosg/wow-forever-addons`, and the code of TRP3 and Chomp. A first probe in the game (2026-12-21, Ironforge, Normal realm) confirmed or corrected some of them, and the design takes it into account. Section 11 gives the results and what remains to be checked.

---

## 1. Intent

Give every character a **legend**: what they say of themselves, what their deeds tell, what others say of them. And help them **play their interactions** naturally.

The addon must:
- serve RP without replacing it: it suggests, the player decides;
- work with nothing to set up: a character who has typed nothing already has a legend and gestures;
- stay simple: a tooltip, a sheet, a panel of gestures;
- speak to everyone, from the seasoned roleplayer to the player who just wants "a bit of RP";
- give a **result one can believe in the world**: no figure, no game term in what is read in character (section 4);
- **be worth something even alone**: on a Normal realm, like that of the probe, few players around will have the addon. The legend of one's own character, the gestures and the register of encounters must be enough to make it interesting; the community layer is a bonus that grows with the number of users.

Out of scope: rankings, displayed scores, free text written about others, broadcasting to the whole realm.

## 2. Constraints of Forever that shape the design

| Constraint | Consequence |
|---|---|
| `SendChatMessage` in SAY, YELL, EMOTE and the emotes need a hardware event outside instances | The addon never speaks by itself but to the group or the guild, in a reading of the journal the player has launched: every gesture starts from a click or a key. **Measured**: a click on a plain button is enough for an emote followed by an `/e` line, without a secure macro (out of combat, outside instances). A longer scene moves on by one step per click. The reading of the journal is launched by a click, then each line that needs a key waits for the next one pressed (section 14). |
| No global broadcast: named channels are split into internal realms, and TRP3 gave up that way on Forever. **Measured**: YELL is refused to addon messages (`InvalidChatType`) | No broadcast, not even nearby. Transports: WHISPER, PARTY/RAID, GUILD. One discovers others by targeting them or hovering over them, and in a group or a guild. |
| A whisper addressed to the first name alone is accepted but does not arrive (measured) | Always address a whisper to "Name Surname", as given by `UnitNameUnmodified` or by the sender of a received message. Never to the first name alone: it might reach a namesake. |
| Addon messages: 255 bytes, prefix of 16 bytes at most, forbidden to trial accounts, blocked while the chat is locked (`AddOnMessageLockdown`, measured in simulation, with a message under way visibly lost). Rate: a burst of 30 small messages goes through without a refusal | Short, encoded payloads. A queue during lockdowns. Always read the return code of `C_ChatInfo.SendAddonMessage`. Every request waits for an answer with a time limit, and is sent again once. |
| Combat log closed | No fine tracking of fights. The legend feeds on reputations, quests, encounters and PvP. |
| Secret values (health, auras in combat, chat text during lockdowns). **Measured in simulation**: under the map restriction (dungeons, raids), the name and GUID of other players become secret, and `C_Secrets.ShouldUnitIdentityBeSecret(unit)` predicts it | Nothing is decided on a secret value. The gesture panel hides in combat. `ShouldUnitIdentityBeSecret` is asked before an identity is read. Group members are recorded when their identity can be read (when the group forms in town), and what happens in a dungeon is dealt with on the way out. |
| No realm suffix (`GetRealmName()` is empty), names unique by region with a surname separated by a space. Players of different internal realms (another realm number in their GUIDs) meet in the same city | Key of a character = **GUID**. The name only serves for display and as the address of whispers. Whispers between internal realms remain to be checked (section 11). |
| The probe's realm has the Normal ruleset | Few peers with the addon: it must be worth having alone (section 1). |
| SavedVariables written at `/reload` or logout, lost if the game crashes | Keep little data, nothing irreplaceable. Whatever can be computed again is computed again. |

Native tools used: `C_EncodingUtil` (CBOR, compression, Base64) for payloads. For sending: **Chomp** (ISC license, declares 16001), which cuts messages over 255 bytes and embeds ChatThrottleLib. The measured rate leaves some margin; Chomp is mostly useful for the cutting. No need for LibSerialize or LibDeflate.

## 3. The four layers

### 3.1 Identity (what the player says of their character)

Three fields, all optional:
- **Name in use**: by default, the character's first name and surname;
- **Title**: "Sergeant of the Guard", "Travelling herbalist";
- **At first glance**: one sentence on what one notices when meeting them ("A massive dwarf, beard braided with copper wire"). 120 characters at most.

And a **status**: in character, out of character, or "open to conversation".

Identity is the only free text of the addon. It commits nobody but its author.

### 3.2 Legend (what their deeds tell)

The game observes facts and writes them as **rumours and memories**, never as a report.

**The facts**

A fact is an entry of a catalogue written by hand (section 5.2). It holds a condition that can be observed, wordings in the masculine and the feminine, a **notoriety** and a contribution to the moral axes. Examples:

| Observed condition | What is read |
|---|---|
| Exalted with the Argent Dawn | "He is counted among the champions of the Argent Dawn." |
| Hated by Booty Bay, friendly with the Bloodsail | "The people of Booty Bay do not say his name without spitting." |
| Defias chain finished | "They say he was there when VanCleef fell." |
| Revered with the Timbermaw | "The Timbermaw let him cross their lands." |
| At declared war with a faction (`atWarWith`) | "He chose to make an enemy of the Timbermaw." |
| Dishonorable kills (civilian NPCs killed) | "Some accuse him of having raised his hand against innocents." |
| High PvP rank | "A veteran of the skirmishes against the Horde." |
| Grand master of a craft | "His blades are recognized at first glance." |

**The legend shown** is made of two things:
- at most **three facts**, chosen among the most striking: highest notoriety, and the rarest first (rule replaced in the next version, section 13);
- an **epithet** drawn from the dominant fact ("the Defender of Westfall", "the Friend of the Furbolgs").

Ordinary facts that everybody shares (having killed Hogger) are never shown.

**Character** (sections 5.3 and 5.4) is never shown as a position on a grid. It colours the tone of the sentences: "A man of duty", "An unpredictable soul", "They say he has no scruples".

**The player stays in control**: they may hide any fact or epithet. They cannot write one: the legend remains what the world tells.

### 3.3 Testimonies (what others say)

A testimony is **one trait** chosen from a closed list, given after a real encounter.

**The traits**: about 30, in the masculine and the feminine, all of them traits of an RP character and never judgements on the player.
- Bright: reliable, generous, honourable, brave, loyal, kind, funny, wise, discreet, charismatic.
- Dark: unsettling, unpredictable, cold, resentful, arrogant, sly, impulsive, greedy.
- Neutral: taciturn, curious, superstitious, talkative, solitary, proud.

No "toxic", no "useless", no score.

**When to offer a testimony**, discreetly, and one may always ignore it:
- a group that parts after at least 10 minutes together (for a dungeon group, the offer waits for the way out of the instance, where identities can be read again);
- a finished trade (`TRADE_CLOSED` with a real exchange);
- gestures exchanged both ways (section 3.4).

The offer is worded in character: "You have travelled with Aldric. What memory do you keep of him?"

**Rules:**
- one active testimony per author and target, which can be changed and withdrawn;
- at most 10 testimonies given a day;
- only testimonies **received directly from their author** count (the sender, set by the server, must be the declared author);
- a trait is only shown beyond a threshold: Wilson lower bound on the share of witnesses who name it, at least 3 witnesses.

**Display**: "Those who have travelled with him call him reliable and generous." The number of witnesses becomes a word ("a few", "many"); the figure only appears in the out-of-character view.

### 3.4 Gestures (help with interactions)

A panel that offers gestures suited to the present moment. It is not a fixed palette of emotes.

**The context**, read out of combat:

| Element | Source |
|---|---|
| Bond with the target: stranger, met before, travelling companion | Local register of encounters |
| The target's name in use | Their identity, if they have the addon |
| The target's gender, for agreement | `UnitSex` |
| Place: inn, city, wilds | `IsResting()`, `GetSubZoneText()` |
| Hour | `GetGameTime()`, corrected by `C_DateAndTime.IsDayTime()`: the sky of Forever decides on day and night, and its cycle may change |
| In a group together | `UnitInParty`, `UnitInRaid` |
| Faction, race | `UnitFactionGroup`, `UnitRace` |
| Character of one's own character | Legend (section 3.2) |

**Four uses:**

1. **Approach.** When a player is targeted, the panel offers 4 to 6 gestures: introduce oneself to a stranger, warmly greet a travelling companion, raise a glass at the inn, be wary of the other side.
2. **Reply.** When someone makes an emote at you (`CHAT_MSG_TEXT_EMOTE`) or writes your name in an `/e` (`CHAT_MSG_EMOTE`), a suggestion appears: "Aldric greets you — greet back · bow · ignore". This is the most important use. It goes away by itself after 20 seconds. These events give the sender as "Name Surname" and their GUID, readable in the open world (measured on one's own emotes).
3. **Play a small scene.** A sequence of gestures and sentences (emote, then `/e`, then `/say`): each click plays the next step.
4. **Greet NPCs.** At `GOSSIP_SHOW` or `QUEST_DETAIL`, a gesture toward the one spoken to ("bows to the captain"), to play alone too.

**The library of sentences:**
- sorted by **situation**: meeting, tavern, trade, before the fight, after the fight, farewell, handing in a quest, NPC;
- four **starting tones**: noble, rough, mysterious, jovial. The player chooses a tone, then changes or adds sentences;
- variables: `{target}` (the target's first name), `{salutation}` (good morning or good evening, by the hour of the game), `{place}`; agreement is written `{masculine|feminine}` for the target and `[masculine|feminine]` for one's own character;
- several sentences per situation, drawn without repetition: a sentence of the player's own is not offered again to the same person within 30 minutes, as long as another is left; those of the addon: section 14, "Never twice alike".

**Link with the other layers**: an interaction played both ways records an encounter, may open a testimony and, in time, the bond of "travelling companion". Gestures **do not change** the character: they are declared, hence no proof.

**Sending**: plain buttons. A gesture is **either** an emote of the game (`C_ChatInfo.PerformEmote(token, "Name Surname")`, whose own text is enough) **or** a sentence of the addon, with or without a movement (section 8, "Movements"). Replies offer emotes of the game and one line in the player's tone.

**Recognizing received emotes**: the client's exact texts ("%s waves at you."), taken from the tables `EmotesText` and `EmotesTextData` of WoW Forever (product `wowf`, wago.tools export), only the versions aimed at "you". `dev/gen_emote_texts.py` writes them as Lua patterns (`Languages/<locale>/EmoteTexts.lua`).

**Which replies to offer** (`Phrases.lua`): the 238 emotes the client can aim at you are sorted into 22 kinds (greetings, respect, farewells, smiles, jokes, mockery, praise, thanks, affection, distress, comfort, dance, hostility, rudeness, fear, looks, talk, disagreement, requests, silliness, drinks, others). Each kind offers two emotes of the game and, sometimes, a gesture of the library. In the options (Gestures), players create their own gestures and tick, for any gesture, the kinds it is also offered in reply to. In the options (Replies), they choose the emotes of the game offered (6 at most, among all those of the client) and the sentences, for a whole kind or for one received emote; the finer level wins, "Reset" goes back to the level above. Tokens the client does not have (`TOAST` on Forever) are removed at loading. The register of encounters only keeps players (GUID `Player-`).

### 3.5 Generator of lines

Gestures no longer draw on whole sentences but put them together (`Generator.lua`), in every language of the game (section 3.7). The player's own sentences keep priority. The greetings (greet, introduce oneself, approach an NPC) share the lists of `Pieces.lua`; the six other gestures each have their own (in `PiecesGestures.lua` in French), so that no hello slips into a farewell.

- A line = **an act**, sometimes **a manner**, sometimes **a speech**, seldom all three.
- Every piece tells which situation it suits, which it does not, and what it takes up (hand, voice, look...): two pieces of a line never take up the same thing nor repeat a similar word.
- A manner always has the character as its subject ("yawning", "without letting go of [his|her] pick"), never an ambiguous noun phrase.
- A piece already said gives way to the others; a same line does not come back among the last thousand as long as another is found, whoever it was for (section 14, "Never twice alike").
- An act that does not say everything by itself ("stops in front of..." for a greeting, "bows [his|her] head" for a thanks) is always followed by a speech; an act of leaving ("turns on [his|her] heel") never is.
- Nothing states what the addon cannot know: no loot, no wound, no reason for the thanks.

**Proofreading.** Tests only see the form; the meaning has to be read. `node dev/sample.mjs 288 <seed> [gestures] [race]` draws lines in various situations, each tone, each gesture and each people in turn. Threshold before a new series of pieces is published: at most 3 wrong lines out of 200 (or 6 out of 288), judged by someone other than their author (Wilson lower bound at 95%).

The situation takes into account:
- **oneself**: race, sex, class, crafts learned, mount, name in use;
- **the targeted player**: race, sex, class, level gap, same guild, past encounters;
- **the targeted NPC**: what they do (the line under their name: innkeeper, smith, merchant, guard, stables, trainer, fisher, banker) and how they receive the character (reputation);
- **the place and the hour**: inn, city, wilds, cold, heat, cursed lands, morning, day, evening, night.

The crafts and reputations of **another player** cannot be read by an addon: they will only be of use with the exchange of legends between players who have it (section 6).

### 3.6 The voice of the peoples

The character speaks like their own people (voices of the language packs), with nothing to set. The voice only touches what is between quotes, never the act, the names or the player's own sentences.

- **Speeches of the people**, for each gesture: oaths, greetings and images ("Ishnu-alah", "Throm-Ka", "May the Earth Mother watch over you", "Khaz Modan"). They are one speech out of two (three out of ten at first, and the peoples could not be heard), some ten choices per gesture so as not to become a tic.
- **A way of speaking one can hear**: "and says, rolling the r's", "and growls", "and says in a hollow voice".
- **An accent**, light, which must stay readable. In French, for instance:

| People | Accent |
|---|---|
| Trolls | in the rough and jovial tones: "Z'avez", "j'", the "ne" dropped |
| Dwarves | in the rough tone: the "ne" dropped, "j'", "v'là", "p'tit"; in the jovial tone, only a "j'" |
| Night elves, skyborne | nothing elided, even in the rough tone: "Tu n'es pas du coin, toi." |
| Tauren, undead | never an exclamation, even in the jovial tone |
| Humans, gnomes, orcs | vocabulary and images only |

**Where these voices come from.** From reading about 9,700 French texts of NPCs, sorted by race (`dev/npc_voices.py`). Only dwarves and trolls swallow their words there (3 and 6% of the "je", against less than 1% elsewhere); gnomes exclaim the most (27% of the sentences), elves and tauren the least (10%); the undead are curt ("Disappointing."). The ritual phrases are the game's. The skyborne, found only in Forever, are not among them: their sentences follow the few known in English. Nothing is copied: one takes in the feel, then writes.

### 3.7 Languages

The client of Forever exists in English, French, German, Spanish (Spain and Latin America), Brazilian Portuguese, Russian, Korean, simplified and traditional Chinese; Italian stays in English there. **The addon is multilingual, its code is in English**: names, flags, marks and comments. **No text is written in the code**: each language has its pack, a folder of `ForeverRP/Languages/`, loaded only by the client concerned (English, the fallback, always). The code keeps the conditions, the identifiers and the rules; `dev/check_texts.mjs`, run with the tests, refuses any text elsewhere. French, which is longer, is spread over more files; Spanish serves both clients, only the emote texts and some place names of Mexico are apart.

- **Written, not translated.** An accent, a joke or an oath does not translate (the English dwarf says "ye" and "lass"). One first reads the NPCs of the language (`python3 -I dev/npc_voices.py <locale> <folder>`), except in Portuguese, absent from that database. The names of places, peoples and factions are the client's.
- **The grammar can be set** (`Languages.lua`): quotation marks, order of the act and the manner (Korean, Chinese), Korean particles, Russian cases, contractions, dates, repetitions without spaces between words.
- **Threshold.** A language is accepted when a reader who did not write it finds at most 6 wrong lines out of 288. When the author no longer sees their own mistakes, a fresh editor goes over the whole file, not a draw.
- How to proceed: [`dev/LANGUAGES.md`](../dev/LANGUAGES.md).

## 4. Rules of RP rendering

This is what decides the quality one feels. Every text the addon produces must follow them, and the tests check it (section 10).

1. **The point of view of someone living in the world.** Only write what a witness in the world could know or have heard. Never a game term: no level, no exalted, no quest, no dungeon, no points, no XP, no "honorable kill". Reputations are told as human relations ("let him cross their lands", "receive him as one of their own").
2. **Certainty follows confidence.** Few clues: careful wording ("They whisper that...", "Some say..."). Many clues: a statement ("Everybody knows that..."). Not enough: "Little is known of him around here."
3. **Proportion.** A beginner has no epic legend. Facts need a minimal notoriety to be shown, and the epithet only appears from a sufficient notoriety on. Else: "A face still unknown."
4. **Right agreement and pronouns.** Masculine and feminine for every sentence and every trait, by `UnitSex` or the gender given in the identity. Pronouns rather than the name repeated.
5. **Stability.** For a same fact and a same person, the wording stays the same from one hover to the next (drawn by GUID and fact). The legend must not "flicker".
6. **Time passes.** Only **events** (quests, deeds) have a past form (field `past` of the catalogue), told when the fact is more than two months old ("They say that once, he..."). **States** (reputations, crafts) stay in the present. A fact without a date (known before the addon) is told without a mark of time.
7. **Restraint.** Three facts at most, one epithet, two traits. Short sentences. No strings of superlatives.
8. **Gestures start with a verb.** `/e` puts the character's name first: one writes "touches two fingers to his brow, looking weary", not "Borin touches...". Present tense, third person.
9. **A tone in keeping with the character.** A character of dark nature is not offered silly gestures by default. The tone the player chose always wins.
10. **Two separate views.** The RP view (tooltip, sheet) has text only. The out-of-character view (the "Why?" button of the sheet) gives sources, dates and figures, to explain.

Example of a tooltip:

```
Aldric Ventegris, the Defender of Westfall
"A man with tired eyes, always armed."
He is counted among the champions of the Argent Dawn.
Those who have travelled with him call him reliable and taciturn.
```

## 5. The engine of the legend

### 5.1 Sources

| Source | API | When |
|---|---|---|
| Reputations: standing, `atWarWith` | `C_Reputation.GetFactionDataByIndex` / `GetFactionDataByID` | Snapshot at each login |
| Reputation lost and gained | `FACTION_STANDING_CHANGED`, `CHAT_MSG_COMBAT_FACTION_CHANGE` (not secret) | Live |
| Quests handed in | `C_QuestLog.GetAllCompletedQuestIDs` (whole history, without dates), `QUEST_TURNED_IN` | Snapshot and live |
| PvP | `GetPVPLifetimeStats` (honorable kills, highest rank ever held, counted from `Enum.PvPRanks.Rank_1`; read in the source, not yet seen in play), `GetPVPSessionStats` (with `dishonorableKills`) | Difference over the session at each logout |
| Boss encounters | `ENCOUNTER_END` | Live |
| Crafts | `C_SkillInfo` | Snapshot |

Left out: the combat log, `PARTY_KILL` on NPCs (creature GUIDs scrambled, perhaps secret in combat), emotes as moral proof.

### 5.2 Catalogue of facts

A Lua data file, written by hand, versioned with the addon. For each fact:

```lua
{ id = 12, cond = { faction = 529, minReaction = 8 },           -- Argent Dawn, exalted
  notoriety = 4, axes = { good = 3, law = 2 },
  m = { "He is counted among the champions of the Argent Dawn." },
  f = { "She is counted among the champions of the Argent Dawn." },
  epithet = { m = "the Champion of the Dawn", f = "the Champion of the Dawn" } }
```

Order of magnitude for the first version: 30 lines of factions, 30 to 50 striking quest chains, some ten facts of PvP, crafts and bosses. Faction and quest identifiers are to be checked on Forever.

### 5.3 Character (two inner axes)

- **Good ↔ Evil** and **Lawful ↔ Chaotic**, each in [−1, 1]: `tanh(Σ contributions / k)`.
- Reputations count by **standing reached**, not by raw points, so that a long grind does not dominate.
- Quests weigh mostly on the Lawful axis (serving an authority), little on the moral one: in Vanilla, nearly all of them are heroic from their own side's point of view.
- Strong signs of Evil: reputation lost on purpose, `atWarWith`, dishonorable kills.
- **Confidence** = sum of the absolute weights observed. Under a threshold, the character is not shown.

Starting marks for the factions, to be set against real data:

| Faction | Good ↔ Evil | Lawful ↔ Chaotic |
|---|---|---|
| Argent Dawn | + good | + lawful |
| Capitals of one's side | neutral | + lawful |
| Cenarion Circle, Timbermaw | + good (slight) | neutral |
| Steamwheedle Cartel | neutral | chaotic (slight) |
| Ravenholdt | evil (slight) | + chaotic |
| Bloodsail Buccaneers | + evil | + chaotic |

### 5.4 Computation

- Character and legend are **not stored**: they are computed again at each login from the snapshot and the catalogue. A corrected weight or sentence applies at once.
- The saved history is limited to the **differences between two snapshots** and to live events (date, fact, contribution). That is what dates the facts and feeds the "Why?" view.

## 6. Communication

### 6.1 Transport

- A single addon prefix, `FOREVERRP1`. The figure is the major version of the protocol.
- **WHISPER** on demand, when a player is targeted or hovered over, addressed to "Name Surname". **PARTY**/**RAID** and **GUILD** for a light announcement of presence. No named channel, no YELL (refused).
- Chomp for the cutting and the rate. Payloads in CBOR, compressed, in Base64 (`C_EncodingUtil`).
- Before each sending: `C_ChatInfo.InChatMessagingLockdown()`. If locked, queued for later.
- A `Q` request without an answer after 5 seconds is sent again once, then dropped: a message under way when a lockdown begins may be lost.

### 6.2 Messages

| Code | Meaning | Content |
|---|---|---|
| `Q` | Request for a legend | version of the protocol, known revision of the target |
| `L` | Legend | revision, identity (name in use, title, at first glance, status, gender), identifiers of the facts shown, epithet, character rounded to tones |
| `N` | Nothing new | unchanged revision |
| `T` | Testimony | author (= sender), target (GUID), trait, context (group, trade, gestures), date, or withdrawal |
| `H` | Presence | version, revision (in a group or a guild) |

**Identifiers of facts** are sent, not sentences: the reader's client writes them, in its language, with its agreement. So the catalogue is the same everywhere, and a legend takes a few dozen bytes.

Limits: at most one `Q` request per character every 5 minutes. Local cache of the legends received, with their revision.

### 6.3 Testimonies: how they spread

- **First version**: the author sends their testimony directly to the target (WHISPER). The target keeps it and joins it to their legend (`L`), with its author.
- For the reader, a testimony passed on by the target has no guarantee of origin: the target might invent flattering witnesses. So it is shown as "they say...", with less confidence, and only counts in the Wilson threshold if the reader received it directly from its author, or if it comes from members of their guild.
- **Later**, perhaps: replication between members of a same guild (`GUILD`), with an inventory of identifiers and requests for the missing ones.

This is a known and accepted limit: without a central authority, the system reduces abuse, it does not prevent it.

## 7. Persistence

- `ForeverRPCharDB` (character): register of encounters (`Encounters.lua`: GUID, class, first and latest time and place, days met, latest group, dungeon, raid and battleground in common, the player's own rating, 0.5 to 5, and note, never sent, which keep one in the list for good), 500 at most, kept after the latest time as long as the player chose (`keepMet`, 60 days at first; `keepGrouped`, a year, once in a group together); those only crossed in a battleground are no acquaintances and go first, those of a group last; up to 0.5.2 it was that of the account, dropped since nothing told who had met whom.
- `ForeverRPDB` (account): settings, positions of the windows, technical log; later, the cache of the legends received (purged after 60 days without an encounter).
- `ForeverRPDB.settings`: settings of the page Options > AddOns > Forever RP (`Options.lua`, the game's own controls), only those the player changed. Status and tone belong to the character.
- `ForeverRPCharDB` (character): identity, the player's own sentences, hidden facts, dated history of the facts, journal; later, testimonies received and given.
- Intended volumes: a few hundred characters in the cache, a hundred testimonies. Beyond that, the oldest go.
- A name that changes in what is saved is converted at loading (`rename`, `Core.lua`; `dev/test_saved.lua`).

## 8. Interface

- **Tooltip** when hovering over a player who has the addon: 3 or 4 lines (section 4). For a player who does not, a single line from the local register of encounters, if there is one ("Met before: Ironforge, 3 days ago.").
- **Sheet** (`/frp`): legend, identity, and the "Why?" button for the out-of-character view. Neither the sheet nor the journal has settings: everything is in the options.
- **Gestures**: a single source is offered at a time, in this order: reply to a received emote (20 seconds), NPC who speaks to you, target (`GestureFrames.lua`). The player chooses where it shows (`GestureViews.lua`), and each placement has its options:
  - **above the action bars** (default): a bar in the middle of the bottom row (main bar, menu, bags), set on the highest of the bars it meets and on the cast bar if that one is at its original place, shifted if it would cover the chat; it follows Edit Mode;
  - **against the chat**: the same bar, above, below (if there is room) or in a column on the right;
  - **button on the target**: a round button, a menu;
  - **wheel**: nothing on the screen, a key to hold (or to press) opens a wheel around the mouse.
- With the button or the wheel, the replies and the NPC who is not the target keep a bar: the one who waves at you is not always your target. Without a key assigned, the wheel gives way to the bar.
- The bar is hidden in combat and when there is nothing to do. It does not change under the mouse, and nothing shows for one second after a reply: a click never reaches anyone but the person aimed at.
- **Movements** (`Moves.lua`): on Forever, only the emotes of the game move the character (93 out of 255, tables `Emotes` and `EmotesText`), and each writes its own line, which an addon can neither change nor hide from others. So a gesture gives, as the player chooses, in general or gesture by gesture: the movement and the whole sentence with /e (default); the movement and only the words with /say; the whole sentence without a movement. The movement is the one that suits the words of the sentence (head, bow, raised glass...), else that of the gesture; the player may choose others, drawn at random if there are several. For whoever receives them, the movement and the sentence that follows count as a single gesture.
- **Keys** (`Bindings.xml`): wheel, gestures 1 to 6, sheet, journal. None is assigned beforehand.
- **Settings** (Options > AddOns > Forever RP): general page (status, tone, windows), then Identity, Gestures, Sentences, Movements, Replies, Legend, Tooltips, Journal. The pages of boxes and lists are the game's (`Options.lua`); texts and changing lists have their own (`OptionsPages.lua`), saved when one leaves the field.

## 9. Consent, privacy, abuse

- Each layer can be **hidden from others**: identity, legend, testimonies. By default, everything is visible except the testimonies received, which the player turns on.
- **Ignoring** someone: one no longer sees their testimonies and no longer sends them anything.
- A player may **erase** a testimony received from their own legend. It stays with its author, but is no longer passed on.
- Negative traits limited to traits of character. No free text about others.
- Status "out of character": no gesture suggested, no testimony offered.
- The interface says it plainly: testimonies cannot be verified, the system has no central authority.

## 10. Tests

In `dev/`: fengari under Node, a strict fake client, `check_globals.py`, `update/api.py`.
- **Catalogue**: every fact has a masculine and a feminine version. No game term (list: level, exalted, revered, quest, dungeon, reputation, XP, points, "honorable kill"...; the word "honourable" alone remains allowed, it is a trait of section 3.3). Faction and quest identifiers exist in the Forever dumps.
- **Engine**: snapshot of reputations, then expected list of facts and character. Stable wordings by GUID.
- **Protocol**: every encoded message fits the planned budget. Encoding there and back. Refusal of a `T` whose author is not the sender.
- **Gestures**: variables replaced and agreement. No repetition: 950 lines out of 1000 at least unlike any other (`test_variety.lua`); the player's own not within the 30 minutes, as long as another is left.

## 11. Assumptions probed in the game

The addon's probe (`/frp probe`, `rate`, `ping`, `click`, `simulate`) was run on 2026-12-21. The questions at the start:
1. Ruleset of the realm (`C_GameRules`), which sets how many roleplayers there are, and `C_ChatInfo.AreOutgoingAddonChatMessagesRestricted()`.
2. Addon messages in WHISPER between two paid accounts (expected: they work, going by the TRP3 tickets), and the real rate before `AddonMessageThrottle`.
3. `InChatMessagingLockdown()` in a 5-player dungeon, outside bosses.
4. Do the GUID and the name of other players become secret in a restricted context?

   Without access to a dungeon, `/frp simulate` forces in turn the Chat, Encounter, Combat and Map restrictions (settings `addon*RestrictionsForced`, not kept by the client) for questions 3 and 4. It is an approximation: the results are noted as simulated.
5. Does one click allow an emote then an `/e`, or a single call per click?
6. Format of `CHAT_MSG_TEXT_EMOTE` and `CHAT_MSG_EMOTE` since realm names were removed. How to tell which emote was received (comparison with the localized `EMOTE*` strings)?
7. Do dishonorable kills exist on Forever?
8. Vanilla faction and quest identifiers valid on Forever.
9. API of the crafts available for the skill level.

### Results of the probe of 2026-12-21

A level 15 dwarf paladin in Ironforge, without a group or a guild. Points 3 and 4 are **simulated** (settings `addon*RestrictionsForced`).

| Question | Result |
|---|---|
| 1. Ruleset | Normal (neither RP, nor PvP, nor Hardcore). `GetRealmName()` is empty. `AreOutgoingAddonChatMessagesRestricted()` is true, yet the `/e` sent on a click goes through: its meaning remains unclear. |
| 2. WHISPER | To oneself by "Name Surname": accepted, received, 480 ms there and back. By the first name alone: accepted but never received, **never use it** (the message may go to a namesake). Between two accounts: not tested yet. Burst of 30 messages: all accepted and received, none refused for its rate. |
| YELL | **Refused** (`InvalidChatType`) in the open world: no nearby broadcast by addon messages. WHISPER, PARTY/RAID and GUILD remain. |
| 3. Chat lockdown (simulated) | Chat restriction forced: `InChatMessagingLockdown()` true, sending refused (`AddOnMessageLockdown`), and a message under way just before seems lost. Combat, Encounter and Map restrictions forced alone: sending and receiving as usual. |
| 4. Identity of others (simulated) | Map restriction forced: GUID and name of the target **secret**, and `C_Secrets.ShouldUnitIdentityBeSecret("target")` predicts it. Combat and Encounter forced: nothing secret. Real fight in the open world: not measured yet. |
| 5. One click | A **plain button** sends the emote (`PerformEmote` returns `false`, but the emote is played) then the `/e` line, without being blocked. The secure macro does the same. Gestures need no secure buttons, at least out of combat and outside instances. |
| 6. Received emotes | Sender as "Name Surname", GUID readable, target empty or "Name Surname". Only one's own emotes were seen; those of others remain to be observed. |
| 7. Dishonorable kills | `GetPVPSessionStats` answers (0, 0): the API exists, the value has not been observed. |
| 8. Faction identifiers | 469 (Alliance), 69 (Darnassus), 54 (Gnomeregan), 47 (Ironforge), 72 (Stormwind): the same as in Vanilla. 117 completed quests read. |
| 9. Crafts | `C_SkillInfo.GetSkillLineInfo` gives name, rank and maximum rank (Blacksmithing 60, First Aid 57...). |

Also seen: the GUID of a player met bears another realm number than the character's. So different internal realms live side by side in the same zone.

### Still to be checked

1. Addon whisper to **another player** who has the addon (`/frp ping`), including one from another internal realm.
2. Identity of a target during a **real fight** in the open world.
3. **Emotes of other players**: checked on 2026-12-23. "Name Surname thanks you.", recognized by the client's text; the reply bubble opened and `PerformEmote` aimed at the right player.
4. What `AreOutgoingAddonChatMessagesRestricted()` really blocks, since it is true without preventing the `/e` on a click.
5. Real behaviour in a dungeon, should the occasion arise: the simulation forces the restrictions one by one, whereas a dungeon combines them.
6. Who one was with (`Encounters.lua`). **Read** in the client's source (1.60.1): `C_PvP.GetScoreInfo` gives GUIDs that are secret while a match is active (`SecretInActivePvPMatch`), so battlegrounds are read once over. `UnitIsVisible` has no restriction there: a dungeon is only shared with those of the group seen inside, as it begins or in a fight. **Assumed**: that the scores can be read at `PVP_MATCH_COMPLETE`, the members of a group three seconds after the way out of a dungeon, and that `UnitIsVisible` tells inside who is there. `/frp log` says how many were read.

## 12. Steps

1. **Local legend**: starting catalogue, engine, tooltip and sheet for one's own character, "Why?" view. Done in 0.1.0: `Catalog.lua` (capitals, striking factions, crafts, PvP, two quests), `Engine.lua`, `Sheet.lua` (`/frp`). Being honored in one's home city is too ordinary to be told; the highest standing of a same subject wins.
2. **Gestures**: one-click replies to received emotes, then library of sentences and tones, then panel by context. Done in 0.1.0 with the identity (3.1), the status, the register of encounters and the end of step 1 (variants, past of the events); not yet the small scenes (use 3).
3. **Richer legend, situated gestures and journal**: sections 13 and 14.
4. **Exchange between two clients** (postponed: no second player for the trial): `/frp ping` with a second player (section 11, "Still to be checked"), then `Q`/`L`/`N` in WHISPER, cache, tooltip of the others.
5. **Testimonies**: offers after an encounter, `T`, Wilson threshold, consent.
6. **Later**: replication in a guild, bonds of "travelling companion", MSP bridge.

What comes next, version by version: [roadmap.md](roadmap.md).

## 13. Richer legend and situated gestures

Decided on 2026-12-22. The addon speaks to strangers and must interest a player who is alone in having it; the exchange and the testimonies wait.

**Legend**: more than 200 facts, against some forty. If the scope is too large, that number gives way (100 to 150 well-written facts).
- Great quests of both sides, low levels included; quests of class and people; factions; ranks of crafts.
- Travels: far or dangerous places, enemy capitals, remote corners, rank of great traveller. Not the starting zones.
- Dungeons, raids and bosses: by the statistics of the game (last boss of each dungeon, past victories included) and by the quests handed in. The victory recorded live comes on top, marked as untried.
- Three facts shown: the most renowned, the most recent, then a subject different from the two others. Replaces the rule of section 3.2.

**Gestures**: they take into account
- the gear: hood, cloak, gloves, weapon or shield are only named when worn;
- the weather;
- the state of the character: just out of a fight, back from the dead (health is secret);
- one's own legend: about one speech in ten, never a hidden fact.

**Order**: probe; situated gestures; quests and factions; crafts, travels and dungeons; allusions to the legend.

**Proofreading**: every fact is read by an independent reader, in every language. Gestures keep the threshold of 6 wrong lines at most out of 288.

**Publication**: by hand. Languages not read by native speakers are marked as such.

### Lot 1, situated gestures

`PiecesSituation.lua`, in each language, adds acts, manners and speeches tied to the moment; `Generator.lua` provides the flags:
- **weather**, outdoors only: `rain`, `snow`, `sand`;
- **moment**: `afterfight` (one minute), `returned` (ten minutes after coming back to life);
- **gear worn**: `cloak`, `hood` (cloth or leather headgear), `helmet` (mail or plate), `headgear`, `gloves`, `belt`, `boots`, `metal` (chest), `weapon`, `sword`, `axe`, `mace`, `dagger`, `staff`, `shield`.

An act or a manner that names a piece of gear requires its flag, and a test checks it in French. Since 2026-12-23, the ten clients have their situated pieces, and a test requires every moment and every piece of gear to be served.

Read by two independent agents: 12 wrong lines out of 288, then 6 out of 288 after corrections; the last remarks were applied.

### Lots 2 to 4, richer legend

`Deeds.lua` adds about 240 facts to those of `Catalog.lua`: deeds, dungeons, classes, crafts, factions, travels, habits. The quests were checked in the table `QuestV2` of the Forever client; AzerothCore's data only served to find them and to know what they are about.

**New conditions** (`Engine.lua`): `stat` (statistics of the game: deaths of the last bosses, flights, duels...), `map` and `zones` (at least three pieces of map discovered), `city` (enemy capital one has entered, noted on arrival), and `any` (a same deed proved by a quest or by a statistic, with a single subject to hide).

**Date**: a fact is only dated if it was looked for before and did not hold. A fact brought by a new edition of the catalogue (`edition`), or proved by statistics that arrived late, is old: no date, no draft. `ForeverRPCharDB.lookedFor` keeps, by source, the last edition examined.

**Three facts told**: the most renowned, the last dated, then one of another kind (`kind`). At equal renown, the order belongs to the character and is stable.

**Allusions** (`Journal.lua` of each language, `Generator.lua`): one speech in ten in greetings, reunions and toasts names a deed that may be told (`matter`), never a hidden fact nor one too great for the character.

### Third edition and the other languages (2026-12-23)

The most variety possible, drawn from the whole content of the game.

- **258 more stories** (`edition = 3`), spread by region and side, plus the classes and the crafts. Each comes from the text of its quest, present in `QuestV2`; no repeatable quest, no simple errand. Edition 3 keeps an old deed, unknown to edition 2, from being taken for a deed of the day.
- **All languages** tell the three editions and have their drafts and their allusions. A test refuses an incomplete language (`FRP.untold`). The situated gestures too (`PiecesSituation.lua`).
- **Names**: tables of the client (`AreaTable`, `Faction`, `Achievement` for the masters of dungeons), then the texts of the quests (AzerothCore), then Wowhead for Portuguese, Korean and part of traditional Chinese. In German, the client of Forever mixes translated and English names: some names of people may differ from those of the game.

### Fourth edition, people and places (2026-12-23)

Every quest and resource of the game, in every language.

- **Register**: the 5,636 quests of the client were read and sorted (to tell, already told, step, duplicate, mere place, to leave out).
- **906 more stories** (`edition = 4`), quests found only in Forever included: 1,494 facts in all. A story that several quests can prove (`any`) must be true with each taken alone: variants by side or by class, never the steps of a chain.
- **Character**: from the third edition on, a kind deed weighs a quarter, and all of them together 1.5 at most (`ORDINARY`, `Engine.lua`): they are never enough to make someone "good and generous". Out of 60 simulated characters with 50 stories, 18 are, against 56 with the quarter alone.
- **717 people** (`People.lua`): words written for them, recognized by their creature identifier, said about six times out of ten; else the ordinary words.
- **604 named places** (`Spots.lua`): a draft when one stays there 20 seconds, two a day at most, kept or not, once per place. In a fight, it waits for the end.
- **Feasts** of the calendar: gestures, words and one draft per feast, by the date of the computer.
- **Names**: those of the Forever client (tables and tooltips of Wowhead's Forever version, in each language), including those it leaves in English. No quest text is in the repository.
- **Method**: every text written by one agent, read by another against the data of the game. No proofreading by native speakers. Some quests of Forever are only known by their title and their objective.

### To be probed: books and famous items

`/frp probe` and the passive records (`Probe.lua`) now tell which book is read (`ITEM_TEXT_READY`), what one wears, what one picks up and whether another player's gear can be read. Depending on the results: a draft when reading one of the some 380 known books and signs, and a hundred famous items in the legend and the gestures. (Done: see "Deaths, books, items", section 14.)

### Results of the probe of 2026-12-23

Level 16 dwarf paladin, Loch Modan. `/frp probe` and half an hour of play, without an error in the log.

| Question | Result |
|---|---|
| Gear worn | Readable: item, material (cloth, mail...) and type of weapon of each slot. |
| Helm and cloak shown | `ShowingHelm()` and `ShowingCloak()` both answer false, although the cloak worn can be seen on the screen: a wrong answer, the addon keeps to what is worn. |
| Weather | `WEATHER_CHANGED` fires, type and intensity readable. Snow seen in Dun Morogh and Loch Modan (type 2); rain and sand remain to be observed. |
| Places discovered before the addon | Readable by zone (Dun Morogh 18 pieces of map, Loch Modan 11). Four zones give 1, among them Moonglade, probably never visited: a single piece proves nothing. Capitals always give 0. |
| Bosses beaten before the addon | **Yes**: one statistic per dungeon, that of its last boss (VanCleef 63570, Arugal 1092, Archaedas 6142, Drakkisath 1096, Onyxia 1098...), and the new dungeons of Forever. `--` as long as it is not beaten. |
| Other statistics | 197 in all: deaths, quests, flights, killing blows, duels, fish caught, crafts, battlegrounds... |
| Health | Always secret, even out of combat: **"wounded" is given up**. |
| Death and resurrection | `PLAYER_DEAD`, `PLAYER_UNGHOST` and the dead state can be read. |
| Bosses beaten live | Not tried (no dungeon). |

## 14. The character's journal

Decided on 2026-12-23. A book apart (`/frp journal`, button of the sheet and of the options page), looking like the books of the game: `Journal.lua` (data, texts) and `JournalFrame.lua` (window).

- **Page**: a day of play when something was written, with an optional title and several situated entries ("In the evening, Thelsamar"). Pages are counted, not the days gone by: "Twelfth day" is the twelfth page. The day changes at 5 am, so that an evening stays on its page. The real date is in the tooltip.
- **The book**: the two sides of Forever's own spellbook (atlases `spellbook-Page-Left-C60` and `-Right-C60`, 810 x 682 each, read in the client's data of 1.60.1; the parchment of the quests if they are missing). A day runs from the left side to the right one, then overleaf: a text is cut after a blank, or between two signs in Chinese. The other faces have the text on the right. Where one goes is in the dark band above the pages, *Back* always first; what one does with a text is under it, *Save* on the right and *Delete* away from it. Buttons: atlases `common-button-tertiary-*-small`, in Forever's own drawing. Seen in the client on 2026-12-24, then with the game's fonts.
- **Fonts of the book**: TeX Gyre Pagella (`Media/Fonts/`, unchanged, its licence beside it), a family by alphabet (`CreateFontFamily`): the Latin one is ours, the others keep the files of `QuestFont`, `Fancy16Font`, `Fancy18Font` and `Fancy22Font`. Russian, Korean and Chinese clients keep the game's fonts whole, line spacing included; so do all if anything fails while it is made. Read in the source of 1.60.1: the functions and their arguments. Not known: how the client refuses a file (`SetFont` is marked `RequiresValidFontAsset`, without saying what follows), and the height it gives a line. Not seen in the client yet.
- **Images of our own** (`ForeverRP/Media/`): the emblem (64 x 64, not compressed: DXT1 showed its blocks) and the flourish under the titles (256 x 64, DXT5), in BLP2 with all their mipmaps, 45 KB in all: drawn much smaller than they are, they would shimmer without. Not seen in the client yet: that Forever loads an addon's BLP is to be confirmed.
- **Author**: the player. The addon adds **drafts** in the first person, in the character's tone, in pale ink as long as they are neither kept nor discarded; none while out of character.
- **Ways out**: copy everything as text; read to others (below), with /say by default (preceded by a gesture), with /e, to the group or the guild as the option says; without a group or a guild, nothing is said elsewhere.
- **Losses**: the game only saves at `/reload` or logout. The book reminds one as long as pages are not saved, with a button, and offers to reload the interface when it is closed (option). A text being typed is kept at logout. Deleting, or leaving a changed text, asks for a second click.

**Drafts** (`Drafts.lua`, texts in `Journal.lua` and `Places.lua` of each language):
- death and return: a single draft a day, completed as long as one has not touched it;
- region walked through for the first time, except in flight; capital of one's side, without claiming that it is the first time, and that of one's own people, where one is at home; enemy capital. Two times out of three, a text written for that place, if it has one;
- players with whom gestures went both ways: a single draft a day, with all the first names; travelling companion, once;
- dated fact of the legend (deed, craft, faction, war): three small deeds a day at most, the great ones always;
- prologue, once, in a blank journal, when the legend is known.

A draft kept, changed or discarded belongs to the player: the addon does not come back to it. Drafts are neither copied nor read aloud, and do not make the book offer to save. One option turns them off, another does by subject.

**Sentence of the moment** (`Moments.lua` of each language, `withMoment` in `Drafts.lua`): seven drafts out of ten receive, before or after their text, a sentence that is true at that instant: weather, hour, inn, city, climate, a fight just over, mount, gear, group, a full day, a feast. Each subject once a day, never a sentence that repeats a word of the draft. The prologue and the feasts have none.

**Minimap button**: opens and closes the book, moves around the circle, is hidden in the options.

**Reading aloud** (`FRP.readingSteps`, `JournalFrame.lua`): the entries ticked, on any page, in the order of the journal, else the page shown.
- **Pace**: by itself once launched, 18 bytes a second and three seconds at least between two lines; it waits during a fight or a chat lockdown, and stops with *Back* or when the book is closed (Alt-Z closes it too, like every window). Once the group or the guild has been left, it stops until a click starts it again: the next one is not that it was meant for.
- **Keys**: /say, /e and the emotes need a hardware event (section 2). When the time of such a line comes, a frame hears the next key, lets it through to the game, and the line goes. Not Escape, nor the keys of the journal and of Alt-Z, which close the book, nor Shift, Ctrl and Alt. The button says the line at once.
- **Gestures** (option): `match`, the emote called for by the words of the line (`readMoves` of each language), or `PONDER` for a question, else the one of telling (`TALKEX`) as an entry begins; `tell`, only that one, as each entry begins; `none`. An emote writes its own line in the chat: one a line at most, and never the same twice in a row for its words. For nobody, `TALK` writes "talks to himself since no one else seems interested": never that one. The words are those of the character's own feelings and deeds, as a bare "victory" or "laughter" is often said of others, or of a defeat.
- **Measured** (0.5.1, 2026-12-24): the first line, sent by the click that launches the reading, was refused each time (`ADDON_ACTION_BLOCKED`, `UNKNOWN()`), while the same line went through a few seconds later by the *Say* button, with an emote and a line in one click. The one difference: the page, with the button clicked, was hidden before the line was sent. A click does not count any more once its button is hidden: sent first, the line went through (same day). The log tells which line is refused, and whether a click, a key or a timer sent it.
- **Measured** (same day, out of combat, outside instances): a key heard this way counts as a hardware event, for the emote and the line that follows.
- **To be tried**: whether a timer may write to the group or the guild. A line refused by `ADDON_ACTION_BLOCKED` is not lost: the reading goes on by the button, and the refusal is in `/frp log`; one refused in silence would be. `/frp timer` tries an emote, /e, /say, the group and the guild without any click, then an emote and /say on the next key pressed: to be played before this is published.

**Sharing** (`Share.lua`), never without a click nor with the drafts not kept:
- **from addon to addon**: `SHARE` (offer), `YES` / `NO`, `PAGE` (parts of 200 bytes, 60 at most, in clear through the logged channel `SendAddonMessageLogged`, meant for texts by players), `DONE`. The reader accepts in a window; what they did not accept is ignored. An option refuses everything. The pages received are put away apart (`ForeverRPCharDB.shelf`, 30 at most) and shown in the reader's language for the days and the moments;
- **by letter**: at the mailbox, the addon fills the game's own letter (480 signs per letter, 500 at most in the client); the player chooses whom it is for and sends it. The "Plain Letter" the receiver may keep is bound: it cannot be passed on.
- **To be tried**: no addon message has yet been exchanged between two players, and the real rate of the logged channel is not known.

**Cause of death**: read in the client's recap (`C_DeathRecap`), see below.

### Probe of 2026-12-23 to 24 (11:13 pm to 0:40 am)

| Question | Result |
|---|---|
| Gear worn | Readable: identifier, name and quality of each piece. |
| Loot | Readable, in combat too; the recording is removed, it filled the log. |
| Change of gear | `PLAYER_EQUIPMENT_CHANGED` gives the piece. |
| Griffon flight | Zones change in flight; on landing no zone changes: the addon looks again on `PLAYER_CONTROL_GAINED`. |
| Names of places | The French client writes "Marche de l'Ouest (Westfall)" for seven regions. |
| Another player's gear | Readable three seconds after `NotifyInspect`: identifiers always, names sometimes later. |
| Cause of death | Readable one second later: accident (`environmentalType`), or name and GUID of the creature; the fatal blow comes first. |
| Books and plaques | Readable: title, text, page, and the object (`UnitGUID("npc")`). |

### Deaths, books, items (2026-12-24)

- **Deaths** (`Drafts.lua`, `Deaths.lua`): eight causes, and eight kinds of creatures as long as the client still sees the killer. A recap already told is not used again. Player, pet or totem of a player: never named. If nothing can be read, the general texts. The sentence of the moment is that of the instant of death, without the fight.
- **Books** (`FRP.bookFor`, `Books.lua`): 89 works, recognized by the object, else by the title; once each, three a day.
- **Gear** (`Gear.lua`, `GearTexts.lua`): 285 famous pieces, and any rare or epic piece by its type. In the journal, a page the first time, for the most remarkable one; neither what one wore when logging in, nor what lay in the bags. In the legend, as long as it is worn, without a date. On another player: inspection of the target, near, out of combat, once per person, never while the player inspects; only famous or epic pieces are remarked upon.
- **Turns of a life** (`Turns.lua`): the inn one makes one's home (`HEARTHSTONE_BOUND`, once per inn), the first ride (in the saddle for the first time; whoever could already ride gets none), a duel won or lost, once a day each. The client only tells the end of a duel in a sentence, made from its own strings (`DUEL_WINNER_...`): one's own name is looked for in it.
- **Variety** (`FRP.framed`, `Frames.lua`): twelve openings and twelve endings by tone and by subject, drawn at random around the text.
- **Never twice alike** (`FRP.unsaid`, `World.lua`): of 1000 texts drawn in the same circumstances, 950 at least are unlike any other. Chance alone would need some ten thousand combinations, equally likely; so the last thousand texts of each kind are remembered in the saved data (their hash), and one found there is drawn again: five times plainly, then with more parts (`Shared.lua`: up to three manners, sentences around a page or around what is said). When all have been told, the one told least. A gesture is remembered once sent, not when it is shown, and without the name of whom it was for; whether one speaks is drawn once, so that the setting holds; a scene is one text, its three steps together, and none of its lines is that of the time before. Around a mourning or a duel to the death, the jovial tone takes the sentences of the noble one. Left out: the legend, whose wording stays the same for a character on purpose, and the lines written by the player.
- **Following the game**: `dev/update/`, guide in [`dev/UPDATING.md`](../dev/UPDATING.md).

## 15. Hardcore

The ruleset opens on 2027-02-04: death is final there, a dead character stays as a ghost who can only talk, and may be moved to another ruleset, where it lives again. `C_GameRules.IsHardcoreActive()` tells it (`FRP.hardcore`).

- **The last page**: elsewhere a death is told on the return; here it is written one second after it, or on the way out if one leaves at once. The character can no longer hold the pen: another hand writes, whoever found the book. Three sentences drawn apart: the book is found, how its owner died, it is closed.
- **A ghost** writes nothing more and is offered no gesture (this last one in every ruleset).
- **Mourning**: `HARDCORE_DEATHS` announces deaths, those of the guild or of everybody as the options of the game say. Only someone one has known gets a page, once: gestures both ways, a group together, or met on several days.
- **Duel to the death**: the one who is challenged gets `DUEL_TO_THE_DEATH_REQUESTED`; the one who asks gets nothing, so the loser lying dead tells it.
- **Moved to another ruleset**: the journal goes on, if the client keeps what was saved. To be checked.
- **None of this has been tried in the game**, since the ruleset is not open.

## 16. The tongue of one's people

The client knows the languages of a character (`GetNumLanguages`, `GetLanguageByIndex`): the common one of the side, and that of the people for all but humans and orcs. With someone of the same people, a share of the gestures chosen by the player (none at first) becomes the movement and the words alone, with /say in that language: a line told with /e has no language. The tooltip shows it as the chat does: "[Dwarvish] ...".
