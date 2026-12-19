# Skills

67 standalone `SKILL.md` skills (44 engineering + 23 UI and design) kept flat in this directory so Claude Code, Codex, Gemini CLI, and Antigravity can load them directly without nesting hacks.

Grouped below by workflow phase.

## Engineering (44)

### 01. Frame, spec, and route

| Skill | What it does |
|---|---|
| [`rigor-mode`](./rigor-mode/SKILL.md) | Daily front door combining playbooks, verification gates, principles, and clean prose. |
| [`figure-it-out`](./figure-it-out/SKILL.md) | Designs an auditable custom workflow when no standard playbook fits. |
| [`grill-me`](./grill-me/SKILL.md) | Interviews you one question at a time to resolve every design branch before coding. |
| [`to-spec`](./to-spec/SKILL.md) | Turns a clarified idea or interview into a concrete, buildable specification. |
| [`to-tickets`](./to-tickets/SKILL.md) | Slices a finished spec into small, vertical, ordered tickets or GitHub issues. |
| [`sharpen`](./sharpen/SKILL.md) | Rewrites your prompt to be deeper before running it. |
| [`reframe`](./reframe/SKILL.md) | Maps a fuzzy idea to expert terms and neighboring fields. |
| [`in-your-own-words`](./in-your-own-words/SKILL.md) | Makes the agent restate your goal and constraints before touching anything. |
| [`ubiquitous-language`](./ubiquitous-language/SKILL.md) | Extracts and maintains a repo `GLOSSARY.md` so code, docs, and agents share one vocabulary. |

### 02. Understand (read-only)

| Skill | What it does |
|---|---|
| [`how`](./how/SKILL.md) | Read-only walkthrough of how a subsystem works with `file:line` citations. |
| [`why`](./why/SKILL.md) | Explains why code was built this way strictly from git and PR history. |
| [`teach`](./teach/SKILL.md) | Explains what something is, how it works, and why, diagram by diagram. |
| [`recall`](./recall/SKILL.md) | Rebuilds recent working context from git state, PRs, issues, and local logs. |
| [`ketchup`](./ketchup/SKILL.md) | Summarizes what changed since your last message and every decision waiting on you. |
| [`bro`](./bro/SKILL.md) | Restates the last reply in plain spoken language with no jargon. |

### 03. Design

| Skill | What it does |
|---|---|
| [`architect`](./architect/SKILL.md) | Sketches competing types, signatures, and module boundaries before coding. |
| [`arena`](./arena/SKILL.md) | Runs parallel attempts on the same task, picks the best base, and grafts winning ideas. |
| [`swarm`](./swarm/SKILL.md) | Fans out parallel workers across independent slices or races and returns one report. |

### 04. Build and clean

| Skill | What it does |
|---|---|
| [`implement-spec`](./implement-spec/SKILL.md) | Builds a spec or ticket slice by slice, test-first, verifying every acceptance criterion. |
| [`tdd`](./tdd/SKILL.md) | Builds features or fixes bugs via vertical-slice Red-Green-Refactor, one failing test at a time. |
| [`typescript-best-practices`](./typescript-best-practices/SKILL.md) | Strict TypeScript rules for domain modeling, boundary parsing, and narrowing. |
| [`deslop`](./deslop/SKILL.md) | Strips AI-generated code slop from the branch diff while keeping checks green. |
| [`no-comments`](./no-comments/SKILL.md) | Removes fluff comments, fixes workarounds they hid, and encodes constraints in code. |
| [`technical-writing`](./technical-writing/SKILL.md) | Clear technical writing standard for docs, READMEs, RFCs, PRs, and commits. |
| [`unslop`](./unslop/SKILL.md) | Strips AI filler, clichés, and vague phrasing from any text. |

### 05. Verify and review

| Skill | What it does |
|---|---|
| [`interrogate`](./interrogate/SKILL.md) | Adversarially tries to break a diff and keeps only findings proven by running code. |
| [`blast-radius`](./blast-radius/SKILL.md) | Finds what a small change can break elsewhere and proves safety by running code. |
| [`deep-code-review`](./deep-code-review/SKILL.md) | Two-axis code review auditing spec compliance alongside structural maintainability. |
| [`benchmark-checklist`](./benchmark-checklist/SKILL.md) | Vets any speedup, latency, or eval number against 7 checks before trusting it. |
| [`create-verification-skill`](./create-verification-skill/SKILL.md) | Generates a repo-local skill and feature map to test your real app end to end. |
| [`maintain-verification-skill`](./maintain-verification-skill/SKILL.md) | Audits and updates a repo-local verification skill against source and live runs. |

### 06. Ship

| Skill | What it does |
|---|---|
| [`make-pr-easy-to-review`](./make-pr-easy-to-review/SKILL.md) | Tidies noisy commits and sharpens PR descriptions without changing behavior. |
| [`babysit`](./babysit/SKILL.md) | Watches an open PR, fixes conflicts and CI, handles clear comments, stops at merge-ready. |
| [`fix-ci`](./fix-ci/SKILL.md) | Inspects failing PR checks, extracts root errors from logs, and fixes them. |
| [`fix-merge-conflicts`](./fix-merge-conflicts/SKILL.md) | Resolves merge conflicts cleanly, regenerates lockfiles, and verifies tests. |
| [`get-pr-comments`](./get-pr-comments/SKILL.md) | Fetches and groups active PR review comments into a prioritized action list. |
| [`what-did-i-get-done`](./what-did-i-get-done/SKILL.md) | Summarizes your authored git commits over a time range into a tight status update. |

