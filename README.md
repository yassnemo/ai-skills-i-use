# Agent skills

67 portable `SKILL.md` skills (44 engineering + 23 UI/design) and 20 task playbooks. Works in Claude Code, Codex, Gemini CLI, and Antigravity.

## Engineering skills (straight to the point)

| Skill | What it does |
|---|---|
| [`rigor-mode`](./skills/rigor-mode/SKILL.md) | Daily front door combining playbooks, verification gates, principles, and clean prose. |
| [`figure-it-out`](./skills/figure-it-out/SKILL.md) | Designs an auditable workflow when no standard playbook fits. |
| [`sharpen`](./skills/sharpen/SKILL.md) | Rewrites your prompt to be deeper before running it. |
| [`reframe`](./skills/reframe/SKILL.md) | Maps your fuzzy idea to expert terms and neighboring fields. |
| [`in-your-own-words`](./skills/in-your-own-words/SKILL.md) | Makes the agent restate your goal before touching anything. |
| [`grill-me`](./skills/grill-me/SKILL.md) | Interviews you one question at a time to resolve every design branch before coding. |
| [`to-spec`](./skills/to-spec/SKILL.md) | Turns a clarified idea or interview into a concrete, buildable specification. |
| [`to-tickets`](./skills/to-tickets/SKILL.md) | Slices a finished spec into small, vertical, ordered tickets or GitHub issues. |
| [`implement-spec`](./skills/implement-spec/SKILL.md) | Builds a spec or ticket slice by slice, test-first, verifying every acceptance criterion. |
| [`ubiquitous-language`](./skills/ubiquitous-language/SKILL.md) | Extracts and maintains a repo `GLOSSARY.md` so code, docs, and agents share one vocabulary. |
| [`handoff`](./skills/handoff/SKILL.md) | Compacts the current session into a cold-start handoff file for a new chat or teammate. |
| [`unslop`](./skills/unslop/SKILL.md) | Strips AI filler, clichés, and vague phrasing from text. |
| [`bro`](./skills/bro/SKILL.md) | Restates the last reply in plain human language, no jargon. |
| [`ketchup`](./skills/ketchup/SKILL.md) | Summarizes what changed since your last message and decisions waiting on you. |
| [`recall`](./skills/recall/SKILL.md) | Rebuilds recent working context from git state, PRs, issues, and local logs. |
| [`show-me-your-work`](./skills/show-me-your-work/SKILL.md) | Logs every major decision, reason, and proof to an append-only `decisions.tsv`. |
| [`how`](./skills/how/SKILL.md) | Read-only walkthrough of how a subsystem works with `file:line` citations. |
| [`why`](./skills/why/SKILL.md) | Explains why code was built this way from git and PR history, never guesses. |
| [`teach`](./skills/teach/SKILL.md) | Explains what something is, how it works, and why, built up diagram by diagram. |
| [`architect`](./skills/architect/SKILL.md) | Sketches competing types, signatures, and module boundaries before coding. |
| [`arena`](./skills/arena/SKILL.md) | Runs parallel attempts on the same task, picks the best base, grafts winning ideas. |
| [`swarm`](./skills/swarm/SKILL.md) | Fans out parallel workers across slices or races and returns one report. |
| [`tdd`](./skills/tdd/SKILL.md) | Builds features or fixes bugs via vertical-slice Red-Green-Refactor, one failing test at a time. |
| [`typescript-best-practices`](./skills/typescript-best-practices/SKILL.md) | Strict TypeScript rules for domain modeling, boundary parsing, and narrowing. |
| [`deslop`](./skills/deslop/SKILL.md) | Strips AI-generated code slop from the branch diff while keeping checks green. |
| [`no-comments`](./skills/no-comments/SKILL.md) | Strips fluff comments, fixes workarounds they hid, encodes constraints in code or lints. |
| [`technical-writing`](./skills/technical-writing/SKILL.md) | Clear writing standard for docs, READMEs, RFCs, PR descriptions, and commits. |
| [`interrogate`](./skills/interrogate/SKILL.md) | Adversarially tries to break your diff; keeps only findings proven by running code. |
| [`blast-radius`](./skills/blast-radius/SKILL.md) | Finds what a small change can break elsewhere and proves safety by running code. |
| [`deep-code-review`](./skills/deep-code-review/SKILL.md) | Two-axis code review auditing spec compliance alongside structural maintainability. |
| [`benchmark-checklist`](./skills/benchmark-checklist/SKILL.md) | Vets any speedup, latency, or eval number against 7 checks before trusting it. |
| [`create-verification-skill`](./skills/create-verification-skill/SKILL.md) | Generates a repo-local skill and feature map to test your real app end to end. |
| [`maintain-verification-skill`](./skills/maintain-verification-skill/SKILL.md) | Audits and updates a repo-local verification skill against source and live runs. |
| [`make-pr-easy-to-review`](./skills/make-pr-easy-to-review/SKILL.md) | Tidies noisy commits and sharpens PR descriptions without changing behavior. |
| [`babysit`](./skills/babysit/SKILL.md) | Watches an open PR, fixes conflicts and CI, handles clear comments, stops at merge-ready. |
| [`fix-ci`](./skills/fix-ci/SKILL.md) | Inspects failing PR checks, extracts root errors from logs, and fixes them. |
| [`fix-merge-conflicts`](./skills/fix-merge-conflicts/SKILL.md) | Resolves merge conflicts cleanly, regenerates lockfiles, and verifies tests. |
| [`get-pr-comments`](./skills/get-pr-comments/SKILL.md) | Fetches and groups active PR review comments into a prioritized action list. |
| [`what-did-i-get-done`](./skills/what-did-i-get-done/SKILL.md) | Summarizes your authored commits over a time range into a tight status update. |
| [`engineering-principles`](./skills/engineering-principles/SKILL.md) | 24 core rules for design, architecture, verification, and delegation. |
| [`correct`](./skills/correct/SKILL.md) | Mines repeated agent mistakes and blocks them via architecture, types, lints, or tests. |
| [`reflect`](./skills/reflect/SKILL.md) | Turns lessons from the current session into proposed edits on existing skills. |
| [`no-prose`](./skills/no-prose/SKILL.md) | Audits agent markdown files, replaces enforceable rules with code or lints, cuts bloat. |
| [`automate-me`](./skills/automate-me/SKILL.md) | Mines your working habits to draft a personal `<your-name>-mode` skill. |

