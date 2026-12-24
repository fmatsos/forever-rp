#!/usr/bin/env python3
"""The tests on Lua 5.1, the Lua of the game: the same as run.mjs (on fengari, Lua 5.3), four times faster and closer to the client.

    python3 -m venv dev/.venv && dev/.venv/bin/pip install lupa     # once
    dev/.venv/bin/python dev/fast.py                                # everything
    dev/.venv/bin/python dev/fast.py koKR                           # one language
    dev/.venv/bin/python dev/fast.py frFR test_gear.lua             # one test
"""
import re
import sys
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path

DEV = Path(__file__).resolve().parent
ADDON = DEV.parent / "ForeverRP"
LOCALES = "frFR enUS deDE esES esMX ptBR ruRU koKR zhCN zhTW".split()
LOAD = """local source, name = ...
local chunk, problem = loadstring(source, name)
if not chunk then error(problem) end
return chunk("ForeverRP", FRP_NS)"""


def load(locale):
    """A client of that locale with the addon loaded, as addon.mjs does it."""
    from lupa.lua51 import LuaRuntime

    lua = LuaRuntime(unpack_returned_tuples=True, encoding="latin-1")

    def run(path):
        lua.execute(LOAD, path.read_text(encoding="latin-1"), "@" + path.name)

    lua.execute(f'LOCALE = "{locale}"; table.unpack = unpack; load = loadstring')
    run(DEV / "widget_methods.lua")
    run(DEV / "stub.lua")
    for line in (ADDON / "ForeverRP.toc").read_text(encoding="utf-8").splitlines():
        found = re.match(r"^(\S+\.lua)(?: \[AllowLoadTextLocale (.*)\])?$", line.strip())
        if found and (not found[2] or locale in re.split(r"[, ]+", found[2])):
            run(ADDON / found[1].replace("\\", "/"))
    return run


def one(job):
    locale, test = job
    try:
        load(locale)(DEV / test)
        return locale, test, None
    except Exception as problem:
        return locale, test, str(problem).encode("latin-1", "replace").decode("utf-8", "replace")


def main(locale=None, test=None):
    try:
        import lupa.lua51  # noqa: F401
    except ImportError:
        print(__doc__)
        return 3
    jobs = [("frFR", path.name) for path in sorted(DEV.glob("test_*.lua"))]
    jobs += [(other, "test_language.lua") for other in LOCALES if other != "frFR"]
    jobs = [job for job in jobs if locale in (None, job[0]) and test in (None, job[1])]
    jobs.sort(key=lambda job: job[1] != "test_language.lua")  # the long ones first
    failed = 0
    with ProcessPoolExecutor() as pool:
        for where, name, problem in pool.map(one, jobs):
            if problem:
                failed += 1
                print(f"FAIL {where} {name}: {problem[:600]}")
    print(f"{len(jobs) - failed} ok, {failed} failed")
    return 1 if failed or not jobs else 0


if __name__ == "__main__":
    sys.exit(main(*sys.argv[1:3]))
