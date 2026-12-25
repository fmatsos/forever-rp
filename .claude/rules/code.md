---
paths:
  - "ForeverRP/*.lua"
  - "ForeverRP/ForeverRP.toc"
  - "dev/*.lua"
---

# The code of the addon

**The client**
- Lua 5.1. The modern engine under a classic world: `C_` namespaces, but Vanilla content. The documentation of *live* World of Warcraft is
  often wrong here: look in the client's own source, with the `client-source` skill (Context7, then GitHub).
- Any value about another unit, and chat text, may be **secret**: comparing or testing it raises an error. Pass it through `FRP.isSecret` or
  `FRP.plain` first.
- Speech and emotes need a click or a key. Nothing touches frames in combat.
- A line of chat holds 255 bytes, not characters: count bytes, cut on whole ones.
- The client answers late after a login, a death, an inspection: read again a moment later, and treat "not known yet" apart from "none".
- A new file needs the whole game restarted, a changed one `/reload`. Saved data are only written on `/reload` or logout.

**The addon**
- Events through `FRP.on`, timers through `FRP.after`: an error is logged (`FRP.logError`), never thrown at the player. Tests end by checking that `FRP.errors` is empty.
- A string the player reads comes from a pack (`FRP.L`, `FRP.tr`), also a pattern that recognizes the client's own sentences.
- Whatever tells an old deed as news is a bug: a new source of facts or drafts needs its *baseline* (what was already so when the addon first
  looked). New deeds take a new `edition`.
- A random text goes through what already avoids repeats (`any`, `FRP.framed`, `withMoment`, `FRP.markPieces`) and through
  `FRP.unsaid`, which remembers the last thousand (`FRP.addDraft` does it for the journal).
- What strangers send (addon messages) is bounded, cleaned and only shown after consent.
- Renaming something saved in `ForeverRPDB` or `ForeverRPCharDB` needs its conversion in `rename` (`Core.lua`) and a case in `test_saved.lua`.
- `dev/stub.lua` is a strict client: add the function there as the game really behaves, secret and late answers included.
