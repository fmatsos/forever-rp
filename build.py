#!/usr/bin/env python3
"""Builds index.html (English) and fr/index.html (French) from src/: python3 build.py

In src/page.html, [[English||French]] keeps one side; {{name}} is a value of values() below. CSS and JS are inlined.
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
LOCALES = "enUS frFR deDE esES ptBR ruRU koKR zhCN zhTW".split()
TAG = dict(zip(LOCALES, "en fr de es pt-BR ru ko zh-Hans zh-Hant".split()))
OWN = dict(zip(LOCALES, "English,Français,Deutsch,Español,Português,Русский,한국어,简体中文,繁體中文".split(",")))
LANDS = "road hall world barrow isle jungle dalaran coast".split()


def emote(data, tone, gesture, n):
    gap = "" if any("\u4e00" <= c <= "\u9fff" for c in data["me"]) else " "
    return html.escape(data["me"] + gap + data["lines"][tone][gesture][n], quote=False)


def values(side):
    data = {code: json.loads((HERE / f"samples/{code}.json").read_text()) for code in LOCALES}
    mine = data[("enUS", "frFR")[side]]
    number = lambda n: f"{n:,}".replace(",", (",", "\u202f")[side])
    first = [("enUS", "noble", "greet", 1), ("frFR", "jovial", "victory", 0), ("deDE", "rough", "toast", 0), ("esES", "mysterious", "farewell", 0),
             ("ptBR", "jovial", "friend", 0), ("ruRU", "noble", "present", 0), ("koKR", "rough", "greet", 0), ("zhCN", "mysterious", "toast", 0), ("zhTW", "jovial", "thanks", 0)]
    first.sort(key=lambda row: row[0] == ("enUS", "frFR")[side])
    out = {
        "lang": ("en", "fr")[side], "root": ("", "../")[side], "url": URL + ("", "fr/")[side], "site": URL,
        "chat": "\n".join(f'<li lang="{TAG[c]}">{emote(data[c], *rest)}</li>' for c, *rest in first),
        "locales": "".join(f'<option value="{c}" lang="{TAG[c]}"{" selected" if c == ("enUS", "frFR")[side] else ""}>{OWN[c]}</option>' for c in LOCALES),
        "tones": "".join(f'<button type="button" data-tone="{t}" aria-pressed="{str(t == "noble").lower()}">{n}</button>' for t, n in mine["tones"].items()),
        "gestures": "".join(f'<li><button type="button" class="slot" data-gesture="{g}"><img src="{("", "../")[side]}assets/icon-{g}.webp" alt="" width="64" height="64"><span class="sr-only">{mine["gestures"][g]}</span></button></li>'
                            for g in "present greet friend toast battle victory thanks farewell npc rest look tend think".split()),
        "lands": "".join(f'<div class="land" data-land="{n}"></div>' for n in LANDS[1:]),
        "pages": "".join(f"<p>{html.escape(mine['pages']['noble'][k][0], quote=False)}</p>" for k in ("travel", "met", "death")),
    }
    out.update({k: number(v) if isinstance(v, int) else v for k, v in STATS.items()})
    return out


def check(path, page):
    ids = set(re.findall(r' id="([^"]+)"', page))
    refs = re.findall(r'(?:href|src)="([^"]+)"', page) + [u.split()[0] for s in re.findall(r'srcset="([^"]+)"', page) for u in s.split(",")]
    refs += [r for r in re.findall(r"url\(([^)]+)\)", page) if "${" not in r]  # the script writes its own
    for ref in refs:
        if ref.startswith("#"):
            if ref[1:] not in ids:
                sys.exit(f"{path}: no {ref}")
        elif not re.match(r"[a-z]+:", ref):
            target = (path.parent / ref).resolve()
            if not (target / "index.html" if target.is_dir() else target).exists() and target != HERE / "fr":
                sys.exit(f"{path}: {ref} does not exist")
    left = re.search(r"\{\{\w+\}\}|\[\[|\|\|\s*\w+[^&(;]*\]\]", page)
    if left:
        sys.exit(f"{path}: {left[0]} left")


for side, name in enumerate(("index.html", "fr/index.html")):
    page = (HERE / "src/page.html").read_text()
    page = re.sub(r"\[\[(.*?)\|\|(.*?)\]\]", lambda m: m[side + 1], page, flags=re.S)
    page = page.replace("{{css}}", (HERE / "src/site.css").read_text()).replace("{{js}}", (HERE / "src/site.js").read_text())
    for key, value in values(side).items():
        page = page.replace("{{" + key + "}}", value)
    path = HERE / name
    path.parent.mkdir(exist_ok=True)
    path.write_text(page)
    check(path, page)
print("2 pages")