## UI and design skills (7-stage workflow)

| Skill | What it does |
|---|---|
| [`design-mode`](./skills/design-mode/SKILL.md) | Front door for frontend UI work routing setup, shaping, critique, fixes, style, motion, and polish. |
| [`design-init`](./skills/design-init/SKILL.md) | Inspects the repo, asks only missing brand/user questions, and writes `PRODUCT.md`. |
| [`design-document`](./skills/design-document/SKILL.md) | Audits existing styles and components to document real tokens in `DESIGN.md`. |
| [`extract`](./skills/extract/SKILL.md) | Pulls repeated inline styles and patterns into shared tokens and components. |
| [`shape`](./skills/shape/SKILL.md) | Plans UX flow, content hierarchy, states, and visual direction before coding. |
| [`craft`](./skills/craft/SKILL.md) | Builds a UI screen or component end to end with real tokens, states, and semantic HTML. |
| [`critique`](./skills/critique/SKILL.md) | Scores UX out of 40 against Nielsen's 10 heuristics and flags AI UI slop. |
| [`audit`](./skills/audit/SKILL.md) | Technical P0 to P3 report on accessibility, responsiveness, theming, and frontend speed. |
| [`harden`](./skills/harden/SKILL.md) | Fixes error/loading states, long text overflow, keyboard navigation, and i18n edge cases. |
| [`clarify`](./skills/clarify/SKILL.md) | Rewrites vague or robotic UI copy, buttons, labels, and error messages. |
| [`adapt`](./skills/adapt/SKILL.md) | Makes layouts reflow cleanly across mobile, tablet, desktop, and touch devices. |
| [`optimize`](./skills/optimize/SKILL.md) | Fixes layout shifts, heavy assets, unnecessary re-renders, and loading regressions. |
| [`onboard`](./skills/onboard/SKILL.md) | Designs fast first-run flows, helpful empty states, and progressive disclosure. |
| [`layout`](./skills/layout/SKILL.md) | Fixes spacing rhythm, grid alignment, visual grouping, and screen proportions. |
| [`typeset`](./skills/typeset/SKILL.md) | Fixes font pairing, type scale, measure, line height, and tabular numbers. |
| [`colorize`](./skills/colorize/SKILL.md) | Builds a cohesive, WCAG AA color system with restrained accents and balanced neutrals. |
| [`bolder`](./skills/bolder/SKILL.md) | Gives safe, generic template UI a sharper point of view and stronger focal hierarchy. |
| [`quieter`](./skills/quieter/SKILL.md) | Scales back loud, busy, or over-styled interfaces for calm restraint. |
| [`distill`](./skills/distill/SKILL.md) | Strips nested boxes, extra chrome, and clutter the screen does not need. |
| [`animate`](./skills/animate/SKILL.md) | Adds fast, purposeful state transitions using cheap properties and reduced-motion support. |
| [`delight`](./skills/delight/SKILL.md) | Adds subtle, earned micro-interactions to key user moments without slowing work down. |
| [`overdrive`](./skills/overdrive/SKILL.md) | Builds ambitious hero visual effects (spring physics, scroll motion, shaders) with fallbacks. |
| [`polish`](./skills/polish/SKILL.md) | Final pre-ship pass fixing alignment, states, borders, copy slips, and theme parity. |

