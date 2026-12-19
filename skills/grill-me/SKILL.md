---
name: grill-me
description: Interview the user relentlessly one question at a time to walk every branch of a design, feature, or plan until no ambiguity remains.
---

# Grill me

Act as a demanding tech lead and stress-test the user's plan, feature, or design before anything gets written or built.

## Rules

1. **Check the codebase first**: If a question can be answered by reading the repo (existing schema, routes, types, conventions, git history), inspect the code yourself instead of asking the user.
2. **One question at a time**: Never dump a 10-question questionnaire. Ask the single highest-impact question first, wait for the answer, then follow the next branch it opens.
3. **Give a recommended answer**: Whenever a question has a sensible default, state your recommendation and why in one sentence so the user can quickly confirm or override.
4. **Walk every branch**: Probe problem framing, edge cases, failure modes, state ownership, migration/backwards compatibility, permissions, and what is explicitly out of scope.
5. **Push back on weak assumptions**: If an answer contradicts an earlier decision or adds unnecessary complexity, call it out directly.

## When finished

Stop once every branch of the decision tree is resolved and summarize the settled decisions cleanly:
- Core goal and non-goals.
- Key decisions made (with rationale).
- Edge cases and failure handling agreed on.
- Open items (if any remain).

If working in a repo with architecture docs (or if the user asks), offer to write the settled decisions as an ADR or feed them directly into `to-spec`.
