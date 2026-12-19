---
name: to-tickets
description: Slice a finished spec into small, vertical, independently deliverable tickets or GitHub issues with explicit dependencies and acceptance criteria.
---

# To tickets

Break a specification into small, ordered engineering tickets that each deliver a thin vertical slice of verifiable value.

## Slicing rules

1. **Prefer vertical slices over horizontal layers**: Avoid "build all DB tables", "build all APIs", "build all UI" unless a shared schema or primitive is a true blocking prerequisite. Each ticket should end in working, testable behavior.
2. **Keep every ticket small**: One focused change that fits cleanly in a single reviewable PR. Split any ticket that bundles unrelated concerns.
3. **Make dependencies explicit**: Order tickets topologically and name which tickets block which, and which can run in parallel.
4. **Make every ticket self-contained**: A fresh contributor or agent reading only the ticket (plus the linked spec) should have everything needed to build and verify it.

## Ticket format

For each ticket include:
- **Title**: Action-oriented and specific.
- **Depends on**: Ticket IDs or `none`.
- **Goal**: 1 to 2 sentences on what changes for the user or system.
- **Scope**: Key files, modules, or endpoints touched (and explicit out-of-scope boundaries).
- **Acceptance criteria**: 2 to 5 checkable checkboxes copied or narrowed from the spec.
- **Verification**: Exact test or live check that proves the ticket is done.

## Output

Show the full ticket breakdown and dependency order for approval first. Once approved, either write them to the requested markdown folder or create GitHub Issues via `gh issue create` (linking parent spec and blocking issue numbers).
