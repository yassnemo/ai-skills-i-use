---
name: shape
description: Plan the UX flow, content hierarchy, states, and visual direction of a screen or feature before writing UI code.
---

# Shape

Settle what a screen is for, how a user moves through it, and what its visual hierarchy looks like before writing markup or CSS.

## Workflow

1. **Ground in context**: Read `PRODUCT.md`, `DESIGN.md`, and neighboring screens if present.
2. **Define the user job**: State in two sentences who is on this screen, what they came to do, and what counts as done.
3. **Order the hierarchy**: Rank every piece of content on the screen into primary (the main action or answer), secondary (supporting context), and tertiary (rarely needed; hide behind progressive disclosure or drop it).
4. **Map every state**: Account for default, empty, loading, error, partial/overflow, and success states up front so none are bolted on later.
5. **Pick one clear visual direction**: Name the layout structure, focal point, density, and component primitives. Reject generic template tropes (identical card grids, nested boxes, decorative badges, unprompted gradients).
6. **Confirm constraints**: Flag any UX tradeoff or ambiguous product decision for the user before building.

Keep the plan tight and visual (short wireframe or structured outline). Once settled, hand off to `craft` to build it.
