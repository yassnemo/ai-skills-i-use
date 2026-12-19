---
name: deslop
description: Strip AI-generated code slop from the current branch diff while keeping behavior identical and checks green.
---

# Deslop

Inspect the diff against the branch's base (PR base branch, parent branch, or default branch), including uncommitted changes, and remove AI-generated code slop introduced on this branch.

## What to cut

- Redundant comments that narrate obvious code or clash with local style.
- Defensive checks, fallback branches, or `try/catch` blocks on internal paths that are already typed and trusted.
- Type escapes (`any`, unsafe casts, suppression comments) added to silence the compiler instead of fixing the types.
- Deep nesting that collapses cleanly with early returns.
- Unused helpers, one-caller pass-through wrappers, and patterns that break local codebase conventions.

## Rules

- Preserve observable behavior unless fixing a clear bug.
- Keep edits minimal and confined to the branch diff; do not refactor untouched files.
- After editing, rerun the tests, type check, and any live check that verified the change.
- Revert any cleanup edit that breaks a check.
- Report what you removed and the check results in 1 to 3 sentences.
