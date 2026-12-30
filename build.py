#!/usr/bin/env python3
"""Builds index.html (English) and fr/index.html (French) from src/: python3 build.py [FONTS]

In src/page.html and src/site.js, [[English||French]] keeps one side; {{name}} is a value of values(); {{place:name}} is a place of the game behind its
part, wide and tall (tools/world). {{line:tone:gesture:n}} is a line the addon drew (samples/). CSS and JS are inlined.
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
POSES = json.loads((HERE / "src/poses.json").read_text())
LOCALES = "enUS frFR deDE esES ptBR ruRU koKR zhCN zhTW".split()
TAG = dict(zip(LOCALES, "en fr de es pt-BR ru ko zh-Hans zh-Hant".split()))
OWN = dict(zip(LOCALES, "English,Français,Deutsch,Español,Português,Русский,한국어,简体中文,繁體中文".split(",")))
CLIPS = json.loads((HERE / "tools/world/clips.json").read_text())  # who moves where, on large screens
GESTURES = "greet present friend toast thanks battle victory farewell".split()
SOLO = "rest look tend think".split()
LOCALE = ("enUS", "frFR")


CUT = re.compile(r'^([^,:«"]+), ([^:«"]+?) ?: ([«"].+)$')


def tied(text):
    """No line begins with a sign, in French."""
    return re.sub(" (?=[»:;!?])", "\u00a0", text).replace("« ", "«\u00a0")


def values(side):
    root = ("", "../")[side]
    number = lambda n: f"{n:,}".replace(",", (",", "\u202f")[side])
    mine = json.loads((HERE / f"samples/{LOCALE[side]}.json").read_text())
    out = {
        "lang": ("en", "fr")[side], "root": root, "url": URL + ("", "fr/")[side], "site": URL, "poses": json.dumps(POSES, separators=(",", ":")), "inn": json.dumps({who: CLIPS[f"inn-{who}-stand"]["box"] for who in ("borin", "brenna")}),
        "locales": "".join(f'<option value="{c}" lang="{TAG[c]}"{" selected" if c == LOCALE[side] else ""}>{OWN[c]}</option>' for c in LOCALES),
        "tones": "".join(f'<option value="{t}">{n}</option>' for t, n in mine["tones"].items()),
        "gestures": "".join(f'<li><button type="button" class="slot" data-gesture="{g}"><i><img src="{root}assets/icon-{g}.webp" alt="" width="64" height="64" loading="lazy"></i><span>{{{{f:{mine["gestures"][g]}}}}}</span></button></li>' for g in GESTURES),
        "solo": "".join(f'<button type="button" class="bronze" data-solo="{g}">{{{{f:{mine["gestures"][g]}}}}}</button>' for g in SOLO),
        "travel": tied(mine["pages"]["noble"]["travel"][0]), "release": STATS["release"], "lines": number(STATS["lines"][LOCALE[side]]), **{k: number(STATS[k]) for k in ("drawn", "facts", "people", "places", "gear", "books")},
    }
    act, manner, words = CUT.match(mine["lines"]["noble"]["present"][12][0]).groups()  # one line that has the three pieces
    out.update({"cut:0": "Borin " + act, "cut:1": manner, "cut:2": tied(words)})
    said = [line[0] for tone in mine["lines"].values() for g in GESTURES for line in tone[g] if len(line[0]) > 40]
    out["wall"] = "".join("<p>" + "".join(f"<span>Borin {html.escape(tied(line), quote=False)}</span>" for line in said[i::37][:12]) + "</p>" for i in range(7))
    out.update({f"line:{t}:{g}:{i}": tied(html.escape(line[0], quote=False)) for t, gestures in mine["lines"].items() for g, lines in gestures.items() for i, line in enumerate(lines)})
    out.update({f"reply:{g}:{i}": tied(html.escape(line[0], quote=False)) for g, lines in mine["replies"].items() for i, line in enumerate(lines)})
    return out


def pose(root, name):
    p = POSES[name]
    return f'<img class="pose" data-who="{name.split("-")[0]}" src="{root}assets/pose-{name}.webp" alt="" width="{p["px"]}" height="{p["py"]}" loading="lazy" style="left:{p["x"]}%;top:{p["y"]}%;width:{p["w"]}%;height:{p["h"]}%">'


def box(c):
    return 'style="left:{}%;top:{}%;width:{}%;height:{}%"'.format(*c["box"])


def place(root):
    def one(m):
        name = m[1]
        people = pose(root, "borin-stand") + pose(root, "brenna-stand") if name == "tavern" else ""  # the others stand in the picture
        for clip, c in CLIPS.items():
            if c["scene"] == name and (not clip.startswith("inn") or clip.endswith("stand")):
                people += f'<video class="film" data-film="{clip}" {box(c)} muted loop playsinline preload="none" tabindex="-1"></video>'
        hurry = 'fetchpriority="high"' if name == "road" else 'loading="lazy"'
        upright = 'media="(max-aspect-ratio: 3/4)"'
        return (f'<div class="view" aria-hidden="true"><div class="world"><picture><source {upright} type="image/avif" srcset="{root}assets/tall-{name}.avif"><source {upright} srcset="{root}assets/tall-{name}.webp">'
                f'<source media="(min-width: 2000px)" type="image/avif" srcset="{root}assets/place-{name}-big.avif"><source type="image/avif" srcset="{root}assets/place-{name}.avif"><img src="{root}assets/place-{name}.webp" alt="" width="1920" height="960" {hurry}></picture>' + (f'<div class="map">{people}</div>' if people else "") + '</div></div>')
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


for name in CLIPS:
    assert (HERE / f"assets/{name}.webm").exists(), name
for name in POSES:
    assert (HERE / f"assets/pose-{name}.webp").exists(), name
for side, name in enumerate(("index.html", "fr/index.html")):
    page = (HERE / "src/page.html").read_text()
    page = page.replace("{{css}}", (HERE / "src/site.css").read_text()).replace("{{js}}", (HERE / "src/site.js").read_text())
    page = re.sub(r"\[\[(.*?)\|\|(.*?)\]\]", lambda m: tied(m[2]) if side else m[1], page, flags=re.S)
    page = re.sub(r"\{\{place:(\w+)\}\}", place(("", "../")[side]), page)
    for key, value in values(side).items():
        page = page.replace("{{" + key + "}}", value)
    page = re.sub(r"\{\{([fm]):([^{}]+)\}\}", letters, page)
    path = HERE / name
    path.parent.mkdir(exist_ok=True)
    path.write_text(page)
    check(path, page)
LETTERS.write_text(json.dumps(shown, ensure_ascii=False, sort_keys=True, separators=(",", ":")))
print("2 pages")
