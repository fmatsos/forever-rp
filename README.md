# Forever RP

A roleplay addon for **World of Warcraft: Forever** (client 1.60.1). It gives your character a living legend, drawn from
what you really did in game, and helps you act out your encounters without typing. In the languages of
World of Warcraft: Forever: English, French, German, Spanish, Portuguese, Russian, Korean and Chinese.

## What it does

- **Your journal.** A book with a page for each day you play: write in it, read it aloud, copy it. In French, the addon drafts
  what happens to you (deaths, new lands, people met, deeds), for you to keep, change or discard.
- **Your legend.** The addon reads your reputations, crafts, deeds and honour, and tells them the way people of the world
  would: "He is often heard at the anvil", never "Blacksmithing 60". A newcomer has a modest legend; an epithet and a
  character come with time. *Why?* shows where each line comes from; the options can hide it.
- **Gestures.** Target a friendly player or NPC: a small bar above your action bars offers what suits the moment
  (introduce yourself, greet, raise a glass at an inn or in town, thank, take leave). Hover to read the line, click to play it:
  the character makes the matching movement (the game writes its own line for it), then your line is told with `/e`. Per gesture, you can choose other movements,
  keep only the spoken words, or have the line without any movement. Four tones: noble, rough, mysterious, jovial, or your own lines.
- **Replies.** When someone aims an emote at you, the same bar offers fitting answers, one click each. The replies can be
  changed for a whole kind of emote or for a single one.
- **Encounters.** The tooltip of a player reminds you where and when you last met.
- **Identity.** A name, a title and a "first sight" line, and an *out of character* status that turns the suggestions off.

The bar can also sit against the chat, shrink to one button on the target's frame, or give way to a wheel on a key. It is
hidden in combat, and when there is nothing to do.

Nothing is ever said without a click or a key press.

## Install

Download `ForeverRP-x.y.z.zip` from the [releases](https://github.com/fmatsos/forever-rp/releases), extract it into
`World of Warcraft/_forever_/Interface/AddOns/`, then restart the game.

## Use

| Command | |
|---|---|
| `/frp` | Character sheet: your legend, and where each fact comes from |
| `/frp journal` | Your character's journal: write pages, read them aloud, copy them |
| `/frp options` | All the settings, also in Options > AddOns > Forever RP: identity, gestures and where they are shown, your own lines, replies, legend, tooltips, journal |
| `/frp help` | All commands, including the diagnostic ones (`probe`, `rate`, `ping`, `click`, `simulate`, `log`) |

## State of this version

First release, played by one person so far.

- Only French has been read in game. The other languages were written and proofread by AI models, against the client's own
  names and NPC texts: corrections by native speakers are welcome ([how a language is written](dev/LANGUAGES.md)).
- The full legend, the lines that suit the moment and the drafts of the journal exist in French only for now; the other
  languages have the first set of facts and gestures.
- Legends stay on your side: other players do not see yours yet. That exchange is the next step.
- The addon keeps the players you met, the last emotes seen and a short log in its saved variables, on your computer.
  It only sends addon messages when you run a diagnostic command (`probe`, `rate`, `ping`, `simulate`), or to answer
  another player's `ping` with its version and your faction.

## Development

`ForeverRP/` is the addon, `dev/` its tests, which run outside the game against a fake client (Node.js):

```sh
cd dev && npm install && npm test
```

The design, the rules the texts follow and what was measured on the Forever client are in
[docs/conception.md](docs/conception.md) (in French).

## Licence

Licensed under the [EUPL 1.2](LICENSE), the European Union Public Licence, which is
[equally valid in 23 languages](https://interoperable-europe.ec.europa.eu/collection/eupl/eupl-text-eupl-12). You may use,
change and share the addon; a changed version that you distribute stays under the EUPL, or a licence it lists as compatible.

The emote texts in `ForeverRP/EmoteTexts_*.lua` come from the game's data and belong to Blizzard Entertainment. This
project is not affiliated with Blizzard Entertainment.
