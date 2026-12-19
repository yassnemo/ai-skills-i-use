# Architecture

Dumping dozens of random prompt files into a folder breaks down fast. Agents forget half of them, rules contradict each other, and you end up repeating the same instructions every session.

This repo splits everything into four layers:

```mermaid
flowchart TD
    A["1. Front doors<br/>Daily router skills (rigor-mode, design-mode)"] --> B["2. Playbooks<br/>Step-by-step checklists by job type<br/>(bug-fix, feature, ui-design, shipping)"]
    B --> C["3. Specialist skills<br/>Single-purpose moves called when needed<br/>(how, architect, tdd, critique, unslop)"]
    C --> D["4. Principles<br/>Short rules that hold quality up<br/>(engineering-principles)"]
```

- Talk to Layer 1 (`rigor-mode` for engineering, `design-mode` for UI and frontend design) for most real work.
- Layer 1 picks a playbook (Layer 2) based on the task.
- The playbook calls specialist skills (Layer 3) at the exact step they matter.
- `engineering-principles` (Layer 4) keeps design, verification, and cleanup honest without repeating rules everywhere.

You never have to memorize all 67 skills.

## Repository layout

```text
agent-skills/
├── README.md          # Quick index and install commands
├── skills/            # 67 flat <skill-name>/SKILL.md folders (44 engineering + 23 UI/design)
│   └── README.md      # Skills grouped by workflow phase and design stage
├── playbooks/         # 20 step-by-step job checklists
├── docs/              # Architecture notes and day-to-day workflow chains
└── scripts/           # Cross-platform install scripts (install.sh, install.ps1)
```

Skills stay flat inside `skills/` because Claude Code, Codex, Gemini CLI, and Antigravity all discover `<skill-name>/SKILL.md` directly inside a tool's skills folder. Grouping by phase lives in [`skills/README.md`](../skills/README.md) so the directory stays easy to browse without breaking auto-discovery.

## The 80/20 starting set

If you want to start small before using everything, learn these first:

1. `rigor-mode` as your daily default for engineering work, and `design-mode` for frontend UI work.
2. `how` and `why` when reading unfamiliar code (behavior now vs. git history).
3. `teach` when you want a plain explanation built up diagram by diagram.
4. `architect` before writing cross-boundary code, and `shape` before building a UI screen.
5. `interrogate` and `blast-radius` for backend/logic diffs; `critique` and `audit` for UI screens.
6. `unslop` and `bro` to strip AI filler and translate jargon into plain speech.
7. `ketchup` when coming back to a long thread to see what changed and what waits on you.
8. `correct` and `reflect` when the agent repeats a mistake and you want to fix it permanently.

See [`workflows.md`](./workflows.md) for how these connect in day-to-day work.

## Designing your own setup

If you fork this or build your own skill set for another domain (product, ops, writing, infra), five rules keep it clean:

1. **Keep clear front doors (`<your-name>-mode`)**: Use `automate-me` to draft your own. State your non-negotiables, route tasks to playbooks, and point to specialist skills by name.
2. **Separate jobs from moves**: A playbook is a multi-step job ("fix a bug", "ship a UI screen", "land a PR"). A skill is one reusable move ("write a failing test", "strip AI filler", "audit contrast").
3. **Never duplicate instructions**: Each skill lives in one `SKILL.md`. Other skills and playbooks reference it by name instead of pasting its body.
4. **Enforce rules in code before adding prose**: When an agent repeats a mistake, climb this ladder from top to bottom: architecture, types or schemas, lint or CI check, behavioral test, and prompt prose last.
5. **Keep install folders flat**: Organize docs however you like, but ship `<skill-name>/SKILL.md` one level deep so every CLI discovers them out of the box.
