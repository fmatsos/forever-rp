#!/usr/bin/env python3
"""Checks that every global function the addon calls exists on the Forever client.

Reads the addon's Lua files and the client's API dumps (Ketho/BlizzardInterfaceResources, branch forever):
a call to a global (Name(...) or Namespace.Name(...)) that is neither in GlobalAPI.lua / FrameXML.lua, nor a
Blizzard table listed below, nor defined by the addon, is reported. ALL_CAPS names (global strings, constants)
are not checked.

    for f in GlobalAPI FrameXML Frames; do
      curl -sLo /tmp/ketho/$f.lua https://raw.githubusercontent.com/Ketho/BlizzardInterfaceResources/forever/Resources/$f.lua
    done
    python3 -I check_globals.py /tmp/ketho
"""
import re
import sys
from pathlib import Path

ADDON = Path(__file__).resolve().parent.parent / "ForeverRP"

# Blizzard tables whose members the dumps do not list, each checked by hand in the Forever UI source
# (Gethe/wow-ui-source, branch forever): Blizzard_SharedXML*, Blizzard_Settings_Shared, Blizzard_ChatFrameBase.
BLIZZARD_TABLES = {
    "ScrollUtil", "Settings", "TooltipUtil", "TooltipDataProcessor", "ChatFrameUtil", "Enum", "StaticPopupDialogs",
    "SlashCmdList", "UISpecialFrames", "ITEM_QUALITY_COLORS", "string", "table", "math", "bit",
    # Settings row mixins (Blizzard_SettingControls.lua, loaded on every game type).
    "SettingsControlMixin", "SettingsListElementMixin",
}
LUA = {"assert", "error", "ipairs", "pairs", "next", "pcall", "print", "select", "tonumber", "tostring", "type",
       "unpack", "setmetatable", "getmetatable", "rawget", "rawset", "date", "time"}

CALL = re.compile(r"(?<![\w.:])([A-Za-z_][A-Za-z0-9_]*)(?:\.([A-Za-z_][A-Za-z0-9_]*))?\s*\(")
LOCAL = re.compile(r"\blocal\s+(?:function\s+)?([A-Za-z_][A-Za-z0-9_]*(?:\s*,\s*[A-Za-z_][A-Za-z0-9_]*)*)")
FOR_VARS = re.compile(r"\bfor\s+([A-Za-z_][A-Za-z0-9_]*(?:\s*,\s*[A-Za-z_][A-Za-z0-9_]*)*)\s*(?:=|\bin\b)")
KEYWORDS = {"function", "if", "elseif", "and", "or", "not", "return", "in", "end", "then", "do", "else", "until",
            "while", "repeat", "local", "for"}
PARAMS = re.compile(r"\bfunction\b[^(]*\(([^)]*)\)")
GLOBAL_DEF = re.compile(r"^function\s+([A-Za-z_][A-Za-z0-9_]*)\s*\(", re.M)


def names(dump):
    return set(re.findall(r'^\s*"([^"]+)",', dump.read_text(encoding="utf-8"), re.M))


def strip(code):
    code = re.sub(r"--\[\[.*?\]\]", "", code, flags=re.S)
    code = re.sub(r"--[^\n]*", "", code)
    return re.sub(r'"(?:[^"\\]|\\.)*"|\'(?:[^\'\\]|\\.)*\'', '""', code)


def unknown_calls(code, known, frames):
    code = strip(code)
    local = {"FE", "L", "self"} | set(GLOBAL_DEF.findall(code))
    for group in LOCAL.findall(code):
        local |= {n.strip() for n in group.split(",")}
    for group in FOR_VARS.findall(code):
        local |= {n.strip() for n in group.split(",")}
    for params in PARAMS.findall(code):
        local |= {p.strip() for p in params.split(",") if p.strip() and p.strip() != "..."}
    found = set()
    for base, member in CALL.findall(code):
        if base in local or base in LUA or base in KEYWORDS:
            continue
        if base.isupper() or base in BLIZZARD_TABLES:
            continue
        name = f"{base}.{member}" if member else base
        if member and base.startswith("C_"):
            if name not in known:
                found.add(name)
        elif member:
            if base not in frames and base not in known and not any(k.startswith(base + ".") for k in known):
                found.add(base)
        elif base not in known:
            found.add(base)
    return found


def main(dumps):
    dumps = Path(dumps)
    known = names(dumps / "GlobalAPI.lua") | names(dumps / "FrameXML.lua")
    frames = names(dumps / "Frames.lua")
    problems = 0
    for path in sorted(ADDON.glob("*.lua")):
        for name in sorted(unknown_calls(path.read_text(encoding="utf-8"), known, frames)):
            print(f"{path.name}: {name} is not a Forever global")
            problems += 1
    print(f"{problems} unknown global(s)")
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1]))
