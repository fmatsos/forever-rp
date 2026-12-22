#!/usr/bin/env python3
"""How each people speaks in one language of the game: reads what its NPCs say, to write that language's Voices.lua.

Joins the NPC texts of an AzerothCore database (sayings, gossip, quests, with their translations) to the race of the
model the NPC wears (client tables, wago.tools). Prints, by race: figures (sentence length, exclamations, questions),
the words it uses more than the others, how it opens and closes, and sentences drawn at random. To be read, not copied:
the texts are Blizzard's and stay out of this repository.

    python3 -I npc_voices.py fetch DIR             (about 160 MB)
    python3 -I npc_voices.py frFR DIR [Race...]    (locales: deDE esES esMX frFR koKR ruRU zhCN zhTW, enUS)

The skyborne, new in Forever, have no NPC there.
"""
import csv
import math
import random
import re
import sys
import urllib.request
from collections import Counter, defaultdict
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

SQL = "https://raw.githubusercontent.com/azerothcore/azerothcore-wotlk/master/data/sql/base/db_world/%s.sql"
DB2 = "https://wago.tools/db2/%s/csv?product=wowf"
TABLES = ["broadcast_text", "broadcast_text_locale", "creature_text", "npc_text", "gossip_menu", "creature_template",
          "creature_template_model", "creature_queststarter", "creature_questender", "quest_template",
          "quest_template_locale", "quest_offer_reward", "quest_offer_reward_locale", "quest_request_items",
          "quest_request_items_locale"]
CLIENT = ["CreatureDisplayInfo", "CreatureDisplayInfoExtra"]
RACES = {"1": "Human", "2": "Orc", "3": "Dwarf", "4": "NightElf", "5": "Scourge", "6": "Tauren", "7": "Gnome", "8": "Troll"}
FIELD = re.compile(r"'((?:[^'\\]|\\.|'')*)'|([^,()']+)", re.S)


def fetch(folder):
    folder.mkdir(parents=True, exist_ok=True)

    def one(job):
        url, name = job
        request = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0"})
        with urllib.request.urlopen(request, timeout=300) as answer:
            (folder / name).write_bytes(answer.read())
        print(name)
    with ThreadPoolExecutor(5) as pool:
        list(pool.map(one, [(SQL % t, t + ".sql") for t in TABLES] + [(DB2 % t, t + ".csv") for t in CLIENT]))


def rows(path, locale=None):
    for line in open(path, encoding="utf-8", errors="replace"):
        if line.startswith("(") and (not locale or "'%s'" % locale in line):
            yield [m.group(2) if m.group(1) is None else re.sub(r"\\(.)", r"\1", m.group(1).replace("''", "'").replace("\\n", " "))
                   for m in FIELD.finditer(line[1:line.rfind(")")])]


def clean(text):
    text = re.sub(r"\$[Bb]|<[^>]*>", " ", text).replace("’", "'").replace("...", "…")
    return re.sub(r"\s+", " ", text).strip()


def corpus(folder, locale):
    """race -> set of texts"""
    table = lambda name: folder / (name + ".sql")
    english = locale == "enUS"

    def translated(name, column):  # id -> text; the English tables have no locale column
        return {r[0]: r[column + (0 if english else 1)] for r in
                (rows(table(name)) if english else rows(table(name + "_locale"), locale))}
    extra = {r["ID"]: r["DisplayRaceID"] for r in csv.DictReader(open(folder / "CreatureDisplayInfoExtra.csv"))}
    display = {r["ID"]: extra.get(r["ExtendedDisplayInfoID"]) for r in csv.DictReader(open(folder / "CreatureDisplayInfo.csv"))}
    race = {}
    for r in rows(table("creature_template_model")):
        if display.get(r[2]) in RACES:
            race.setdefault(r[0], RACES[display[r[2]]])
    if english:
        said = {r[0]: r[2] or r[3] for r in rows(table("broadcast_text"))}
    else:
        said = {r[0]: r[2] or r[3] for r in rows(table("broadcast_text_locale"), locale)}
    gossip = {r[0]: [r[i] for i in range(3, len(r) - 1, 11) if r[i] != "0"] for r in rows(table("npc_text"))}
    menus = defaultdict(list)
    for r in rows(table("gossip_menu")):
        menus[r[0]].append(r[1])
    texts = defaultdict(set)

    def add(npc, text):
        if npc in race and text and len(clean(text)) > 1:
            texts[race[npc]].add(clean(text))
    for r in rows(table("creature_template")):
        for menu in menus.get(r[9], []):
            for text in gossip.get(menu, []):
                add(r[0], said.get(text))
    for r in rows(table("creature_text")):
        add(r[0], said.get(r[10]))
    if not english:  # the English quest tables have another layout: the sayings and the gossip are enough
        given, taken = translated("quest_template", 2), [translated("quest_offer_reward", 1), translated("quest_request_items", 1)]
        for r in rows(table("creature_queststarter")):
            add(r[0], given.get(r[1]))
        for r in rows(table("creature_questender")):
            for answers in taken:
                add(r[0], answers.get(r[1]))
    return texts


def sentences(text):
    return [s.strip() for s in re.findall(r"[^.!?…。！？]+[.!?…。！？]*", text) if s.strip()]


def top(counter, n=40):
    return " | ".join("%s ×%d" % pair for pair in counter.most_common(n))


def report(texts, wanted):
    words = {r: Counter(re.findall(r"[^\W\d_][\w'-]+", " ".join(t).lower())) for r, t in texts.items()}
    total = sum(words.values(), Counter())
    size = sum(total.values())
    for race in wanted or sorted(texts):
        split = [s for s in map(sentences, sorted(texts[race])) if s]
        flat = [s for one in split for s in one]
        share = lambda marks: 100 * sum(s[-1] in marks for s in flat) / len(flat)
        print("\n##### %s: %d texts, %d sentences of %.1f words, ! %.0f %%, ? %.0f %%, … %.0f %%" % (race, len(split), len(flat),
              sum(len(s.split()) for s in flat) / len(flat), share("!！"), share("?？"), share("…")))
        mine, own = sum(words[race].values()), {}
        for word, n in words[race].items():
            if n >= 5:
                own[word] = n * math.log((n / mine) / ((total[word] - n + 0.5) / (size - mine)))
        print("-- own words:", ", ".join("%s (%d)" % (w, words[race][w]) for w in sorted(own, key=own.get, reverse=True)[:70]))
        print("-- opens:", top(Counter(s[0] for s in split if len(s[0]) < 45)))
        print("-- closes:", top(Counter(s[-1] for s in split if len(s) > 1 and len(s[-1]) < 60)))
        short = sorted({s for s in flat if 12 < len(s) < 90})
        random.Random(1).shuffle(short)
        print("-- at random:\n  " + "\n  ".join(short[:60]))


if __name__ == "__main__":
    if len(sys.argv) < 3:
        sys.exit(__doc__)
    if sys.argv[1] == "fetch":
        fetch(Path(sys.argv[2]))
    else:
        found = corpus(Path(sys.argv[2]), sys.argv[1])
        if not found:
            sys.exit("no text for %s" % sys.argv[1])
        report(found, sys.argv[3:])
