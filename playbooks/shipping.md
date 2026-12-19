# Shipping

**Goal**: Independently verify a green PR or stack of PRs and land only the verified contiguous run from the bottom up via `gh`.

1. **Verify each PR independently**: An author tends to test what they meant to build. Have a fresh reviewer or independent check run each PR the way a real user would (base vs. head) and record `PASS`, `PASS+NOTES`, or `FAIL`. Green CI alone is not end-to-end verification.
2. **Find the verified run from the bottom**: Walk up the stack from the lowest unmerged PR and stop at the first PR without `PASS` or `PASS+NOTES`. Land only the contiguous verified run below that ceiling.
3. **Check whether rebases invalidated a verdict**: After rebasing a stacked PR, compare `git patch-id` against the verified SHA. If the executable patch changed, re-verify before merging.
4. **Land bottom-up, one PR at a time**:
   - Confirm the PR's base is the default branch (`gh pr view <pr> --json baseRefName,state,mergedAt`).
   - Merge with `gh pr merge <pr> --squash` and read the PR back to confirm it actually merged (not just queued).
   - Retarget the next PR in the stack to the default branch (`gh pr edit <next> --base <default>`), rebase onto the updated default branch, push with `--force-with-lease`, wait for green checks, and re-verify if the patch changed.
5. **Stop at the ceiling**: Never merge past the last verified PR. If anything stalls, diagnose before touching the stack.

**Reply with**: Verified run and ceiling, verdict per PR, what actually merged (confirmed via `gh`), and what blocks the next PR.
