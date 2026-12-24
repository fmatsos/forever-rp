"""What the update scripts share (Python 3.10 or later): the tables of the client and the tooltips of its things, kept in dev/update/cache/ (never
committed: these are the game's own texts). Only ids are sent out. Standard library only."""
import csv
import json
import sys
import time
import urllib.error
import urllib.request
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

sys.stdout.reconfigure(encoding="utf-8")  # names in every script, wherever the output goes
HERE = Path(__file__).resolve().parent
ADDON = HERE.parent.parent / "ForeverRP"
CACHE = HERE / "cache"
KNOWN = HERE / "known.json"
PRODUCT = "wowf"  # World of Warcraft: Forever
LOCALES = "enUS frFR deDE esES esMX ptBR ruRU koKR zhCN zhTW".split()
PACKS = [l for l in LOCALES if l != "esMX"]
CODES = dict(enUS="en", frFR="fr", deDE="de", esES="es", ptBR="pt", ruRU="ru", koKR="ko", zhCN="zh", zhTW="tw")
TOOLTIP_LOCALE = dict(enUS=0, koKR=1, frFR=2, deDE=3, zhCN=4, esES=6, ruRU=7, ptBR=8, zhTW=10)
# Tables in every language, and those whose ids or numbers are enough.
NAMED = ["AreaTable", "EmotesText", "EmotesTextData"]
PLAIN = ["QuestV2", "Faction", "Achievement", "UiMap", "Holidays", "HolidayNames"]


def get(url):
    request = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0"})
    with urllib.request.urlopen(request, timeout=60) as answer:
        return answer.read()


def latest_build():
    return json.loads(get(f"https://wago.tools/api/builds/{PRODUCT}/latest"))["version"]


def folder(build):
    return CACHE / build


def table(build, name, locale="enUS"):
    with open(folder(build) / f"{name}.{locale}.csv", encoding="utf-8") as f:
        return list(csv.DictReader(f))


def tooltip(kind, thing, locale="enUS", again=False):
    """{"name": ..., "tooltip": html} as the Forever client shows it, {} when it does not know the thing. again: do
    not trust an empty answer kept from an earlier build."""
    path = CACHE / "tooltips" / f"{kind}-{thing}-{locale}.json"
    if path.exists():
        kept = json.loads(path.read_text(encoding="utf-8"))
        if kept or not again:
            return kept
    try:
        found = json.loads(get(f"https://nether.wowhead.com/forever/tooltip/{kind}/{thing}?locale={TOOLTIP_LOCALE[locale]}"))
    except urllib.error.HTTPError as error:
        if error.code != 404:
            raise
        found = {}
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(found, ensure_ascii=False), encoding="utf-8")
    time.sleep(0.6)  # with four at a time, some four requests a second
    return found


def tooltips(jobs):
    with ThreadPoolExecutor(4) as pool:
        return list(pool.map(lambda job: tooltip(*job), jobs))


def known():
    return json.loads(KNOWN.read_text(encoding="utf-8"))


def lua(text):
    """The inside of a Lua string."""
    return text.replace("\\", "\\\\").replace('"', '\\"')


def write(path, text):
    path.write_text(text, encoding="utf-8", newline="\n")
