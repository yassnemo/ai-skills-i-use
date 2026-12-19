---
name: tdd
description: Build features or fix bugs using strict vertical-slice Red-Green-Refactor: write one failing behavioral test first, confirm it fails for the right reason, implement the smallest passing change, then refactor.
---

# TDD

Use vertical-slice test-driven development for bug fixes and new behavior whenever a clear, cheap local test path exists. Skip adding a new unit test if it would require brittle mocks or heavy fixture churn, and use the closest executable behavioral check instead.

## Workflow (one slice at a time)

Never write a giant batch of tests up front before implementing code. Work strictly one small behavioral slice at a time:

1. **Name the single behavior**: Define the exact observable input and outcome for this slice (or the exact bug reproduction).
2. **Pick the narrowest real suite**: Use the closest existing unit, component, or integration suite running real modules.
3. **Red**: Write one focused test asserting observable behavior through public boundaries, not private internals.
4. **Confirm it fails for the right reason**: Run the test before writing production code. If it passes or fails on setup/syntax instead of the missing behavior, fix the test first.
5. **Green**: Write the smallest clean code that makes the test pass without unrelated edits.
6. **Refactor**: Once green, tighten duplication, naming, or types while keeping all tests passing, then move to the next slice.

## Guardrails

- Prefer no new test over a bad test (one that tests mocks, pins private implementation details, or flakes on timing).
- Never weaken existing assertions unless intended behavior genuinely changed.
- Keep fixture changes minimal and focused.

## Report

Report the evidence, not just "done":
- Failing-before test command and failure output.
- Passing-after test command and surrounding checks run.
- If a unit test was impractical, state why and name the executable regression check used instead.
