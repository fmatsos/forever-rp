# The site of Forever RP

Served at <https://fmatsos.github.io/forever-rp/> from this branch, `gh-pages`, which shares nothing with `main`.

    python3 build.py                                    # src/ -> index.html (English) and fr/index.html (French)
    REPO/dev/.venv/bin/python tools/samples.py ADDON    # draws the lines again, with the released version of the addon: git archive v0.5.4

One page, read from top to bottom, each part as large as the screen: what the addon is, somebody met, the variety of the lines, nobody around, the
journal, what people say, one's own rules, the settings, the download. It only shows what the released version does.
Behind each part stands a place of the game. With the animations the places lie one on the other: the scroll fades one into the next and moves the
camera forward, as the wheel does in the game (`--part`, a view timeline; `site.js` moves the same keyframes where the browser has none).
Without the animations or without script, each place simply stays behind its part.
It is written for a phone first, with the tabs under the thumb; from 900px on, the tabs go to the top and the parts have two columns, with more
examples; on large screens what is written grows with them (`--z`) and the places are sharper (`place-*-big`, `K=1.5 compose.py`).
The CSS rests on what every browser has had since May 2024; the scroll timelines are newer and have their fallback.
The sun and moon button brings the night on the places (`html.night`; the device decides at first); the other one stops the animations
(`html.motion`, `html.still`).

- `src/page.html`, `src/site.js`: both languages, `[[English||French]]`. `stats.json`: the release to download and the figures of the variety: `lines` and `drawn` come from `tools/variety.py`, the others from the README of that release.
- `src/letters.json`: the words that never change, drawn from the game's fonts, which belong to others and are not published (see `build.py`).
- The journal is a page of the addon's book, `ForeverRP/JournalFrame.lua`. The scene of the inn is copied from `Languages/*/Solo.lua`.
- `samples/`: real lines of the addon, each with the emote the addon gives it; Brenna's answers. The examples of the page are taken there by number (`{{line:tone:gesture:n}}`): read them again after drawing new ones.
- `tools/assets.py` (with `cut.py`, `blpread.py`): how the images were cut from the textures of the client.
- `tools/world/`: how the places and those who stand in them were drawn, in Loch Modan as the client has it. `bundle.py <scene>` gathers the ground, the
  buildings and what stands on them around a spot (`scenes.json`); `world.html` draws them, with the characters in one of their own animations, at their
  size, under the same light, with their shadow. `scenes-final.json` says who stands where and what the camera sees; `try.mjs` makes a contact sheet,
  `render.mjs` the passes, `compose.py OUT` the pictures: `place-*` wide, `tall-*` upright, `pose-*` the people of the inn, and `src/poses.json`.
  On large screens those people move, and others with them, drawn live over the picture by `src/stage.js` (WebGL 2). `clips.json` says who, where and in which
  movements; `export.mjs OUT` writes `assets/gl`: of each model, only the vertices one sees and the bones they follow, as gzip; those of one
  model share their movements. Who stands has a `base`, what he does on arriving (`intro`), now and then (`now`) or when asked (`acts`); two in a `chat` talk by
  themselves, drawn at random. `patch.py EMPTY OUT` cuts the
  empty ground (`EMPTY=1 K=1.5 compose.py EMPTY`) behind those whom the pictures already show. Never on a phone. A computer that does not follow gets fewer
  pixels, then the pictures (`html.slow`). `?mesure` after the address shows what it manages.
  It needs, beside these files, `b/` and `t/` (bundle.py), `f/<file id>` (get.sh: models, skins and animations of `actors.json` and `anims.txt`), `tex/`
  (their textures as PNG, `blpread.py`), and a server on port 8933.
- `tools/review/`: `review.mjs URL` tries every part at thirteen sizes, up to 3072 wide, in both languages, with and without the animations, and tells what is cut, covered or too small; `toggles.mjs URL`: the two buttons, and the page without script.

World of Warcraft, its images, characters, animations, icons, interface textures and names are © Blizzard Entertainment, Inc., Friz Quadrata © ITC, Morpheus © Kiwi Media; the EUPL of the addon does not
cover them. `assets/own-*` were made for the addon with an AI image generator. Fonts: see `fonts/`.
