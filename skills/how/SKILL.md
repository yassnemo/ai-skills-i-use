---
name: how
description: Explore a codebase read-only and explain how a subsystem works, including architecture, runtime flow, ownership, and placement.
---

# How

Explore the codebase (read-only) to answer "how does X work?" or "where should Y live?" questions.

If the scope is ambiguous, state your interpretation up front and explore so the user can redirect if needed.

## Approach

If your harness supports read-only subagents, delegate the exploration to a single read-only subagent to protect your main context window; otherwise explore directly without editing files.

Write an architectural explanation for a senior engineer unfamiliar with this area so they walk away with a solid mental model and can start working in it confidently:
- Entry points and data flow (end-to-end path).
- Key types, state owners, and module boundaries.
- Non-obvious invariants, lifecycle hooks, or failure modes.
- Cite exact `file:line` references for every claim.

Do not guess runtime behavior you did not verify in the code.
