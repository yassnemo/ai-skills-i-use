---
name: handoff
description: Compact the current session's goal, decisions, dead ends, touched files, and exact next step into a clean cold-start handoff file for a fresh chat, model, or teammate.
---

# Handoff

Package everything a fresh agent or engineer needs to continue this task cold without rereading the whole transcript or repeating dead ends.

## What to capture

Keep it tight, factual, and grounded in live repo state (`git status`, `git log -n 5`, `git diff --stat`):

1. **Goal**: What the user wants achieved and what counts as done.
2. **Current state**: Branch name, latest commit SHA, uncommitted changes (if any), and what is verified vs. unverified.
3. **Decisions made**: Key choices settled in this session and why.
4. **Dead ends and gotchas**: Approaches tried and rejected, flaky checks, or surprising repo quirks so the next session does not repeat them.
5. **Key files**: Exact paths (and `file:line` where useful) the next session should open first.
6. **Exact next step**: The single concrete first action to take on resume.

## Output

- Write the handoff to a timestamped scratch file (for example `/tmp/handoff-<slug>.md` or `.audit/handoff-<slug>.md`, never committed unless requested) and paste the concise handoff in chat so the user can copy it directly into a new session.
- If a `decisions.tsv` (`show-me-your-work`) already exists, link its path instead of duplicating its rows.
- Do not make extra code edits or commits just to create a handoff (use `playbooks/pause-safely.md` when you also need a `wip:` commit).
