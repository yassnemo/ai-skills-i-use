---
name: clarify
description: Tighten and rewrite vague, robotic, or cluttered UI copy including labels, buttons, empty states, tooltips, and error messages.
---

# Clarify

Rewrite interface copy so users immediately know what every control does and what happened without guessing. Apply `unslop` to every string.

## Rules

1. **Specific action verbs on buttons**: Replace vague `Submit`, `OK`, `Confirm`, or `Continue` with what actually happens (`Save changes`, `Delete project`, `Send invite`).
2. **Actionable error messages**: State what failed and what the user can do next in plain words. Never blame the user, never show raw stack traces or "Something went wrong" alone.
3. **Cut filler words**: Remove `Please`, `Successfully`, `Are you sure you want to...`, and redundant helper text that repeats the label right above it.
4. **One word per concept**: Use the exact same term everywhere (do not mix `Workspace`, `Project`, and `Team` for the same object).
5. **Scannable hierarchy**: Keep headings short, labels 1 to 3 words, and confirmation dialogs clear about what will be affected and whether it can be undone.

Report the before/after copy changes and keep all product terminology accurate to the codebase.
