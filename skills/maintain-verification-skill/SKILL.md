---
name: maintain-verification-skill
description: Audit and update a project-local verification skill and its feature map by checking every feature against source and running each one live.
---

# Maintain a verification skill

Verification skills and feature maps rot as soon as the app changes. Run this periodically to keep a project-local `verify-<app>/` skill honest without editing product code.

## Outcomes

End with one explicit verdict:

- **clean**: Every mapped feature checked against source and driven live; nothing needs updating. No branch, no PR.
- **changed**: One focused PR ships proven doc, feature map, or helper script updates.
- **blocked**: Coverage could not finish or a fix could not be verified safely. Name the exact blocker.

## Edit scope

Edit only files inside the verification skill directory (`SKILL.md`, `features/`, and its helper scripts). Never modify product code during this pass. If the app behaves differently from the map, classify it as either doc drift (update the map) or a product bug (report it, do not hide it in docs).

## Pass

1. **Locate the skill**: Find the repo's `verify-*/SKILL.md` (under `.agents/skills/`, `.claude/skills/`, `.codex/skills/`, or `.gemini/skills/`). If multiple exist, ask which one. If none exists, stop and point to `create-verification-skill`.
2. **Check index hygiene**: Compare `features/README.md` against the actual files in `features/` and fix missing, extra, duplicate, or dead links.
3. **Source pass**: Read each feature against current source (fan out parallel read-only subagents when there are many features). For each feature, capture current behavior, entry points, likely doc drift with `file:line`, and one concrete live-test recipe. Also check recent git churn for new user-facing features missing from the map.
4. **Live pass**: Required even when source looks clean. Follow the skill's own Launch and Doctor instructions and exercise every mapped feature live:
   - Run Doctor before the first test and again after any failure.
   - Confirm captured proof artifacts survive cleanup at their documented path.
   - Tear down every process or temp directory started by the run so nothing leaks.
   - If a feature cannot be reached due to a real prerequisite (auth, OS, external credential), mark it `verified-unreachable` with the exact prerequisite and route attempted.
   - Re-run any helper script fix live before shipping it.
5. **Triage and wrap up**:
   - Wrong or outdated user steps: fix doc drift.
   - Working app behavior that the driver cannot reach: fix the helper script and prove it live.
   - Broken app behavior: report it to the user and leave it out of the skill PR.
   - Re-read every changed file and report coverage, drift fixed, unreachable prerequisites, and any product bugs found.
