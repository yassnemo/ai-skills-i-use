---
name: automate-me
description: Draft or update a personal <name>-mode skill from your actual working habits, past transcripts, and preferences.
---

# Automate me

Turn the user's real working conventions into a concise personal `<handle>-mode` skill.

## 1. Check for an existing mode skill

Search the project and global skills directories (`.agents/skills/`, `.claude/skills/`, `.codex/skills/`, `.gemini/skills/`, and `~/...`) for an existing `*-mode/SKILL.md`. If one exists, ask whether to update it in place (default) or start fresh.

## 2. Mine recent history (if available)

Scan recent conversation logs in the current workspace/project only (never scrape unrelated private workspaces). Look for patterns repeated at least twice:
- **Response style**: Length, tone, structure, formatting preferences.
- **Autonomy**: What to do without asking vs. when to pause.
- **Delegation**: Subagent usage, parallelism, verification posture.
- **Code & prose discipline**: Principles, lint/test standards, style rules.
- **Git & delivery**: Branches, worktrees, commits, PR habits.

Drop one-off preferences that only appeared once or were contradicted later.

## 3. Ask targeted questions

Ask at most 1 to 2 short rounds of focused questions to capture intent that hasn't shown up in logs (e.g., preferred autonomy level, non-negotiable review checks, output density). Do not dump a 20-question form.

## 4. Draft `<handle>-mode/SKILL.md`

- **Frontmatter**: `name: <handle>-mode` and a `description` triggering on their handle / mode name (not generic triggers like "write code").
- **Keep sections minimal**: Only include sections with concrete, non-default rules ("Short paragraphs; tables for comparisons", never vague filler like "Communicate clearly").
- **Reference, don't inline**: Point to other skills by name instead of pasting their contents.
- **Operational voice**: Apply `unslop` to every line. A mode skill is a sharp checklist, not a manual.

Show the draft to the user, iterate until it genuinely sounds like how they work, and save it to their chosen skills directory.
