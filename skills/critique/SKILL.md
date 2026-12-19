---
name: critique
description: Run a strict UX and design review scored out of 40 across Nielsen's 10 heuristics, plus cognitive load and AI UI slop checks, ranked by what to fix first.
---

# Critique

Evaluate an interface like a blunt design director. Read the code and inspect the live rendered screen when possible. Report concrete flaws and route each to the skill that fixes it. Do not edit code unless asked.

## 1. Score Nielsen's 10 usability heuristics (0 to 4 each, out of 40)

Score each item honestly (`0` broken, `1` poor, `2` passable, `3` solid, `4` sharp) with one concrete observation:

1. Visibility of system status.
2. Match between system and real world.
3. User control and freedom.
4. Consistency and standards.
5. Error prevention.
6. Recognition rather than recall.
7. Flexibility and efficiency of use.
8. Aesthetic and minimalist design.
9. Help users recognize, diagnose, and recover from errors.
10. Help and documentation (only where needed).

## 2. Run three blunt checks

- **Design specificity verdict**: Could this screen belong to any generic SaaS template, or does it clearly fit this product and audience?
- **Cognitive load check**: Flag decision points showing more than 4 competing options at once, competing primary buttons, unclear grouping, or walls of ungrouped controls.
- **AI slop check**: Flag default font stacks without intent, purple-to-blue gradients, cards nested inside cards, gray text on colored fills, rounded-square icon tiles above every heading, status-chip soup, and identical card grids forcing unrelated data into the same box.

## 3. Output

- **Score**: `X / 40` with the 10-row heuristic table.
- **Specificity and slop verdict**: Direct 2 to 4 sentence call.
- **Priority fixes (P0 to P3)**: Ordered from most damaging UX or visual flaw downward, naming the exact element and the follow-up skill (`distill`, `layout`, `typeset`, `colorize`, `clarify`, `harden`, `bolder`, `quieter`, `polish`).
