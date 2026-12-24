#!/usr/bin/env python3
"""What the client says of the functions and events the addon uses, and what a newer client changes.

Reads the documentation that ships with the game's interface (Gethe/wow-ui-source: branch forever, and forever_ptr for the test realm):

    git clone --depth 1 -b forever https://github.com/Gethe/wow-ui-source now
    git clone --depth 1 -b forever_ptr https://github.com/Gethe/wow-ui-source next
    python3 dev/update/api.py now [next]

Reports the C_ functions and the events that are not (or no longer) in it and, with two clients, those described otherwise. Functions
the game does not document are checked by check_globals.py.
"""
import re
import sys
from pathlib import Path

ADDON = Path(__file__).resolve().parents[2] / "ForeverRP"
DOCS = "Interface/AddOns/Blizzard_APIDocumentationGenerated"
BLOCK = re.compile(r"^\t\t\{\n(.*?)^\t\t\},", re.M | re.S)
# Written like events in the addon, but not events.
OTHERS = re.compile(r"ANCHOR_|BINDING_|FOREVERRP|FACTION_STANDING_LABEL")


def documented(client):
    """{ name of a function or an event: its description }"""
    found = {}
    for path in (Path(client) / DOCS).glob("*.lua"):
        text = path.read_text(encoding="utf-8")
        space = re.search(r'^\tNamespace = "(\w+)"', text, re.M)
        for body in BLOCK.findall(text):
            name = re.search(r'^\t\t\tName = "(\w+)"', body, re.M)
            event = re.search(r'^\t\t\tLiteralName = "(\w+)"', body, re.M)
            if event:
                found[event[1]] = body
            elif name and 'Type = "Function"' in body:
                found[f"{space[1]}.{name[1]}" if space else name[1]] = body
    if not found:
        sys.exit(f"{client}: no documentation there ({DOCS})")
    return found


def used():
    """The C_ functions and events, which must be documented; the plain functions, compared when they are."""
    code = "\n".join(re.sub(r"--[^\n]*", "", path.read_text(encoding="utf-8")) for path in ADDON.glob("*.lua"))
    events = {name for name in re.findall(r'"([A-Z]+(?:_[A-Z]+)+)"', code) if not OTHERS.match(name)}
    return set(re.findall(r"\bC_\w+\.\w+", code)) | events, set(re.findall(r"(?<![\w.:])([A-Z]\w+)\(", code))


def main(now, following=None):
    required, plain = used()
    clients = [documented(client) for client in (now, following) if client]
    problems = 0
    for client, docs in zip((now, following), clients):
        for name in sorted(required - docs.keys()):
            print(f"{client}: {name} is unknown")
            problems += 1
    if following:
        before, after = clients
        for name in sorted(plain & before.keys() - after.keys()):
            print(f"{following}: {name} is unknown")
            problems += 1
        for name in sorted((required | plain) & before.keys() & after.keys()):
            old, new = (set(docs[name].splitlines()) for docs in clients)
            if old != new:
                print(f"\n{name} changes:")
                print("\n".join([f"  - {line.strip()}" for line in old - new] + [f"  + {line.strip()}" for line in new - old]))
    print(f"\n{problems} unknown name(s)")
    return 1 if problems else 0


if __name__ == "__main__":
    if len(sys.argv) not in (2, 3):
        sys.exit(__doc__)
    sys.exit(main(*sys.argv[1:]))
