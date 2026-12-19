---
name: design-document
description: Audit existing stylesheets, tokens, and components to document the real visual system in DESIGN.md without inventing rules that do not exist in code.
---

# Design document

Capture the project's actual design system in `DESIGN.md` so future edits stay consistent instead of drifting with one-off hex codes and arbitrary spacing.

## Workflow

1. **Read the real styles**: Inspect CSS variables, Tailwind config, theme files, global stylesheets, and core UI primitives (`Button`, `Input`, `Card`, `Dialog`, etc.).
2. **Record what actually exists**: Document only verified values from the codebase:
   - **Color tokens**: Background, surface, border, text hierarchy, primary/accent, and semantic status colors (note light and dark modes).
   - **Typography**: Font families, scale, weights, line heights, and monospace usage.
   - **Spacing and layout**: Base spacing unit, container widths, grid patterns, and breakpoints.
   - **Elevation and shape**: Border radii, border weights, shadows, and z-index layers.
   - **Motion**: Standard durations, easing curves, and reduced-motion rules.
   - **Core primitives**: Where shared UI components live and how to import them.
3. **Flag drift separately**: List inconsistent hex values, stray font sizes, or duplicated component patterns in a short `## Drift to clean up` section instead of pretending the codebase is cleaner than it is.

Write `DESIGN.md` concisely so an agent can scan it in under a minute before touching UI code.
