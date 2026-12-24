#!/usr/bin/env python3
"""What a new build of the client changes for the addon. Reads the tables brought by fetch.py.

    python3 dev/update/report.py <build>            the report
    python3 dev/update/report.py <build> --titles   also the names of what is new (asks the tooltips, slower)
    python3 dev/update/report.py <build> --blank    the quests that had no readable text, and now have one (some 5 minutes)
    python3 dev/update/report.py <build> --fix      writes the places the client has renamed into the packs
    python3 dev/update/report.py <build> --accept   once all is dealt with: known.json takes in this build

known.json: the build, and the ids already looked at. For quests, what became of them: STORY (told), TOLD (by an older fact), STEP
of a story, SAME as another, PLACE (says something of a place), NO (nothing to tell), BLANK (known by its number only: to be looked at again).
"""
import hashlib
import json
import re
import sys

import client

TEXT = r'"((?:[^"\\]|\\.)*)"'  # a Lua string
SPOT = re.compile(r"^\[(\d+)\] = \{ name = " + TEXT + r"(?:, region = " + TEXT + ")?", re.M)
RENAMED = re.compile(r"^    \[(\d+)\] = \{ " + TEXT + r"(?:, " + TEXT + r")? \},$", re.M)


def ids(build, name):
    return {int(row["ID"]) for row in client.table(build, name)}


def holidays(build):
    """One print per feast: what changes when Blizzard moves it."""
    prints = {}
    for row in client.table(build, "Holidays"):
        prints[row["ID"]] = hashlib.sha1(json.dumps([row.get(k) for k in sorted(row) if k.startswith(("Date", "Duration", "Region", "Looping"))]).encode()).hexdigest()[:10]
    return prints


def quests_told():
    """Quest id -> the facts that rest on it."""
    told = {}
    for name in ("Catalog.lua", "Deeds.lua"):
        for line in (client.ADDON / name).read_text(encoding="utf-8").splitlines():
            fact = re.match(r'(?:deed|calling|trade)\("(\w+)", (?:"([\d ]+)"|(\d+))', line)
            if fact:
                for quest in (fact[2] or fact[3]).split():
                    told.setdefault(int(quest), []).append(fact[1])
            for quest in re.findall(r"quest = (\d+)", line):
                told.setdefault(int(quest), []).append(line.strip()[:40])
    return told


def places(build, locale):
    """Area id -> (name, name of its region), as the client writes them."""
    rows = {int(row["ID"]): row for row in client.table(build, "AreaTable", locale)}

    def region(area):
        for _ in range(9):
            parent = int(rows[area]["ParentAreaID"])
            if parent not in rows:
                break
            area = parent
        return rows[area]["AreaName_lang"]

    return {area: (row["AreaName_lang"], region(area)) for area, row in rows.items()}


def renamed(build, fix):
    changes = []
    for locale in client.LOCALES:
        mexican = locale == "esMX"
        path = client.ADDON / "Languages" / locale / ("SpotNames.lua" if mexican else "Spots.lua")
        text, names = path.read_text(encoding="utf-8"), places(build, locale)

        def check(match):
            area, name, region = int(match[1]), match[2], match[3]
            if area not in names:
                changes.append(f"{locale} {area} {name}: gone from the client")
                return match[0]
            now, land = names[area]
            line = match[0]
            for old, new in ((name, client.lua(now)), (region, client.lua(land))):
                if old and old != new:
                    changes.append(f"{locale} {area}: {old} -> {new}")
                    line = line.replace(f'"{old}"', f'"{new}"', 1)
            return line

        new = (RENAMED if mexican else SPOT).sub(check, text)
        if fix and new != text:
            path.write_text(new, encoding="utf-8")
    return changes


def asked(quest):
    path = client.CACHE / "tooltips" / f"quest-{quest}-enUS.json"
    return path.exists() and path.read_text(encoding="utf-8") != "{}"


def show(title, lines, most=400):
    print(f"\n## {title}: {len(lines)}\n")
    for line in lines[:most]:
        print("-", line)
    if len(lines) > most:
        print(f"- ... and {len(lines) - most} more")


def main():
    if len(sys.argv) < 2 or sys.argv[1].startswith("-"):
        sys.exit(__doc__)
    build, options, known = sys.argv[1], set(sys.argv[2:]), client.known()
    now = {name: ids(build, table) for name, table in
           dict(quests="QuestV2", areas="AreaTable", factions="Faction", achievements="Achievement", maps="UiMap").items()}
    feasts = holidays(build)
    if "--accept" in options:
        for name in ("areas", "factions", "achievements", "maps"):
            known[name] = sorted(now[name])
        # A quest that became a fact is told; the others new ones were read, and left.
        told = quests_told()
        for quest in now["quests"]:
            known["quests"].setdefault(str(quest), "STORY" if quest in told else "NO")
        blank = [quest for quest, verdict in known["quests"].items() if verdict == "BLANK"]
        for quest in blank:
            if asked(quest):  # --blank found a text: read since
                known["quests"][quest] = "STORY" if int(quest) in told else "NO"
        known["build"], known["feasts"] = build, feasts
        client.KNOWN.write_text(json.dumps(known, sort_keys=True, separators=(",", ":")).replace("},", "},\n").replace("],", "],\n") + "\n", encoding="utf-8")
        return print("known.json: up to", build)

    print(f"# Forever {build}, against {known['build']}")

    def new(name, kind=None):
        fresh = sorted(now[name] - {int(i) for i in known[name]})
        if kind and "--titles" in options:
            return [f"{i} {tip.get('name', '(unknown to the tooltips)')}" for i, tip in zip(fresh, client.tooltips([(kind, i) for i in fresh]))]
        return [str(i) for i in fresh]

    show("New quests to read (see dev/UPDATING.md)", new("quests", "quest"))
    if "--blank" in options:
        blank = sorted(int(quest) for quest, verdict in known["quests"].items() if verdict == "BLANK")
        tips = client.tooltips([("quest", quest, "enUS", True) for quest in blank])
        show(f"Quests that have a text at last, out of {len(blank)}", [f"{quest} {tip['name']}" for quest, tip in zip(blank, tips) if tip.get("name")])
    told = quests_told()
    show("Facts whose quest is gone", [f"{q}: {', '.join(told[q])}" for q in sorted(set(told) - now["quests"])])
    names = places(build, "enUS")
    show("New places", [f"{i} {names[int(i)][0]} ({names[int(i)][1]})" for i in new("areas")])
    show("Places renamed" + (" and written" if "--fix" in options else " (--fix writes them)"), renamed(build, "--fix" in options))
    faction = {row["ID"]: row["Name_lang"] for row in client.table(build, "Faction")}
    show("New factions", [f"{i} {faction[i]}" for i in new("factions")])
    title = {row["ID"]: row["Title_lang"] for row in client.table(build, "Achievement")}
    show("New statistics and achievements", [f"{i} {title[i]}" for i in new("achievements")])
    zone = {row["ID"]: row["Name_lang"] for row in client.table(build, "UiMap")}
    show("New maps", [f"{i} {zone[i]}" for i in new("maps")])
    feast = {row["ID"]: row["Name_lang"] for row in client.table(build, "HolidayNames")}
    of = {row["ID"]: feast.get(row["HolidayNameID"], "?") for row in client.table(build, "Holidays")}
    show("Feasts moved or new (FEASTS in World.lua)", [f"{i} {of[i]}" for i in feasts if known["feasts"].get(i) != feasts[i]])
    print("\nThen: python3 -I dev/gen_emote_texts.py", client.folder(build))


if __name__ == "__main__":
    main()
