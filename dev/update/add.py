#!/usr/bin/env python3
"""Puts new texts into the packs, once written and read again (dev/UPDATING.md).

    python3 dev/update/add.py deeds|people|spots|books <folder> [build]

<folder> has one <locale>.tsv per language (all nine), tab-separated, no header:
    deeds    id, text, matter
    people   creature id, then 2 texts (rough, polite) or 4 (rough, noble, mysterious, jovial)
    spots    area id, then 2 or 4 texts; the name and the region come from the tables of <build>
    books    object id, then 2 or 4 texts; the title comes from the client's tooltips
and for deeds, facts.tsv: id, quest ids separated by spaces (each alone proves the whole sentence), renown 1 to 4, good, law (0 when none).
Nothing is written unless every language has every id. Then: the tests, and report.py --accept.
"""
import re
import sys
from pathlib import Path

import client
import report


def rows(path):
    return [line.split("\t") for line in path.read_text(encoding="utf-8").splitlines() if line.strip()]


def quoted(text):
    return f'"{client.lua(text)}"'


def insert(path, before, lines):
    """Before the last line that is exactly this."""
    text = path.read_text(encoding="utf-8")
    at = text.rindex("\n" + before) + 1
    path.write_text(text[:at] + "".join(line + "\n" for line in lines) + text[at:], encoding="utf-8")


def next_edition():
    used = [int(n) for name in ("Deeds.lua", "Gear.lua") for n in re.findall(r"\bedition = (\d+)", (client.ADDON / name).read_text(encoding="utf-8"))]
    return max(used) + 1


def add_deeds(folder, texts):
    lines = [f"\nedition = {next_edition()}"]  # what a character did long ago gets no date and no draft (Engine.lua)
    for fact, quests, renown, good, law in rows(folder / "facts.tsv"):
        axes = ", ".join(f"{name} = {value}" for name, value in (("good", good), ("law", law)) if value != "0")
        proof = quests if quests.isdigit() else quoted(quests)
        lines.append(f"deed({quoted(fact)}, {proof}, {renown}" + (f", {{ axes = {{ {axes} }} }})" if axes else ")"))
    path = client.ADDON / "Deeds.lua"
    path.write_text(path.read_text(encoding="utf-8").rstrip("\n") + "\n" + "\n".join(lines) + "\n", encoding="utf-8")
    for locale, own in texts.items():
        insert(client.ADDON / "Languages" / locale / "Deeds.lua", "FRP.addLanguage(", [f"deed({', '.join(map(quoted, row))})" for row in own] + [""])


def add_table(kind, texts, build):
    for locale, own in texts.items():
        names = report.places(build, locale) if kind == "spots" else None
        twice = {}
        for name, region in names.values() if names else ():
            twice.setdefault(name, set()).add(region)
        lines = []
        for thing, *said in own:
            head = ""
            if kind == "spots":
                name, region = names[int(thing)]
                head = f"name = {quoted(name)}, " + (f"region = {quoted(region)}, " if len(twice[name]) > 1 else "")
            elif kind == "books":
                head = f"name = {quoted(client.tooltip('object', thing, locale)['name'].strip('[]'))}, "
            lines.append(f"[{thing}] = {{ {head}{', '.join(map(quoted, said))} }},")
        end = "} })" if kind == "books" else "}"
        insert(client.ADDON / "Languages" / locale / (kind.capitalize() + ".lua"), end, lines)


def main():
    if len(sys.argv) < 3 or sys.argv[1] not in ("deeds", "people", "spots", "books") or (sys.argv[1] == "spots" and len(sys.argv) < 4):
        sys.exit(__doc__)
    kind, folder = sys.argv[1], Path(sys.argv[2])
    texts = {locale: rows(folder / f"{locale}.tsv") for locale in client.PACKS}
    wanted = {row[0] for row in (rows(folder / "facts.tsv") if kind == "deeds" else texts["enUS"])}
    for locale, own in texts.items():
        got = [row[0] for row in own]
        sizes = {3} if kind == "deeds" else {3, 5}
        if set(got) != wanted or len(got) != len(wanted) or any(len(row) not in sizes for row in own):
            sys.exit(f"{locale}: every id once, with all its texts, is wanted; nothing was written")
    if kind == "deeds":
        add_deeds(folder, texts)
    else:
        add_table(kind, texts, sys.argv[3] if len(sys.argv) > 3 else None)
    print(f"{len(wanted)} {kind} in {len(texts)} languages. Now the tests: cd dev && npm test")


if __name__ == "__main__":
    main()
