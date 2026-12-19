# Visual parity

**Goal**: Migrate or rebuild UI components with pixel-exact equivalence verified by image diff, not by eye.

1. **Lock the baseline first**: Before changing any UI code, build a repeatable screenshot script capturing every state of the current component (and the target reference when matching two implementations). No baseline means no parity claim.
2. **Hold anti-shortcut rules**: Never weaken the diff threshold, edit baseline screenshots, or restructure the test script to force a pass. If the baseline itself looks wrong, stop and ask the user.
3. **Migrate incrementally**: Migrate shared primitives first as a blocking step, then migrate one component at a time (parallelizing independent components in separate git worktrees when useful).
4. **Loop until pixel diff is zero**: Capture screenshots of the migrated component, compute the pixel diff against the baseline, inspect any nonzero delta, fix the cause, and repeat until the diff is zero.
5. **Ship cleanly**: Open a PR per component or small logical batch via `opening-a-pr.md`.

**Reply with**: Components migrated, pixel-diff result per state, baseline script path, and anything remaining.
