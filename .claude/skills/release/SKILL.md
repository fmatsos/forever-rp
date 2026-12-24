---
name: release
description: Publish a version of the addon on GitHub. Use only when the user asks to publish or release a version ("publie la v0.4.0").
---

# Release

The number: the user's, else the second figure for new features, the third for corrections alone. A published tag is never moved.

1. **Ready?** On `main`, clean, `dev/fast.py` green, both checks of `AGENTS.md` without unknown names. Say to the user what of this version has
   never been tried in the game, and in *Known limits*.
2. **Version**: `## Version:` in `ForeverRP.toc`; in `CHANGELOG.md`, `## Unreleased` becomes `## X.Y.Z - <date>`. Commit `docs: version X.Y.Z`, push.
3. **Archive**, whose only folder must be `ForeverRP/`:

       git archive --format=zip --prefix=ForeverRP/ --add-file=LICENSE --prefix= -o <scratchpad>/ForeverRP-X.Y.Z.zip HEAD ForeverRP

   Unpack it elsewhere and check: the `.toc` is at `ForeverRP/ForeverRP.toc`, every file it names is there.
4. **Publish**: annotated tag `vX.Y.Z`, push it, then `gh release create vX.Y.Z <archive> --title "vX.Y.Z" --notes-file <the section of the CHANGELOG>`.
5. Done when `gh release view vX.Y.Z` shows the notes and the archive. Give the user the link.
