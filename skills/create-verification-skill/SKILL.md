---
name: create-verification-skill
description: Generate a project-local verification skill with a feature map so agents can launch, drive, and prove real app behavior end to end.
---

# Create a verification skill

Generate a project-local verification skill (`verify-<app>/SKILL.md`) that lets any future agent launch the app, exercise real user flows, capture proof artifacts, and clean up safely. Write it for an agent reading cold mid-task.

## 1. Inspect the repo first

Answer these from the codebase (ask the user only for what cannot be observed):
- **Surface**: Web UI, CLI/TUI, desktop app, API, mobile app, or library.
- **Run**: Exact local dev/build command, ports, env vars, seed data, and auth.
- **Drive**: Existing harnesses first (Playwright, Cypress, expect/PTY, HTTP endpoints, debug ports); otherwise choose the simplest reliable driver.
- **Observe**: Screenshots, terminal transcripts, HTTP responses, logs, exit codes, DB rows.
- **Isolate**: Whether two instances can run side by side (ports, temp data dirs). If not, state explicitly to refuse double-driving a shared instance.

Fix or report a broken build/start before generating the skill.

## 2. Generate `verify-<app>/SKILL.md`

Place the skill in the repo's skill directory (e.g. `.agents/skills/verify-<app>/SKILL.md`, `.claude/skills/verify-<app>/SKILL.md`, or `.gemini/skills/verify-<app>/SKILL.md`) with valid YAML frontmatter (`name` and `description`) and these grounded sections (no placeholders):

- **Launch**: Exact command from a clean data dir (including migrations/seeds) and the concrete readiness signal (usable state, not just an open port).
- **Doctor**: One read-only check confirming the instance is healthy, right build, right port, and valid auth.
- **Drive**: Exact test commands and stable selectors (ARIA labels, `data-testid`, routes, prompt strings, not brittle coordinates).
- **Evidence**: What proof to capture and where it is stored. Require testing the real user path, capturing both action and resulting state/side effects, and verifying what any dry-run mode actually skips.
- **Cleanup**: Tear down only processes/containers/temp dirs started by the run (never kill by generic process name). Cleanup must never delete the captured evidence.
- **Helpers**: Any helper scripts must be executable with exact usage shown.

## 3. Seed the feature map

Create `verify-<app>/features/README.md` plus one markdown file per top user-facing feature (start with 3 to 5). Each feature file has four sections:
- `## Sub-features`
- `## How to get to it (user POV)`
- `## Driving it with <harness>`
- `## Gotchas`

Never weaken a user journey to make it pass; if seed data is missing a precondition, report the failure and document it in `Gotchas`.

## 4. Prove the skill before finishing

Execute the generated skill end to end once: Launch, Doctor, drive one mapped feature, capture evidence, Cleanup, and confirm evidence still exists after cleanup. Fix anything that breaks and clean up after failed runs too. A verification skill that has never been executed is a draft, not done.
