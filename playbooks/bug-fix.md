# Bug fix

**Goal**: Fix the root cause with the smallest change runtime evidence justifies, and prove the bug is gone.

Every shipped line must trace back to observed behavior. Speculative fixes that "might help" do not ship; if evidence refutes a hypothesis, revert what it motivated.

1. **Reproduce live first**: Trigger the bug yourself on the real app, CLI, or endpoint. Ask the user to reproduce only if the environment genuinely cannot reach the failure, and state why.
2. **Narrow the cause**: List candidate hypotheses, seeded by `how` and `why`, and rule them out with runtime evidence or targeted logging until one mechanism survives. Never guess.
3. **Plan the fix**: If the fix crosses a function or module boundary, run `architect` first. Keep scope tight.
4. **Write a regression check**: Follow `tdd` to add a focused failing test first when a cheap local test path exists. Skip adding a new unit test if it would require heavy mocks, and use the closest real executable check instead.
5. **Apply the minimal fix and verify**: Run the exact original reproduction and confirm it now passes. Check `blast-radius` if the area is sensitive.
6. **Clean and ship**: Run `deslop`, `no-comments`, and `opening-a-pr.md`.

**Reply with**: What broke, root cause, minimal fix, and the failing-then-passing reproduction output.
