# Opening a PR

Runs at the end of code-changing playbooks.

1. **Isolate and clean the branch**: Work off a clean branch or git worktree cut from the base branch. Keep unrelated edits out. Run `deslop` and `no-comments` over the diff, and `interrogate` if the change is risky.
2. **Organize commits**: Rebase or squash into small, logical, landable commits (each leaving tests green).
3. **Write a clear title and briefing body**:
   - Title: `type(scope): concise summary` (naming the key symbol or subsystem when helpful).
   - Body: Under 40 lines, written with `technical-writing` and `unslop`, using only the headings that apply:
     - `## Why`
     - `## What changed`
     - `## Tradeoffs` (rejected alternatives a reviewer would ask about)
     - `## Blast radius`
     - `## Verification` (exact commands run and observed output)
4. **Open the PR**: Push the branch and run `gh pr create` (use `--base <parent-branch>` for stacked PRs). Opening a PR does not start `babysit` automatically.
