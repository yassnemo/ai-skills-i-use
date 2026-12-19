# Feature

**Goal**: Ship new or changed behavior built on a clean data shape and verified end to end.

1. **Trace the area**: Read the affected subsystem with `how` so you understand existing callers, state owners, and constraints.
2. **Settle the shape**: Run `architect` to name core types, state ownership, and boundaries before writing logic. When multiple shapes genuinely compete, run `arena` instead of guessing.
3. **Plan the cut**: Note blocking prerequisites first, independent slices that can run in parallel, and any shared mutable state (split before serializing).
4. **Subtract before adding**: Remove dead paths, stale flags, or unused wrappers in the touched area before layering new code on top.
5. **Build in verifiable units**: Implement, test, and verify each small unit before starting the next. Keep commits small and ordered.
6. **Prove end-to-end behavior**: Run the real app, CLI, or endpoint (or project verification skill) and inspect actual output. "It compiles" is not verification.
7. **Clean and ship**: Run `deslop`, `no-comments`, `interrogate` (if risky), and `opening-a-pr.md`.

**Reply with**: Goal, key design shape, changes made, and live verification proof.
