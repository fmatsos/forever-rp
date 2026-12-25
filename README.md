# The site of Forever RP

Served at <https://fmatsos.github.io/forever-rp/> from this branch, `gh-pages`, which shares nothing with `main`.

    python3 build.py                                    # src/ -> index.html (English) and fr/index.html (French)
    REPO/dev/.venv/bin/python tools/samples.py REPO     # draws the lines again, with the addon of a checkout of main

The page is a walk: the scroll moves Borin from scene to scene (`src/site.js`), and what he does is written in the chat window as he does it.
Without script, or with the animations off, the same scenes stand one under the other.

- `src/page.html`, `src/site.js`: both languages, `[[English||French]]`. `stats.json`: the variety measured, at which commit, and the release to download.
- `src/letters.json`: the words that never change, drawn from the game's fonts, which belong to others and are not published (see `build.py`).
- The journal is the window of the addon, `ForeverRP/JournalFrame.lua`: same book, same buttons, same places.
- `samples/`: real lines of the addon, each with the emote the addon gives it; Brenna's answers; a thousand greetings in a row.
- `tools/assets.py` (with `cut.py`, `blpread.py`): how the images were cut from the textures of the client.
- `tools/film/`: how the actors were filmed. `view.html` draws a model of the client (`f/<file id>`, textures in `tex/`) in one of its own
  animations, `film.mjs <actor>` takes the frames, `pack.py` makes the sheets and `src/actors.json`. `actors.json`: who wears what.

World of Warcraft, its images, characters, animations, icons, interface textures and names are © Blizzard Entertainment, Inc., Friz Quadrata © ITC, Morpheus © Kiwi Media; the EUPL of the addon does not
cover them. `assets/own-*` were made for the addon with an AI image generator. Fonts: see `fonts/`.
