#!/usr/bin/env python3
"""PreToolUse hook (Bash): this repository is public. Refuses a commit whose changes or message hold a private word.

The words are regular expressions, one a line, in .claude/private-words.txt, which git ignores: names of real characters and players,
machines, addresses. Without that file, nothing is checked.
"""
import json
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
WORDS = ROOT / ".claude/private-words.txt"


def git(*args):
    return subprocess.run(["git", *args], cwd=ROOT, capture_output=True, text=True, errors="replace").stdout


def main():
    command = json.load(sys.stdin).get("tool_input", {}).get("command", "")
    if not re.search(r"\bgit\b[^|;&\n]*\bcommit\b", command) or not WORDS.exists():
        return 0
    words = [line for line in WORDS.read_text(encoding="utf-8").splitlines() if line.strip() and not line.startswith("#")]
    if not words:
        return 0
    private = re.compile("|".join(f"(?:{word})" for word in words), re.I)
    # The whole working tree: "git add" often comes in the same command.
    messages = "\n".join(text for _, text in re.findall(r"""-\w*m\s+(["'])(.*?)\1""", command, re.S))
    found = [f"message: {line.strip()[:160]}" for line in messages.splitlines() if private.search(line)]
    where = "?"
    for line in git("diff", "HEAD", "-U0").splitlines():
        if line.startswith("+++ "):
            where = line[6:]
        elif line.startswith("+") and private.search(line):
            found.append(f"{where}: {line[1:].strip()[:160]}")
    for name in git("ls-files", "-o", "--exclude-standard").splitlines():
        for number, line in enumerate((ROOT / name).read_text(encoding="utf-8", errors="replace").splitlines(), 1):
            if private.search(line):
                found.append(f"{name}:{number}: {line.strip()[:160]}")
    if not found:
        return 0
    print("Not committed: this repository is public and these lines name something private. Replace it with an invented name or a "
          "generic word, then commit again.\n" + "\n".join(found[:20]), file=sys.stderr)
    return 2


if __name__ == "__main__":
    sys.exit(main())
