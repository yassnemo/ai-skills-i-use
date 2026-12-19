---
name: recall
description: Rebuild recent working context from git state, open PRs, issues, and local session history, then return a tight current-state brief.
---

# Recall

Before starting or resuming work, rebuild the user's recent context and hand back a short brief of where things stand and what to do next.

Read only what the requested topic needs, then stop.

## 1. Lock the scope

- **Window**: Pin a concrete date range (default: last 7 days). Never silently truncate "all" to "recent N".
- **Topic**: If the user names a feature, bug, or area, stay strictly on it.
- **Workspace**: Stay in the active repo and workspace. Never read transcripts or files from unrelated projects unless asked.

If the user already provided a full state summary (branch, files, goal), use it and skip discovery. If they want to resume one specific prior session, use the `session-pickup` playbook instead.

## 2. Gather from both records

Context usually lives in two places:

1. **Local history**: Recent git branches, commits, stashes, local worktrees, and session logs in the active workspace. If scanning many logs, delegate slices to read-only subagents so raw logs stay out of the main thread.
2. **Shared record**: When the topic names a feature, subsystem, or bug, also check open/merged/reverted PRs (`gh pr list`), open issues (`gh issue list`), and any available docs or error trackers. Look for what was already tried, what got reverted, and what users still report.

## 3. Verify against live state

Check every branch, PR, and issue you surfaced against live `git` and `gh` state so you do not report stale status.

## Output

Keep the brief short enough to scan in one screen:

- **Capsule**: At most 5 bullets stating what this work is and where it stands now.
- **Threads**: One line per thread with a status tag: `[merged #N]`, `[open PR #N]`, `[in flight <branch>]`, `[verified, uncommitted]`, `[reverted #N]`, or `[planned]`.
- **Problems**: At most 5 recurring issues, user reports, or reverted attempts so the next pass starts where the last one stopped.
- **Next move**: One concrete next action.

Cite sources (PR number, commit SHA, issue ID, or log path) and apply `unslop` before replying.
