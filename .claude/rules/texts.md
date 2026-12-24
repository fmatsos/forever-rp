---
paths:
  - "ForeverRP/Languages/**/*.lua"
---

# The texts

`dev/LANGUAGES.md` gives the format and the rules; `.claude/skills/write-texts/PITFALLS.md` what every proofreading has found again.

- Written in the language, never translated. Names of places, peoples, people and items are those of the client in that language, looked up and
  not remembered, even when it leaves them in English.
- One who writes is not the one who proofreads. More than a handful of new texts: use the `write-texts` skill.
- Changing a kind of text in one language means the nine: `test_language.lua` holds the counts.
- `EmoteTexts.lua` is generated (`dev/gen_emote_texts.py`): change the generator.
