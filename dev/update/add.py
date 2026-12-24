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
    return [line.split("\t") for line in path.read_text(encoding="utf-8-sig").splitlines() if line.strip()]


def quoted(text):
    return f'"{client.lua(text)}"'


def inserted(path, before, lines):
    """(path, its text with these lines before the last one that begins so)."""
    text = path.read_text(encoding="utf-8")
    at = text.rindex("\n" + before) + 1
    return path, text[:at] + "".join(line + "\n" for line in lines) + text[at:]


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
    yield path, path.read_text(encoding="utf-8").rstrip("\n") + "\n" + "\n".join(lines) + "\n"
    for locale, own in texts.items():
        yield inserted(client.ADDON / "Languages" / locale / "Deeds.lua", "FRP.addLanguage(", [f"deed({', '.join(map(quoted, row))})" for row in own] + [""])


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
        yield inserted(client.ADDON / "Languages" / locale / (kind.capitalize() + ".lua"), end, lines)
    if kind == "spots":  # Mexican players read the texts of esES, by their own names
        spain, mexico, lines = report.places(build, "esES"), report.places(build, "esMX"), []
        for thing, *_ in texts["esES"]:
            if spain[int(thing)] != mexico[int(thing)]:
                lines.append(f"    [{thing}] = {{ {', '.join(map(quoted, mexico[int(thing)]))} }},")
        yield inserted(client.ADDON / "Languages" / "esMX" / "SpotNames.lua", "} })", lines)


def already(kind):
    """The ids the packs have."""
    name = "Deeds.lua" if kind == "deeds" else kind.capitalize() + ".lua"
    text = (client.ADDON / "Languages" / "enUS" / name).read_text(encoding="utf-8")
    if kind == "deeds":
        text += (client.ADDON / "Languages" / "enUS" / "Legend.lua").read_text(encoding="utf-8")
        return set(re.findall(r'^(?:deed|tell|more)\("(\w+)"', text, re.M)) | set(re.findall(r"^\s+(\w+) = \{ text", text, re.M))
    return set(re.findall(r"^\[(\d+)\] = ", text, re.M))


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
    if wanted & already(kind):
        sys.exit("already in the packs, nothing was written: " + " ".join(sorted(wanted & already(kind))))
    # Everything is made before anything is written: a missing name stops it all.
    files = list(add_deeds(folder, texts) if kind == "deeds" else add_table(kind, texts, sys.argv[3] if len(sys.argv) > 3 else None))
    for path, text in files:
        client.write(path, text)
    print(f"{len(wanted)} {kind} in {len(texts)} languages. Now the tests: cd dev && npm test")


if __name__ == "__main__":
    main()
