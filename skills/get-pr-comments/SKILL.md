---
name: get-pr-comments
description: Fetch and group review comments and discussion threads on the active pull request into a prioritized action list.
---

# Get PR comments

Fetch all review threads and discussion comments on the active PR and turn them into a short, prioritized action list.

## Workflow

1. Resolve the active PR for the current branch (`gh pr view --json number,url,title`).
2. Fetch inline review comments, review summaries, and top-level discussion comments via `gh pr view` and `gh api repos/{owner}/{repo}/pulls/{number}/comments`.
3. Filter out already-resolved threads unless the user asked for full history.
4. Group remaining items by severity and actionability:
   - **Must fix**: Correctness bugs, broken edge cases, requested changes.
   - **Quick wins**: Clear naming, typing, or style nits.
   - **Needs decision**: Tradeoffs, design questions, or ambiguous feedback.
   - **Noise / false positives**: Automated comments that do not hold up against the code.

## Output

Return the grouped summary, a prioritized action list with `file:line` and commenter, and open questions waiting on a human answer.
