---
name: engineering-principles
description: Compact index of 24 high-rigor engineering principles covering design, architecture, verification, delegation, and meta-improvement. Apply during non-trivial engineering work.
---

# Engineering principles

Apply the relevant principles below to non-trivial work. When a principle changes a decision, name the principle and the concrete choice it drove.

## Core
1. **Laziness protocol**: Bias toward deletion and the smallest change that solves the problem.
2. **Foundational thinking**: Get core types, data structures, and state ownership right before writing logic.
3. **Redesign from first principles**: Integrate new requirements as if they were foundational from day one instead of bolting on workarounds.
4. **Attack the premise**: When 2+ fixes sharing one assumption fail the same gate, write down the assumption and test it directly before trying another fix.
5. **Subtract before you add**: Delete dead code, redundant validators, and stale paths first, then build on the cleaner base.
6. **Minimize reader load**: Collapse one-caller wrappers, shrink mutable scope, and reduce layers between question and answer.
7. **Outcome-oriented execution**: During planned migrations/rewrites, converge on the target architecture instead of preserving throwaway compatibility shims.
8. **Experience first**: Choose user polish over implementation convenience; ship fewer finished features over more rough ones.
9. **Exhaust the design space**: For novel or contested decisions, compare 2 to 3 competing prototypes side by side before committing.
10. **Build the lever**: For repetitive or complex work, build the reusable script, codemod, or check so a reviewer can rerun the tool instead of trusting manual edits.

## Architecture
11. **Model the domain**: Encode domain rules in data structures (state machines, discriminated unions, registries) instead of scattered conditionals.
12. **Boundary discipline**: Validate and parse at system boundaries (CLI, HTTP, config, external APIs); trust internal types and keep core logic pure.
13. **Type system discipline**: Make illegal states unrepresentable, brand semantic primitives, handle variants exhaustively, and derive types from authoritative schemas.
14. **Make operations idempotent**: Design scripts, migrations, and lifecycle steps to converge to the same state across retries or partial runs.
15. **Migrate callers then delete legacy APIs**: Migrate callers and remove the old API in the same wave instead of leaving parallel legacy paths.
16. **Separate before serializing shared state**: Eliminate shared mutable state first; add locks/queues only when one shared writer is a true invariant.

## Verification
17. **Prove it works**: Verify against the real artifact (run the feature, inspect real output/diff), never a proxy or "it compiles".
18. **Fix root causes**: Trace every symptom to the first place the system went wrong; a defensive guard is a fix only if the state is legitimate.
19. **Sequence verifiable units**: Break multi-step work into small units that each end in a verifiable state, checking each before starting the next.
20. **Test behavior, not implementation**: Assert user-observable behavior so tests fail on real regressions and survive internal refactors.
21. **Explain the number**: Never trust or report a benchmark/metric without naming its limiter and ruling out measurement artifacts.

## Delegation
22. **Guard the context window**: Route bulk exploration and fan-out work to subagents; keep concise summaries in the main thread.
23. **Never block on the human**: Proceed on reversible work and let the user course-correct; reserve confirmation for irreversible actions.

## Meta
24. **Encode lessons in structure**: Whenever you write the same instruction twice, replace prose with a type, lint, test, runtime check, or script.
