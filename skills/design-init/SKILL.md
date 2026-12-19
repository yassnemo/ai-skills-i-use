---
name: design-init
description: Inspect the codebase, ask only the missing product and brand questions, and write a concise PRODUCT.md to anchor all future UI decisions.
---

# Design init

Establish the product and design brief once so future UI sessions build toward the same audience and taste instead of reinventing a template every time.

## Workflow

1. **Inspect the repo first**: Read `package.json`, routes, existing screens, copy, styles, and README to infer product purpose, stack, and current visual tone. Do not ask questions the codebase already answers.
2. **Ask only what is missing**: Ask at most 3 to 5 focused questions covering:
   - Who uses this and in what context (speed-focused daily tool, consumer app, editorial reading, internal dashboard).
   - 3 words describing how it should feel, and 2 things it must never feel like.
   - Core brand constraints (existing palette, fonts, light/dark mode support, target devices).
3. **Write `PRODUCT.md`**: Keep it under 80 lines with concrete, decision-changing sections:
   - Target user and primary jobs.
   - Visual personality and explicit anti-patterns to reject.
   - Core UX principles (density, navigation posture, copy tone).
   - Target devices, accessibility floor (WCAG AA minimum), and technical constraints.

Show `PRODUCT.md` to the user and adjust anything that sounds generic until it could only describe their product.
