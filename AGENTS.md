# Forever RP

A roleplay addon for World of Warcraft: Forever, played by strangers, most of them alone in having it. Two aims decide between options:
what is read must be **credible** in the world, and **varied**: texts are drawn and assembled at random, in all nine languages.

## Ground rules

- **Multilingual addon, English repository.** Identifiers, keys, flags, marks (`{target}`), comments, tests, documents, commits: English.
  Only what the player reads is in their language, in `ForeverRP/Languages/`.
- **No text insults, discriminates or calls to hatred**, in any language, tone or mouth: "Respect" in [dev/LANGUAGES.md](dev/LANGUAGES.md). It comes before
  variety, wit and fidelity to a character; a breach is corrected before anything else, and looked for in the eight other languages.
- **A feature is done in the nine languages**, tested, and told in `CHANGELOG.md`.
- **This repository is public.** No real character or player name, GUID, machine or address: invent one (Aldric, Brenna). No text extracted from
  the game either: `dev/update/cache/` stays out of git.
- **Pushing, tagging and releasing each need the user's word**, given for that one. So does whatever installs the addon.
- **Nothing outside the game proves that it works in the game.** Say which part was tested outside, and what to try in play. When the client's
  behaviour is unknown, add a record to `Probe.lua`, have it played, then build on the answer.

## Commands

    dev/.venv/bin/python dev/fast.py [locale [test]]     tests on Lua 5.1, 40 s for all (install: see its header)
    node dev/check_texts.mjs                             no text in the code, no pack file missing, no insult (dev/respect.json)
    dev/.venv/bin/python dev/fast.py <locale> test_variety.lua     of 1000 draws, 950 unlike any other: after a change of the generator
    python3 -I dev/check_globals.py <ketho>              unknown globals        (its header says what to download)
    python3 -I dev/update/api.py <now> [next]            unknown or changed C_ functions and events, today's client and the test realm's
    node dev/sample.mjs 288 <seed> "" "" <locale>        lines as the players will read them

A hook runs the first two when a turn ends with the addon changed.

## Where things are

- `ForeverRP/*.lua` one subject a file, its purpose in its first comment; the `.toc` gives the order of loading.
- [docs/design.md](docs/design.md): why it is made so, and **what was measured in the real client** (sections 2, 11, 13, 14). Read the section
  a file names in its header before changing its behaviour; write there what a new probe teaches.
- [dev/LANGUAGES.md](dev/LANGUAGES.md): format and rules of the packs. [dev/UPDATING.md](dev/UPDATING.md): when the game gets a new version.
- `.claude/rules/` load when a file they cover is opened with Read: open it so once before changing it by script.
