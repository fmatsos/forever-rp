#!/usr/bin/env python3
"""Draws the lines the site shows, with the addon itself, into samples/<locale>.json.

    REPO/dev/.venv/bin/python tools/samples.py REPO [WORDS]     # a checkout of main, with dev/.venv (see dev/fast.py)

WORDS: a file of regular expressions, one a line; the lines of the demonstration that match one are left out.
"""
import json
import re
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = Path(sys.argv[1]).resolve()
WORDS = [w for w in Path(sys.argv[2]).read_text().splitlines() if w.strip() and not w.startswith("#")] if len(sys.argv) > 2 else []
LEFT_OUT = re.compile("|".join(f"(?:{w})" for w in WORDS) or "(?!)", re.I)
sys.path.insert(0, str(REPO / "dev"))
sys.dont_write_bytecode = True
import fast  # noqa: E402
from lupa import lua51  # noqa: E402

made, Runtime = [], lua51.LuaRuntime


def keep(*args, **options):  # fast.load keeps its client to itself: we read OUTPUT in it
    made.append(Runtime(*args, **options))
    return made[-1]


lua51.LuaRuntime = keep
counts = {}
for locale in "enUS frFR deDE esES ptBR ruRU koKR zhCN zhTW".split():
    fast.load(locale)(HERE / "samples.lua")
    data = {"me": "", "she": "", "replies": {}, "tones": {}, "gestures": {}, "lines": {}, "pages": {}}
    roll = []
    for row in made[-1].eval("OUTPUT").encode("latin-1").decode("utf-8").split("\n"):
        kind, *cells = row.split("\t")
        if kind == "name":
            data[cells[0]] = cells[1]
        elif kind in ("tone", "gesture"):
            data[kind + "s"][cells[0]] = cells[1]
        elif kind == "reply":
            if not LEFT_OUT.search(cells[2]):
                data["replies"].setdefault(cells[1], []).append([cells[2], cells[3]])
        elif kind in ("line", "page"):
            into = data[kind + "s"].setdefault(cells[0], {}).setdefault(cells[1], [])
            what = cells[2:] if kind == "line" else cells[2]  # a line goes with the emote the addon gives it
            if what not in into and not LEFT_OUT.search(cells[2]):
                into.append(what)
        elif kind == "roll":
            roll.append(cells[0])
        elif kind == "count":
            counts.setdefault(cells[0], {})[locale] = int(cells[1])
    for tone in data["lines"].values():
        assert all(len(lines) >= 12 for lines in tone.values()), locale
    out = HERE.parent / "samples" / f"{locale}.json"
    out.write_text(json.dumps(data, ensure_ascii=False, separators=(",", ":")), encoding="utf-8")
    if locale in ("enUS", "frFR"):
        (HERE.parent / "samples" / f"roll-{locale}.json").write_text(json.dumps(roll, ensure_ascii=False, separators=(",", ":")), encoding="utf-8")
        print(locale, len(set(roll)), "different greetings out of", len(roll))
print(json.dumps(counts, indent=1))
