---
name: write-texts
description: Write or enrich the texts of the addon in the nine languages with writers and proofreaders. Use when a feature needs new texts, when the user wants more variety, or to add a language.
---

# Writing texts in nine languages

Texts are written by one agent per language and proofread by another, who corrects. Proofreading has always found something: 20 to 65 corrections
for 160 texts.

1. **Settle the mechanism first**, in the code and its test, with invented texts. Decide how the texts combine: parts drawn apart and set side
   by side give more variety for fewer texts than whole ones.
2. **Extend `dev/test_language.lua`**: counts per kind and tone, marks allowed. Done when it fails for want of the texts.
3. **Collect the facts** if the texts speak of the game: who, where, what, from the client's data (`dev/UPDATING.md`), never from memory. Names in
   the nine languages come with the brief.
4. **Write one brief** in the scratchpad, for all. It **quotes "Respect"** of `dev/LANGUAGES.md`, not a pointer to it: a slur went through three readings because no
   brief spoke of it. It says: file to create, kinds with what is *known* and what is *not known* at that moment, marks,
   counts, one check command. Point to `dev/LANGUAGES.md` and [PITFALLS.md](PITFALLS.md) instead of repeating them. Every agent may only touch the
   files of its language and runs no git command.
5. **Tell the user the number of agents, of texts, and an estimate of the cost** before launching.
6. **Launch the nine writers** (Sonnet, effort low), then, as each ends, its **proofreader** (Sonnet, effort medium): another agent, a fresh one, with a short brief: read BRIEF and
   PITFALLS, correct in the file, give the number of texts changed and the three worst problems. It also answers this, in one line of its own: "which
   words or lines could insult or belittle someone, in any country of this language?" "None" is an answer only after a search of the familiar words, the pet
   names, the bodies, the peoples and the sexes. A real insult found joins `dev/respect.json`, and the same idea is looked for in the eight other languages.
7. **Read the French or the English yourself**, whole. In the others, a third agent reads some 300 lines assembled as in the game, corrects, and
   draws again: 6 wrong ones at most. Haiku no longer writes: half of its texts had to be rewritten, and a proofreader who rewrites half is an author.
   Agents who work at the same time keep their scripts in folders of their own.
8. Done when `dev/fast.py` and `node dev/check_texts.mjs` are green, each language has been proofread by someone else, and the CHANGELOG tells it.
