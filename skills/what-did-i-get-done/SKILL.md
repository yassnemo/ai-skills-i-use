---
name: what-did-i-get-done
description: Summarize your authored git commits over a requested time window into a tight, factual status update.
---

# What did I get done

Summarize the commits you authored over a given time window (such as yesterday, last 3 days, or last week) into a short, factual status update.

## Workflow

1. Resolve the requested window into explicit calendar dates.
2. Query git history for the current `git config user.email` within that date range, excluding merge commits and uncommitted work:
   ```bash
   git log --author="$(git config user.email)" --no-merges --since="<start>" --until="<end>" --stat
   ```
3. Focus on meaningful behavior, feature, bug-fix, and architecture changes. Skip formatting, import sorting, and cosmetic churn.
4. Describe what shipped functionally without guessing intent or padding with filler.

## Output

- Actual date range covered.
- One short summary paragraph suitable for standup or a weekly update.
- Optional 2 to 5 concrete bullets for major shipped items only.
