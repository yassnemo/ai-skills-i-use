---
name: deep-code-review
description: Strict two-axis code review auditing spec and intent compliance alongside structural maintainability, giant files, spaghetti conditionals, and simplification opportunities.
---

# Deep code review

Run a harsh two-axis audit on the current branch diff (or target files). Do not rubber-stamp code because tests pass. Evaluate spec compliance and structural maintainability independently (use separate read-only subagents for each axis on large diffs).

## Axis 1: Spec and intent compliance

Check whether the diff actually solves the stated goal, ticket, or spec:

- Every required behavior and edge case in the spec or prompt is implemented and covered by real verification.
- Zero silent requirement drops, half-wired paths, or unrequested scope creep.
- Error handling, permissions, and boundary contracts match what callers and users expect.

## Axis 2: Structural maintainability

Look for structural simplifications that delete whole branches, wrappers, or layers while keeping behavior identical:

1. **Look for structural deletion first**: Ask whether reframing the data model or ownership boundary eliminates conditionals, modes, or helpers entirely.
2. **Guard file size**: Treat pushing a file from under 1,000 lines to over 1,000 lines as a presumptive blocker unless there is a clear structural reason and clean organization.
3. **Reject spaghetti branching**: Flag ad-hoc `if` statements, one-off booleans, or narrow special cases bolted onto busy flows. Move them into a typed state model, dispatcher, or dedicated module.
4. **Prefer direct code over magic**: Flag pass-through wrappers, identity abstractions, and clever indirection that hide simple data shapes without reducing reader load.
5. **Tighten types and boundaries**: Question new `any`, `unknown`, unsafe casts, optional-field bags, and silent fallbacks that paper over unclear invariants.
6. **Keep logic in the right layer**: Flag feature-specific checks leaking into shared modules and bespoke helpers that duplicate an existing canonical utility.
7. **Flag brittle orchestration**: Call out sequential async flows that should be independent and partial-update paths that leave state half-applied.

## Priority order

Report high-conviction findings first and skip cosmetic nits when real issues exist:

1. Spec gaps, broken contracts, and unrequested scope creep.
2. Structural regressions and missed major simplifications.
3. Spaghetti branching and state-model leaks.
4. Bad boundaries, type escapes, and unnecessary abstractions.
5. File-size growth, layer violations, and duplicated helpers.

## Output

Keep the tone direct and matter-of-fact. Do not soften real regressions.

- **Verdict**: Approve, approve with targeted cleanup, or request restructure.
- **Findings**: Grouped by axis (`Spec compliance` and `Maintainability`), each with `file:line`, what is wrong, and a concrete fix or simpler shape.
- **For large reviews (multiple subsystems)**: Write one readable summary plus per-subsystem detail files in a scratch directory and link them instead of dumping one giant wall of text.
