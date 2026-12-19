---
name: arena
description: Run N parallel competing attempts at the same task, judge them against a concrete rubric, pick a base, and graft the strongest parts of the losers into it.
---

# Arena

When a single attempt at a non-trivial design or implementation risks locking in the wrong shape, run parallel candidates, pick the best base, and graft the best ideas from the rest.

## Phase A: Frame

1. **Artifact**: State clearly what each candidate must produce.
2. **Rubric**: Write 3 to 6 concrete, gradeable criteria for success on this specific task. Keep the rubric for judging; candidates only receive the task prompt.
3. **Isolation**: Give each candidate its own output directory or git worktree (e.g., `/tmp/arena-<slug>/candidate-<n>/`) so candidates never clobber each other.

## Phase B: Fan out

Spawn 2 to 3 independent subagents in parallel (across different models if available, or distinct design stances if using one model). Give every candidate the exact same task, shared grounding paths, its isolated output path, and instructions to include a short rationale listing alternatives considered and rejected.

If a candidate fails to produce output, continue with the remaining candidates and note the dropout.

## Phase C: Independent judge (optional)

If another model or fresh read-only subagent is available, have it score each candidate anonymously (by path label) against each rubric criterion and recommend a base.

## Phase D: Pick a base

Read every candidate end to end before deciding. Score each criterion by criterion rather than on holistic feel, and compare against the independent judge if run.

Pick the base a future maintainer can extend most easily without breaking invariants. On a tie, prefer the cleaner boundary or smaller API.

## Phase E: Graft

Review each losing candidate once more for 1 or 2 specific ideas worth porting into the base. Fold them in by hand so the result stays coherent under one mental model. Never mechanically splice code.

- If candidates converge on one shape, ship the consensus shape with no graft needed.
- If candidates wildly diverge, Phase A was under-specified; reframe and re-run instead of averaging them.

## Phase F: Verify

Verify the synthesized artifact end to end against real checks or runtime execution. If verification uncovers a bug the arena missed, check whether a candidate solved it (graft it) or whether Phase A missed a constraint (reframe).

## Output

Deliver one synthesized artifact plus a short synthesis note naming: the chosen base and why, judge verdict (if run), each graft and its source candidate, what was rejected and why, any dropouts, and the verification result.
