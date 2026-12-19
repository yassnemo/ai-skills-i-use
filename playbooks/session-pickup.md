# Session pickup

**Goal**: Take over prior in-flight work from git state, PRs, and logs without redoing completed steps.

1. **Read the existing trail first**: Check the active branch, `git log`, `git status`, `git diff` against base, any `decisions.tsv` or resume note, and relevant local logs in the active workspace (never read unrelated projects). Parse long logs in a read-only subagent so raw transcripts stay out of the main thread.
2. **Diff done vs. remaining**: Compare what is already committed or verified against the original goal. Treat prior committed state and verified evidence as authoritative instead of re-running completed work from scratch.
3. **Route the remaining work**: Switch to the matching playbook (`bug-fix.md`, `feature.md`, `refactoring.md`, `shipping.md`, etc.) to finish the remaining items.
4. **Verify before declaring done**: Before final handoff, verify the full result against the original goal on the real artifact. A prior self-report does not replace final end-to-end verification.

**Reply with**: Where the prior session stopped, what you inherited vs. re-ran, the resume point, and the final outcome.
