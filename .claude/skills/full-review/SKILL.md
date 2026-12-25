---
name: full-review
description: The review before a merge - code, refactoring and texts, by separate agents, then corrections. Use when the user asks for a review or "les reviews", or once a large feature is finished.
---

# Full review

Compare with `main`, or with the last tag if the work is already there. Each agent gets the range and the files, not your opinion of them.

1. **Refactoring first** if the change is large: one agent (Opus, high effort) looks for what can be shared or removed, without any change of
   behaviour. Apply, tests green, commit apart.
2. **In parallel**, two reviewers who change nothing:
   - **Code** (Opus, high effort): `.claude/rules/code.md` as the list of traps, plus lost text of the player, daily limits, data from strangers,
     old deeds told as news, windows opened on the wrong person. Every finding with the case that triggers it.
   - **Texts** (Sonnet, medium effort), if any changed: labels and tooltips too, with `../write-texts/PITFALLS.md`. The brief quotes "Respect" of
     `dev/LANGUAGES.md` and asks for the lines that could insult or belittle anyone: one of these is always serious, however small the word.
3. **Check each finding yourself** against the code or the client's source; say which ones you reject, and why.
4. **Correct**, with a test for each bug. Then a second pass on the corrections alone, since they break things too.
5. Done when the second pass finds nothing serious and `dev/fast.py` is green. Tell the user the bugs found in terms of what a player would have
   seen. What reaches players goes to *Fixed* in the CHANGELOG only if it was in a published version.
