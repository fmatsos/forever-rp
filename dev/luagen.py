"""Shared by the generators: Lua string literals and the files they write."""
import re
from pathlib import Path


def unlua(value):
    """Lua string contents (as dumped by Ketho's files: only \\\\ and \\" occur) to plain text."""
    return re.sub(r'\\(.)', r'\1', value)


def lua(value):
    """Plain text to a Lua string literal."""
    return '"' + value.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n") + '"'


def write(path, lines):
    Path(path).write_text("\n".join(lines) + "\n", encoding="utf-8")
