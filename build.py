#!/usr/bin/env python3
"""Builds index.html (English) and fr/index.html (French) from src/: python3 build.py [FONTS]

In src/page.html and src/site.js, [[English||French]] keeps one side; {{name}} is a value of values(); {{actor:name-pose:side}} is somebody
standing in the scene, still until the script moves them. {{line:tone:gesture:n}} and {{reply:gesture:n}} are lines the addon drew (samples/). CSS and JS are inlined.
{{f:words}} draws words that never change with the letters of the game, Friz Quadrata; {{m:words}} with Morpheus. These fonts belong to others
and are not published: only the outlines of the words shown are, kept in src/letters.json. A new word needs FONTS, a folder with
friz.ttf and morpheus.ttf (files 615960 and 615962 of the client), and fontTools.
Fails on a placeholder left, a file or an anchor that does not exist.
"""
import html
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
SOLO = "rest look tend think".split()
LOCALE = ("enUS", "frFR")


def tied(text):
    """No line begins with a sign, in French."""
    return re.sub(" (?=[»:;!?])", "\u00a0", text).replace("« ", "«\u00a0")


def values(side):
    root = ("", "../")[side]
    mine = json.loads((HERE / f"samples/{LOCALE[side]}.json").read_text())
    out = {
        "lang": ("en", "fr")[side], "root": root, "url": URL + ("", "fr/")[side], "site": URL, "actors": json.dumps(ACTORS, separators=(",", ":")),
        "locales": "".join(f'<option value="{c}" lang="{TAG[c]}"{" selected" if c == LOCALE[side] else ""}>{OWN[c]}</option>' for c in LOCALES),
        "tones": "".join(f'<button type="button" class="bronze" data-tone="{t}" aria-pressed="{str(t == "noble").lower()}">{{{{f:{n}}}}}</button>' for t, n in mine["tones"].items()),
        "gestures": "".join(f'<li><button type="button" class="slot" data-gesture="{g}"><i><img src="{root}assets/icon-{g}.webp" alt="" width="64" height="64" loading="lazy"></i><span>{{{{f:{mine["gestures"][g]}}}}}</span></button></li>' for g in GESTURES),
        "solo": "".join(f'<button type="button" class="bronze" data-solo="{g}">{{{{f:{mine["gestures"][g]}}}}}</button>' for g in SOLO),
        "travel": tied(mine["pages"]["noble"]["travel"][0]), "release": STATS["release"],
    }
    out.update({f"line:{t}:{g}:{i}": tied(html.escape(line[0], quote=False)) for t, gestures in mine["lines"].items() for g, lines in gestures.items() for i, line in enumerate(lines)})
    out.update({f"reply:{g}:{i}": tied(html.escape(line[0], quote=False)) for g, lines in mine["replies"].items() for i, line in enumerate(lines)})
    return out


def actor(root):
    def one(m):
        pose, side = m[1], m[2]
        a = ACTORS[pose]
        return (f'<div class="actor {side}" data-actor="{pose.split("-")[0]}" aria-hidden="true"><img src="{root}assets/actors/still-{pose}.webp" alt="" width="{a["w"]}" height="{a["h"]}" '
                f'style="--x:{a["x"]};--y:{a["y"]};--w:{a["w"]};--h:{a["h"]}"></div>')
    return one


LETTERS = HERE / "src/letters.json"
drawn = json.loads(LETTERS.read_text()) if LETTERS.exists() else {}
fonts, shown = {}, {}


def outline(font, word):
    """[advance, SVG path] of a word, in thousandths of the size."""
    key = f"{font}:{word}"
    if key not in drawn:
        if len(sys.argv) < 2:
            sys.exit(f"the word {word!r} has not been drawn yet: python3 build.py FONTS")
        from fontTools.pens.svgPathPen import SVGPathPen
        from fontTools.pens.transformPen import TransformPen
        from fontTools.ttLib import TTFont

        t = fonts.setdefault(font, TTFont(Path(sys.argv[1]) / {"f": "friz.ttf", "m": "morpheus.ttf"}[font]))
        k, glyphs, names = 1000 / t["head"].unitsPerEm, t.getGlyphSet(), [t.getBestCmap()[ord(c)] for c in word]
        kern = t["kern"].kernTables[0].kernTable if "kern" in t else {}
        pen, x = SVGPathPen(glyphs, ntos=lambda n: str(round(n))), 0
        for i, name in enumerate(names):
            x += kern.get((names[i - 1], name), 0) if i else 0
            glyphs[name].draw(TransformPen(pen, (k, 0, 0, -k, x * k, 0)))
            x += glyphs[name].width
        drawn[key] = [round(x * k), pen.getCommands()]
    shown[key] = drawn[key]
    return drawn[key]


def letters(m):
    words = html.unescape(m[2]).replace("'", "\u2019")
    out = " ".join(f'<svg viewBox="0 -950 {w} 1250" style="width:{w / 1000:.3f}em"><path d="{d}"/></svg>' for w, d in (outline(m[1], word) for word in words.split()))
    return f'<span class="lt" aria-hidden="true">{out}</span><span class="sr-only">{html.escape(words, quote=False)}</span>'


def check(path, page):
    ids = set(re.findall(r' id="([^"]+)"', page))
    refs = re.findall(r'(?:href|src)="([^"]+)"', page) + re.findall(r'srcset="([^" ]+)"', page)
    refs += [r for r in re.findall(r"url\(([^)]+)\)", page) if '"' not in r]  # the script writes its own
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
    page = re.sub(r"\[\[(.*?)\|\|(.*?)\]\]", lambda m: tied(m[2]) if side else m[1], page, flags=re.S)
    page = re.sub(r"\{\{actor:([\w-]+):([\w ]+)\}\}", actor(("", "../")[side]), page)
    for key, value in values(side).items():
        page = page.replace("{{" + key + "}}", value)
    page = re.sub(r"\{\{([fm]):([^{}]+)\}\}", letters, page)
    path = HERE / name
    path.parent.mkdir(exist_ok=True)
    path.write_text(page)
    check(path, page)
LETTERS.write_text(json.dumps(shown, ensure_ascii=False, sort_keys=True, separators=(",", ":")))
print("2 pages")
