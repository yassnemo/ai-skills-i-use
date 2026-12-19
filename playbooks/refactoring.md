# Refactoring

**Goal**: Improve structure while keeping observable behavior identical.

If cleanup uncovers a real bug or missing feature, split it out and ship the structural change first against the pinned contract. For large cross-cutting migrations, use `figure-it-out`.

1. **Pin current behavior**: Trace the subsystem (`how`) and ensure tests, snapshots, or an equivalence script capture current behavior before moving code. Type checks and lints alone are not a behavior pin.
2. **Name the missing model**: Confirm the restructure removes branches, indirection, or invalid states rather than rearranging complexity. Keep boring local code as is when it is already clear.
3. **Settle the target shape**: Run `architect` if boundaries or types change.
4. **Subtract first**: Delete dead code, one-caller wrappers, and redundant validators before introducing the new shape.
5. **Move in behavior-preserving steps**: Keep the pin green at every step. When reshaping an internal API, migrate every caller and delete the old API in the same wave instead of leaving compatibility shims. Double-check renames across strings, configs, and docs.
6. **Prove unchanged behavior**: Run the pin plus an end-to-end equivalence check or smoke run on the real app.
7. **Check reader load**: If the diff does not make the code noticeably easier to read and maintain, revert it.
8. **Ship cleanly**: Split commits into subtraction, reshape, and cleanup, then run `opening-a-pr.md`.

**Reply with**: Structural change made, what was removed, and proof that behavior did not change.
