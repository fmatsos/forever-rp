#!/usr/bin/env python3
"""Builds index.html (English) and fr/index.html (French) from src/: python3 build.py

In src/page.html and src/site.js, [[English||French]] keeps one side; {{name}} is a value of values(); {{actor:name-pose:side}} is somebody
standing in the scene, still until the script moves them. CSS and JS are inlined.
Fails on a placeholder left, a file or an anchor that does not exist.
"""
import json
import re
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
URL = "https://fmatsos.github.io/forever-rp/"
STATS = json.loads((HERE / "stats.json").read_text())
ACTORS = json.loads((HERE / "src/actors.json").read_text())
LOCALES = "enUS frFR deDE esES ptBR ruRU koKR zhCN zhTW".split()
TAG = dict(zip(LOCALES, "en fr de es pt-BR ru ko zh-Hans zh-Hant".split()))
OWN = dict(zip(LOCALES, "English,Français,Deutsch,Español,Português,Русский,한국어,简体中文,繁體中文".split(",")))
GESTURES = "greet present toast thanks battle victory farewell".split()
LOCALE = ("enUS", "frFR")


def values(side):
    root = ("", "../")[side]
    mine = json.loads((HERE / f"samples/{LOCALE[side]}.json").read_text())
    number = lambda n: f"{n:,}".replace(",", (",", "\u202f")[side])
    out = {
        "lang": ("en", "fr")[side], "root": root, "url": URL + ("", "fr/")[side], "site": URL, "actors": json.dumps(ACTORS, separators=(",", ":")),
        "locales": "".join(f'<option value="{c}" lang="{TAG[c]}"{" selected" if c == LOCALE[side] else ""}>{OWN[c]}</option>' for c in LOCALES),
        "tones": "".join(f'<button type="button" data-tone="{t}" aria-pressed="{str(t == "noble").lower()}">{n}</button>' for t, n in mine["tones"].items()),
        "gestures": "".join(f'<li><button type="button" class="slot" data-gesture="{g}"><img src="{root}assets/icon-{g}.webp" alt="" width="64" height="64"><span>{mine["gestures"][g]}</span></button></li>' for g in GESTURES),
        "met": mine["pages"]["noble"]["met"][0],
    }
    out.update({k: number(v) if isinstance(v, int) else v for k, v in STATS.items()})
    return out


def actor(root):
    def one(m):
        pose, side = m[1], m[2]
        a = ACTORS[pose]
        return (f'<div class="actor {side}" data-actor="{pose.split("-")[0]}" aria-hidden="true"><img src="{root}assets/actors/still-{pose}.webp" alt="" width="{a["w"]}" height="{a["h"]}" '
                f'style="--x:{a["x"]};--y:{a["y"]};--w:{a["w"]};--h:{a["h"]}"></div>')
    return one


def check(path, page):
    ids = set(re.findall(r' id="([^"]+)"', page))
    refs = re.findall(r'(?:href|src)="([^"]+)"', page) + re.findall(r'srcset="([^" ]+)"', page)
    refs += [r for r in re.findall(r"url\(([^)]+)\)", page) if "${" not in r]  # the script writes its own
    for ref in refs:
        if ref.startswith("#"):
            if ref[1:] not in ids:
                sys.exit(f"{path}: no {ref}")
        elif not re.match(r"[a-z]+:", ref):
            target = (path.parent / ref).resolve()
            if not (target / "index.html" if target.is_dir() else target).exists() and target != HERE / "fr":
                sys.exit(f"{path}: {ref} does not exist")
    left = re.search(r"\{\{[^{}]+\}\}|\[\[[^\]]*\|\|", page)
    if left:
        sys.exit(f"{path}: {left[0]} left")


for pose in ACTORS:
    assert (HERE / f"assets/actors/{pose}.webp").exists(), pose
for side, name in enumerate(("index.html", "fr/index.html")):
    page = (HERE / "src/page.html").read_text()
    page = page.replace("{{css}}", (HERE / "src/site.css").read_text()).replace("{{js}}", (HERE / "src/site.js").read_text())
    page = re.sub(r"\[\[(.*?)\|\|(.*?)\]\]", lambda m: m[side + 1], page, flags=re.S)
    page = re.sub(r"\{\{actor:([\w-]+):([\w ]+)\}\}", actor(("", "../")[side]), page)
    for key, value in values(side).items():
        page = page.replace("{{" + key + "}}", value)
    path = HERE / name
    path.parent.mkdir(exist_ok=True)
    path.write_text(page)
    check(path, page)
print("2 pages")
