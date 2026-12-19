---
name: fix-merge-conflicts
description: Resolve git merge conflicts cleanly, regenerate lockfiles, verify build and tests, and stage the resolved files without pushing.
---

# Fix merge conflicts

Resolve unresolved merge or rebase conflicts on the current branch and leave the tree clean and verified.

## Workflow

1. List all conflicted files (`git status` and search for conflict markers `<<<<<<<`, `=======`, `>>>>>>>`).
2. Inspect both sides and the common ancestor (`git diff --merge` or `git show :1:<file>`) to understand intent before editing.
3. Resolve each conflict with minimal, correctness-first edits. Preserve both sides when compatible; otherwise keep the version that compiles and preserves public contracts.
4. Regenerate lockfiles (`package-lock.json`, `pnpm-lock.yaml`, `yarn.lock`, `Cargo.lock`, `uv.lock`) with the package manager instead of hand-editing them.
5. Confirm zero conflict markers remain across the repo.
6. Run build, type check, lint, and relevant tests.
7. Stage resolved files cleanly. Do not push, force-push, or tag unless explicitly asked.

## Output

List the files resolved, any non-obvious resolution choices, and the build and test results.
