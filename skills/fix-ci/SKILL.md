---
name: fix-ci
description: Inspect failing PR CI checks with gh CLI, extract the root error from logs, apply the smallest fix, and verify checks turn green.
---

# Fix CI

Diagnose and fix failing CI checks on the active branch or PR.

## Workflow

1. Resolve the active PR and list checks:
   ```bash
   gh pr checks --json name,bucket,state,workflow,link
   ```
2. Fetch logs for the failing job (`gh run view <run-id> --log-failed`) and isolate the first actionable error rather than chasing cascading failures.
3. Reproduce locally when cheap, then apply the smallest root-cause fix.
4. Push, watch checks (`gh pr checks --watch`), and repeat until green or blocked.

## Guardrails

- Fix one actionable failure at a time.
- Do not weaken tests, skip checks, or broaden scope into unrelated refactors.
- If a failure is clearly an unrelated flake, re-run the failed job once (`gh run rerun <run-id> --failed`) and note it. If it fails twice, treat it as real.
- Stop after 3 failed rounds and report the blocker clearly.

## Output

Report the failing job and root error, commits applied, and current CI status.
