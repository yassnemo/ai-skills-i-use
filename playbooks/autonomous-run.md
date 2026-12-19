# Autonomous run

**Goal**: Drive a long task to a clear, checkable exit condition without stopping prematurely.

1. **Lock the exit predicate first**: State done as an objective check before the first iteration (tests green, bug reproduction passes, target metric met, all N items migrated). Never relax the predicate mid-run to declare victory.
2. **Run disciplined iterations**:
   - Make the smallest change the evidence justifies.
   - Verify it against the real artifact and predicate.
   - Commit if it advances the goal; revert completely if it does not. Never keep speculative "might help" edits.
   - Verify each small unit before starting the next instead of batching checks at the end.
3. **Handle side blockers in stride**: Fix broken local scripts, flaky tests, or small blockers that stand in the way of the goal instead of stalling. Pause only for irreversible actions, real product/preference calls no experiment can settle, or a proven dead end.
4. **Log every iteration**: Append one row per iteration to `decisions.tsv` via `show-me-your-work` recording what changed, evidence, and whether the predicate moved.
5. **Push past plateaus**: A flat iteration is a signal to change strategy, not to quit. Stop only when the predicate passes or you have proven a genuine dead end.

**Reply with**: Exit predicate, iterations run, what landed, what was reverted, final predicate state, and log path.
