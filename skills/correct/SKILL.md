---
name: correct
description: Mine repo history for mistakes agents keep repeating and eliminate each at the highest enforceable level (architecture, types, lint/CI, tests, docs last).
---

# Correct

Find mistakes agents keep repeating in this repo and change the repo so future agents cannot make them. Assume every contributor only sees the files it opens, copies nearby examples, and takes the shortest path that compiles.

## 1. Find mistake classes

Inspect recent commits, reverts, PR review comments, agent instruction files, and workaround comments. Group recurring issues into classes. A class counts once it has happened at least twice.

## 2. Fix at the highest level that works

For each mistake class, escalate from top to bottom:
1. **Architecture**: Give each piece of state one owner and each task one supported API. Hide internals so wrong imports fail. Replace hand-synced lists with one source of truth. Delete legacy patterns agents would copy.
2. **Types, lint, or CI**: Make the bad state unrepresentable in types. If it still compiles, add a lint or CI check whose error message names the exact file, type, or function to use instead. (If the bad pattern is already widespread, fail only on newly added instances.)
3. **Behavioral tests**: Add or fix a test that fails when the behavior breaks and stays green through internal refactors.
4. **Docs/rules (last resort)**: Write prose rules only for true judgment calls that cannot be mechanically checked.

## 3. Prove every check

Fix the most frequent classes now, one commit per class. Prove each new check actually fails on a real past mistake. Run the exact same check locally and in CI. Any exception must live inline with a reason, expiry date, and human approval.

## 4. Maintain the rule table

Keep a compact table in the repo's agent instruction file (`AGENTS.md`, `CLAUDE.md`, or `GEMINI.md`) pairing each rule with what enforces it. Drop a rule once the mistake is structurally impossible.

## Output

Report each mistake class with its evidence, the enforcement level chosen, and why any higher level was not feasible.
