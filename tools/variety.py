"""How many different lines one character says: every gesture, every tone, 1,000 times each, in one place and at one hour -> the figures of stats.json

    REPO/dev/.venv/bin/python tools/variety.py ADDON     # REPO: a checkout of main with dev/.venv; ADDON: the released version, unpacked
"""
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(Path(sys.argv[1]) / "dev"))
sys.dont_write_bytecode = True
import fast  # noqa: E402
from lupa import lua51  # noqa: E402

made, Runtime = [], lua51.LuaRuntime


def keep(*args, **options):  # fast.load keeps its client to itself: we read OUTPUT in it
    made.append(Runtime(*args, **options))
    return made[-1]


lua51.LuaRuntime = keep
for locale in ("enUS", "frFR"):
    fast.load(locale)(HERE / "variety.lua")
    print(locale, made[-1].eval("OUTPUT"))
