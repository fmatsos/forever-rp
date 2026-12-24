#!/usr/bin/env python3
"""Stop hook: when the addon or its tests changed since the last green run, runs the tests; a failure sends Claude back to work once.

At the end of the turn and not after each edit: files are mostly changed by scripts, which no Edit or Write hook sees.
"""
import hashlib
import json
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
PYTHON = ROOT / "dev/.venv/bin/python"
GREEN = ROOT / "dev/.venv/last-green"
WATCHED = ["ForeverRP", "dev/*.lua", "dev/*.mjs", "dev/*.py"]


def state():
    """What the watched files hold now, committed or not."""
    listed = subprocess.run(["git", "ls-files", "-co", "--exclude-standard", "--", *WATCHED], cwd=ROOT, capture_output=True, text=True).stdout
    digest = hashlib.sha1()
    for name in sorted(set(listed.splitlines())):
        path = ROOT / name
        digest.update(name.encode() + (path.read_bytes() if path.is_file() else b""))
    return digest.hexdigest()


def main():
    event = json.load(sys.stdin)
    if event.get("stop_hook_active") or event.get("background_tasks") or not PYTHON.exists():
        return 0  # already sent back once; agents still writing; no fast tests on this machine
    now = state()
    if GREEN.exists() and GREEN.read_text() == now:
        return 0
    problems = []
    for command in ([PYTHON, "dev/fast.py"], ["node", "dev/check_texts.mjs"]):
        run = subprocess.run(command, cwd=ROOT, capture_output=True, text=True)
        if run.returncode:
            problems.append((run.stdout + run.stderr)[-3000:])
    if problems:
        print("The tests fail on the present state of the addon. Fix them, or say plainly in your answer why they fail.\n" + "\n".join(problems), file=sys.stderr)
        return 2
    GREEN.write_text(now)
    return 0


if __name__ == "__main__":
    sys.exit(main())