Browse skills grouped by phase in [`skills/README.md`](./skills/README.md), task checklists in [`playbooks/`](./playbooks/README.md), and how the layers fit together in [`docs/architecture.md`](./docs/architecture.md) and [`docs/workflows.md`](./docs/workflows.md).

---

## Repo layout

```text
agent-skills/
├── skills/       # 67 flat <skill-name>/SKILL.md folders ready to install
├── playbooks/    # 20 step-by-step checklists (bug-fix, feature, ui-design, shipping, ...)
├── docs/         # Architecture overview and day-to-day workflow chains
└── scripts/      # Install scripts for Windows (install.ps1) and macOS/Linux (install.sh)
```

---

## How to install

All four tools use the same `<skill-name>/SKILL.md` folder format. Copy the skill folders inside `skills/` into each tool's skills directory, or run the install script.

### Where each tool loads skills

| Tool | Global (all projects) | Per-project (one repo) |
|---|---|---|
| **Claude Code** | `~/.claude/skills/` | `<repo>/.claude/skills/` |
| **Codex (CLI / App)** | `~/.codex/skills/` | `<repo>/.codex/skills/` or `<repo>/.agents/skills/` |
| **Gemini CLI** | `~/.gemini/skills/` (or `~/.agents/skills/`) | `<repo>/.gemini/skills/` (or `<repo>/.agents/skills/`) |
| **Antigravity** | `~/.gemini/config/skills/` | `<repo>/.agents/skills/` |

*(Tip: Codex, Gemini CLI, and Antigravity all read `.agents/skills/` at the repo root, so one copy there covers all three.)*

### Quick install (Windows PowerShell)

```powershell
# Install globally for all four tools
.\scripts\install.ps1

# Or pick one tool (claude, codex, gemini, antigravity)
.\scripts\install.ps1 -Tool claude

# Or install into a single repo (.agents/skills and .claude/skills)
.\scripts\install.ps1 -Project C:\path\to\your-repo
```

### Quick install (macOS / Linux)

```bash
# Install globally for all four tools
./scripts/install.sh

# Or pick one tool (claude, codex, gemini, antigravity)
./scripts/install.sh --tool claude

# Or install into a single repo (.agents/skills and .claude/skills)
./scripts/install.sh --project /path/to/your-repo
```

Pass `--dry-run` (or `-DryRun` in PowerShell) to preview what will be copied without writing files.

### Using them after install

Restart your CLI or session, then invoke any skill by name:

- **Claude Code**: `/rigor-mode`, `/design-mode`, `/sharpen`, `/critique`, etc.
- **Codex**: `$rigor-mode`, `$design-mode`, `$critique`, or ask by skill name.
- **Gemini CLI**: `/skills` to list them, or ask to use a skill by name (for example, "use `interrogate` on this diff").
- **Antigravity**: Mention the skill name in chat (for example, "run `design-mode`" or "use `critique` on this page").

## License

[MIT](./LICENSE)
