---
name: show-me-your-work
description: Maintain an append-only TSV decision log (what, why, evidence, result) for long-running or unattended work so a human can audit every decision.
---

# Show me your work

Keep one canonical append-only TSV log of decisions made during long or unattended work.

## Format

Use a single TSV file (`decisions.tsv` in the working directory, or `.audit/<task-slug>.tsv` if multiple efforts run concurrently). Keep every cell single-line.

Header row:
```tsv
ts	phase	decision	why	evidence	result
```

Columns:
- **ts**: ISO-8601 UTC timestamp.
- **phase**: Workstream or phase name (use `start` only for the first row of a new run appending to an existing log).
- **decision**: What was chosen or done, in plain words.
- **why**: Concrete reason in plain words, no jargon tags.
- **evidence**: Pointer that proves it (commit SHA, PR number, `file:line`, script path, artifact path). Never a paragraph.
- **result**: Outcome state (`tests green`, `reverted`, `pixel-diff 0`, `INCONCLUSIVE`, `open`).

Sanitize cells: strip tabs and newlines, and prefix cells starting with `=`, `+`, `-`, or `@` with a single quote to avoid spreadsheet formula injection.

## What to log

Log decision points and checkpoints, not every trivial edit:
- A design fork chosen.
- A unit completed with its verification result.
- A pivot or revert with its trigger.
- A blocker surfaced or gate fixed.
- For iterative loops, one row per iteration.

## Rules

- **Append-only**: Never edit or delete prior rows. Supersede a wrong call with a new row explaining what actually happened.
- **Local by default**: Keep out of git unless a reviewer needs the trail to trust a large change.
- **Audit before handoff**: Walk your rows against what actually happened. Verify every evidence pointer resolves and shows what the row claims. Add missing pivots or forks.
- **Independent review (when available)**: Before handing back, have a fresh reviewer subagent (ideally on another model) scan the log and transcript for weak evidence, skipped verification, or risky choices, and end your reply with an `Attention` section listing any flags (or `No flags`).
