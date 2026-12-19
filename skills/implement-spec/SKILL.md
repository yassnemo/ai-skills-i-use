---
name: implement-spec
description: Implement a written spec or ticket slice by slice, test-first, verifying every acceptance criterion on the real code before finishing.
---

# Implement spec

Execute a finalized spec or ticket cleanly without drifting from its requirements or inventing unrequested scope.

## Workflow

1. **Read the spec completely**: Inspect the spec or ticket, linked ADRs, `GLOSSARY.md`, and the touched codebase areas (`how`). Flag any contradiction between the spec and current code before writing logic.
2. **Check the shape**: If the spec leaves module boundaries or types open, settle them with `architect` first.
3. **Build in vertical slices**: Work through acceptance criteria one small slice at a time using `tdd` (write one failing behavioral test, implement the minimal code to pass it, refactor, repeat). Keep each commit small and green.
4. **Check every acceptance criterion**: Walk the spec's checklist line by line and prove each item with real test output or live app execution. Never mark a criterion done from reading code alone.
5. **Clean and review**: Run `deslop`, `no-comments`, and `deep-code-review` (checking both spec compliance and code quality) before opening the PR.

## Guardrails

- Do not add features, flags, or abstractions outside the spec.
- If a spec requirement turns out to be impossible or harmful during implementation, stop and surface the exact conflict instead of silently changing the contract.

## Report

Return a checklist mapping every acceptance criterion in the spec to its verification command and observed result, plus any spec gaps surfaced.
