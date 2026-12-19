# Pause safely

**Goal**: Suspend in-flight work at a clean boundary so a fresh session can pick it up without losing state. Use only when the user asks to pause or stop.

1. **Reach an atomic boundary**: Finish the tiny step in progress or back out cleanly. Start nothing new and cancel any background subagents.
2. **Avoid irreversible actions**: Do not open a PR, merge, deploy, or push a brand-new branch just to pause.
3. **Save uncommitted work**: Commit partial edits as a single clear `wip:` commit on the current branch. If tests or the build are broken, state that in one line in the commit body.
4. **Write a cold-start handoff**: Use `handoff` to write a concise resume file (for example `/tmp/<task-slug>-resume.md`) with goal, branch and commit, verified vs. unverified state, dead ends, key files, and exact first next step. Point to `decisions.tsv` if one exists instead of duplicating it.

**Reply with**: Where you paused, commit hash and tree state, resume note path, and the first action to take on resume.
