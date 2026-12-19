# Hillclimb

**Goal**: Iteratively push one measurable metric toward a target through disciplined single-hypothesis loops.

Core rule: one hypothesis, one measurement, keep or revert. Never stack untested tweaks and never keep a change that "might help".

1. **Lock the workload, metric, and stop rule**: Pick a realistic workload that reproduces the problem. Fix one metric, the better direction, and a stop predicate combining a target with a minimum iteration floor (for example: at least 50% faster than baseline and at least 10 attempts).
2. **Build and freeze the measurement script**: Confirm the script separates slow and fast cases, prints error counts and actual work done, and passes `benchmark-checklist`. Record the baseline median and a green regression test run before touching code.
3. **Start a decision log**: Use `show-me-your-work` (`decisions.tsv`, kept local) with one row per attempt: hypothesis, change, before, after, delta, tests, verdict (`kept` or `reverted`).
4. **Ground every hypothesis**: Tie each attempt to a specific mechanism from profiling or the optimization ladder in `perf-issue.md`.
5. **Run the loop**:
   - Apply one focused change (parallelize independent hypotheses across isolated worktrees when useful).
   - Measure with the frozen script and run the regression gate.
   - Keep only if the metric moves past run-to-run noise and all regression tests pass; otherwise revert in full.
   - Make one commit per accepted win (staging only the files you changed) and log every attempt, kept or reverted.
6. **Stop when the predicate is met or a real dead end is proven**: A plateau means switch approaches, not relax the target.

**Reply with**: Baseline vs. final metric, iterations run, accepted commits, reverted dead ends, and log path.