### 07. Run unattended and hand off

| Skill | What it does |
|---|---|
| [`show-me-your-work`](./show-me-your-work/SKILL.md) | Logs every major decision, reason, and proof to an append-only `decisions.tsv`. |
| [`handoff`](./handoff/SKILL.md) | Compacts the current session into a cold-start handoff file for a new chat or teammate. |

### 08. Improve the system

| Skill | What it does |
|---|---|
| [`correct`](./correct/SKILL.md) | Mines repeated agent mistakes and blocks them via architecture, types, lints, or tests. |
| [`reflect`](./reflect/SKILL.md) | Turns lessons from the current session into proposed edits on existing skills. |
| [`no-prose`](./no-prose/SKILL.md) | Audits agent markdown files, replaces enforceable rules with code or lints, and cuts bloat. |
| [`automate-me`](./automate-me/SKILL.md) | Mines your working habits to draft a personal `<your-name>-mode` skill. |

### 09. Principles

| Skill | What it does |
|---|---|
| [`engineering-principles`](./engineering-principles/SKILL.md) | 24 core rules for design, architecture, verification, delegation, and meta-improvement. |

---

## UI and design (23)

### Router

| Skill | What it does |
|---|---|
| [`design-mode`](./design-mode/SKILL.md) | Daily front door for UI work routing setup, shaping, critique, fixes, style, motion, and polish. |

### Stage 1. Setup

| Skill | What it does |
|---|---|
| [`design-init`](./design-init/SKILL.md) | Inspects the repo, asks only missing brand and user questions, and writes `PRODUCT.md`. |
| [`design-document`](./design-document/SKILL.md) | Audits existing styles and components to document real tokens in `DESIGN.md`. |
| [`extract`](./extract/SKILL.md) | Pulls repeated inline styles and patterns into reusable tokens and components. |

### Stage 2. Plan and build

| Skill | What it does |
|---|---|
| [`shape`](./shape/SKILL.md) | Plans UX flow, content hierarchy, states, and visual direction before coding. |
| [`craft`](./craft/SKILL.md) | Builds a UI screen or component end to end using real tokens, states, and semantic HTML. |

### Stage 3. Diagnose

| Skill | What it does |
|---|---|
| [`critique`](./critique/SKILL.md) | Scores UX out of 40 across Nielsen's 10 heuristics and flags AI UI slop. |
| [`audit`](./audit/SKILL.md) | Technical P0 to P3 report covering accessibility, responsiveness, theming, and speed. |

### Stage 4. Fix

| Skill | What it does |
|---|---|
| [`harden`](./harden/SKILL.md) | Fixes error/loading states, long text overflow, keyboard flows, and i18n edge cases. |
| [`clarify`](./clarify/SKILL.md) | Rewrites vague or robotic UI copy, labels, buttons, and error messages. |
| [`adapt`](./adapt/SKILL.md) | Reflows layouts cleanly across mobile, tablet, desktop, and touch devices. |
| [`optimize`](./optimize/SKILL.md) | Fixes layout shifts, heavy assets, unnecessary re-renders, and loading regressions. |
| [`onboard`](./onboard/SKILL.md) | Designs fast first-run flows, helpful empty states, and progressive disclosure. |

### Stage 5. Style

| Skill | What it does |
|---|---|
| [`layout`](./layout/SKILL.md) | Fixes spacing rhythm, grid alignment, visual grouping, and proportions. |
| [`typeset`](./typeset/SKILL.md) | Fixes font pairing, type scale, line height, measure, and tabular numbers. |
| [`colorize`](./colorize/SKILL.md) | Builds a cohesive, WCAG AA color system with restrained accents and balanced neutrals. |
| [`bolder`](./bolder/SKILL.md) | Gives safe, generic template UI a sharper point of view and stronger hierarchy. |
| [`quieter`](./quieter/SKILL.md) | Scales back loud, busy, or over-styled interfaces for calm restraint. |
| [`distill`](./distill/SKILL.md) | Strips nested boxes, extra chrome, and visual clutter the screen does not need. |

### Stage 6. Motion

| Skill | What it does |
|---|---|
| [`animate`](./animate/SKILL.md) | Adds fast, purposeful state transitions using cheap properties and reduced-motion support. |
| [`delight`](./delight/SKILL.md) | Adds subtle, earned micro-interactions to key moments without slowing work down. |
| [`overdrive`](./overdrive/SKILL.md) | Builds ambitious hero effects (spring physics, scroll motion, shaders) with clean fallbacks. |

### Stage 7. Polish (last)

| Skill | What it does |
|---|---|
| [`polish`](./polish/SKILL.md) | Final pre-ship pass fixing alignment, states, borders, copy slips, and theme parity. |
