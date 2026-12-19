---
name: make-pr-easy-to-review
description: Improve PR reviewability by organizing noisy commits, sharpening the PR description, and adding reviewer guidance without changing code behavior.
---

# Make PR easy to review

Make a PR fast for a human reviewer to understand without changing what the code does.

## 1. Audit reviewability

Inspect the target PR (URL or current branch): commits, diff size, changed paths, generated files, and current description. Look for noisy WIP commits, stale descriptions, mixed mechanical and logic edits, missing test pointers, or unclear starting files.

## 2. Clean up history (only with approval)

Propose the commit plan before rewriting history or force-pushing. Before any rebase, snapshot the original tree hash:

```bash
gh pr view <number> --json title,headRefName,baseRefName,state,commits
git fetch origin <headRefName> <baseRefName>
ORIGINAL_TREE=$(git rev-parse origin/<headRefName>^{tree})
```

Group commits in dependency order:
1. Schema, storage, or generated definitions.
2. Core logic.
3. Wiring and integration.
4. UI or CLI wiring.
5. Tests.

Verify the resulting tree matches byte for byte before pushing:

```bash
echo "Original tree: $ORIGINAL_TREE"
echo "Current tree:  $(git rev-parse HEAD^{tree})"
git diff origin/<headRefName> --stat
```

Stop if the tree changed unexpectedly.

## 3. Sharpen reviewer guidance

Update the PR description using `technical-writing` and `unslop`:
- Lead with a 2-sentence summary matching the actual diff.
- Separate core files to read carefully from generated or mechanical files.
- Call out risky behavior changes, migration order, rollout notes, and how it was verified.
- If the PR is simply too large to review safely, recommend splitting it instead of polishing the description.

## Guardrails

- Never hide behavior changes inside a "cleanup" pass.
- Never bypass git hooks (`--no-verify`).
