---
name: swarm
description: Fan out N parallel workers across independent slices or competing runs, aggregate their verified results, and return one consolidated report.
---

# Swarm

Fan out parallel workers when work splits cleanly into independent slices or when racing multiple attempts on the same brief. Drain all workers and return one consolidated report.

## 1. Frame

1. State the exact done condition and the report schema every worker must return.
2. Pick the shape:
   - **Partition**: Split files, modules, or checks into disjoint slices with one worker per slice.
   - **Race**: Run N workers on the same brief and pick a winner using a rule declared up front (`first pass`, `rank all`, or `best-of`).
   - **Mixed**: Partition across areas with competing workers on high-risk slices.
3. Isolate writes: give every writing worker its own git worktree, branch, or output directory so workers never overwrite each other.
4. Pin inputs: when workers verify or measure code, put the exact commit SHA and measurement method (sample count, unit, order) in every brief and require each worker to echo them back.

## 2. Fan out

Launch all N workers in parallel in a single turn. Every brief must stand on its own:

- Goal and scope.
- Exact slice or race arm.
- Required verification command or evidence format.
- Status verdict: `PASS`, `ISSUES`, or `BLOCKED` with proof. A worker that finds a defect reports every defect it can prove, not only the first.

If a worker fails or times out, continue with the remaining workers and record the dropout explicitly.

## 3. Aggregate

Read every returned result:

- Reject any result missing the pinned SHA or requested proof; respawn that worker once. If it misses again, log a gap. A gap is never a pass.
- For partitioned coverage, every required slice needs a verified result.
- For a race, apply the selection rule chosen in Step 1.
- Never paste raw worker dumps into the final reply.

## 4. Report

Return one compact report containing:
- A result table (slice/arm, status, key evidence).
- One-line summaries of every proven issue with file or command citations.
- Any gaps or dropouts.
- The selection rule and winner (for races).
