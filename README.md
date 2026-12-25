# The site of Forever RP

Served at <https://fmatsos.github.io/forever-rp/> from this branch, `gh-pages`, which shares nothing with `main`.

    python3 build.py                                    # src/ -> index.html (English) and fr/index.html (French)
    REPO/dev/.venv/bin/python tools/samples.py REPO     # draws the lines again, with the addon of a checkout of main

- `src/page.html` holds both languages: `[[English||French]]`. `stats.json`: the variety measured, and at which commit.
- `samples/`: real lines of the addon, one character at one moment.
- `tools/assets.py` (with `cut.py`, `blpread.py`): how the images were cut from the textures of the client.

World of Warcraft, its images, icons, interface textures and names are © Blizzard Entertainment, Inc.; the EUPL of the addon does not
cover them. `assets/own-*` were made for the addon with an AI image generator. Fonts: see `fonts/`.
