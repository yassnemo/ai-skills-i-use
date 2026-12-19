---
name: interrogate
description: Adversarial review of a diff, branch, or design. Try to break it and keep only findings proven by running real code, tests, or probes.
---

# Interrogate

Adversarially try to break a change or design. A finding survives only when an actual run proves it. Report verified findings; do not apply fixes.

## 1. Frame

- **Scope**: Whatever the user names; otherwise the current branch diff from its merge base with the base branch, including uncommitted changes.
- **Intent**: Restate the goal in your own words from the user's message, commits, and PR description. Ask the user if the intent is unclear.

## 2. Adversarial attack

If your harness supports parallel subagents (or multiple models), spawn 2 to 3 independent adversaries, each in an isolated git worktree or copy containing the uncommitted changes. Otherwise, run distinct adversarial passes yourself (e.g., edge cases/concurrency, boundary/contract violations, failure/teardown paths).

Give each adversary this brief:
> Break this change. Prove every finding with an actual run against the real code: a failing test, a reproduction script, or command output demonstrating wrong behavior. For a design or plan, run a prototype or probe the current codebase. Report each finding with a title, exact command, observed output, and expected output per the intent. Drop anything you did not run, including style, naming, structure, or hypothetical risks requiring future changes. "No findings" is a valid result.

## 3. Verify every finding

Rerun every reported command yourself.
- Keep a finding only if the output reproduces the failure AND the failure violates the stated intent.
- Drop everything else.
- Merge findings that share a root cause.

## 4. Output

- **Intent**: Your one-paragraph restatement.
- **Findings**: For each verified finding, include the exact command, its output, and how it breaks the intent. Write "No verified findings" if none survive.
- **Dropped**: Count of dropped findings and why they were dropped.
