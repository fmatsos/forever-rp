# The site of Forever RP

Served at <https://fmatsos.github.io/forever-rp/> from this branch, `gh-pages`, which shares nothing with `main`.

    python3 build.py                                    # src/ -> index.html (English) and fr/index.html (French)
    REPO/dev/.venv/bin/python tools/samples.py ADDON    # draws the lines again, with the released version of the addon: git archive v0.5.4

One page, read from top to bottom: what the addon is, then one part for each situation of the game (somebody met, nobody around, the journal, what people
say), each with the thing itself to try and real examples, then the download. It only shows what the released version does.
It is written for a phone first, with the tabs under the thumb; from 900px on, the tabs go to the top and the parts have two columns.
The CSS rests on what every browser has had since May 2024; what came later is behind `@supports` and only adds.
Without script, everything is there but the buttons. The sun and moon button brings the night on the places (`html.night`; the device decides at first);
the other one stops the animations (`html.motion`, `html.still`).

- `src/page.html`, `src/site.js`: both languages, `[[English||French]]`. `stats.json`: the release to download.
- `src/letters.json`: the words that never change, drawn from the game's fonts, which belong to others and are not published (see `build.py`).
- The journal is a page of the addon's book, `ForeverRP/JournalFrame.lua`. The scene of the inn is copied from `Languages/*/Solo.lua`.
- `samples/`: real lines of the addon, each with the emote the addon gives it; Brenna's answers. The examples of the page are taken there by number (`{{line:tone:gesture:n}}`): read them again after drawing new ones.
- `tools/assets.py` (with `cut.py`, `blpread.py`): how the images were cut from the textures of the client.
- `tools/world/`: how the places were filmed, in Loch Modan as the client has it. `bundle.py <scene>` gathers the ground, the buildings and
  what stands on them around a spot (`scenes.json`), `world.html` draws them, `plate.mjs` takes the picture (`plates.json`: camera and light),
  `finish.py` adds the sky and blurs what is far.
- `tools/review/`: `review.mjs URL` tries every part at ten sizes, in both languages, with and without the animations, and tells what is cut, covered or too small; `toggles.mjs URL`: the two buttons, and the page without script.
- `tools/film/`: how the actors were filmed. `view.html` draws a model of the client (`f/<file id>`, textures in `tex/`) in one of its own
  animations, `film.mjs <actor>` takes the frames, `pack.py` makes the sheets and `src/actors.json`. `actors.json`: who wears what.

World of Warcraft, its images, characters, animations, icons, interface textures and names are © Blizzard Entertainment, Inc., Friz Quadrata © ITC, Morpheus © Kiwi Media; the EUPL of the addon does not
cover them. `assets/own-*` were made for the addon with an AI image generator. Fonts: see `fonts/`.
