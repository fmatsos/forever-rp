# The site of Forever RP

Served at <https://fmatsos.github.io/forever-rp/> from this branch, `gh-pages`, which shares nothing with `main`.

    python3 build.py                                    # src/ -> index.html (English) and fr/index.html (French)
    REPO/dev/.venv/bin/python tools/samples.py REPO     # draws the lines again, with the addon of a checkout of main

The page is a walk: the scroll moves Borin from scene to scene (`src/site.js`), and what he does is written in the chat window as he does it.
Without script, or with the animations off, the same scenes stand one under the other.
The sun and moon button brings the night on the places (`html.night`; the device decides at first); the other one stops the animations.
On a phone, `fit()` gives the actors the height left under what is written above them.

- `src/page.html`, `src/site.js`: both languages, `[[English||French]]`. `stats.json`: the variety measured, at which commit, and the release to download.
- `src/letters.json`: the words that never change, drawn from the game's fonts, which belong to others and are not published (see `build.py`).
- The journal is the window of the addon, `ForeverRP/JournalFrame.lua`: same book, same buttons, same places.
- `samples/`: real lines of the addon, each with the emote the addon gives it; Brenna's answers; a thousand greetings in a row.
- `tools/assets.py` (with `cut.py`, `blpread.py`): how the images were cut from the textures of the client.
- `tools/world/`: how the places were filmed, in Loch Modan as the client has it. `bundle.py <scene>` gathers the ground, the buildings and
  what stands on them around a spot (`scenes.json`), `world.html` draws them, `plate.mjs` takes the picture (`plates.json`: camera and light),
  `finish.py` adds the sky and blurs what is far.
- `tools/review/`: `review.mjs URL` measures what covers what, in every scene at sixteen sizes and more, with and without the animations; `toggles.mjs URL`: the two buttons keep the place; `trans.mjs URL` takes frames of the walk.
- `tools/film/`: how the actors were filmed. `view.html` draws a model of the client (`f/<file id>`, textures in `tex/`) in one of its own
  animations, `film.mjs <actor>` takes the frames, `pack.py` makes the sheets and `src/actors.json`. `actors.json`: who wears what.

World of Warcraft, its images, characters, animations, icons, interface textures and names are © Blizzard Entertainment, Inc., Friz Quadrata © ITC, Morpheus © Kiwi Media; the EUPL of the addon does not
cover them. `assets/own-*` were made for the addon with an AI image generator. Fonts: see `fonts/`.
