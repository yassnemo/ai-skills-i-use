---
name: to-spec
description: Turn an idea, discussion, or grill-me session into a crisp, buildable specification with user stories, acceptance criteria, non-goals, and verification plan.
---

# To spec

Convert a clarified discussion or feature idea into a concise, unambiguous specification that an engineer or agent can build and verify against without guessing.

## Before writing

1. Inspect the codebase to ground file paths, domain terms (`GLOSSARY.md` if present), existing APIs, and constraints.
2. If major product or architecture forks are still unresolved, run `grill-me` first instead of papering over unknowns with vague spec language.

## Spec structure

Keep the spec short, concrete, and unslopped (`technical-writing` + `unslop`). Include only sections that carry real decisions:

- **Problem and goal**: What is broken or missing today, who feels it, and what success looks like.
- **Non-goals**: What this spec explicitly will not do so scope stays contained.
- **User flows and behavior**: Concrete end-to-end flows covering happy paths, edge cases, error states, and permissions.
- **Technical shape**: Data model changes, API/module contracts, state ownership, and migration notes (run `architect` first for cross-boundary work).
- **Acceptance criteria**: Numbered, falsifiable statements that a reviewer or test can verify pass/fail.
- **Verification plan**: Exact automated tests and live checks needed to prove the spec is met.

Save the spec where the repo keeps specs (or ask if unsure), then offer to slice it with `to-tickets` or build directly with `implement-spec`.
