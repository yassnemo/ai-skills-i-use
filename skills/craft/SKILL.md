---
name: craft
description: Build a UI screen or component end to end from a clear design direction, using real design tokens, accessible markup, and all core states.
---

# Craft

Build a complete, shippable UI screen or component from `shape` (or a clear brief), grounded in `PRODUCT.md` and `DESIGN.md`.

## Standards while building

1. **Reuse existing tokens and primitives**: Pull colors, spacing, typography, and components from the repo's design system before adding new styles.
2. **Build real structure first**: Use semantic HTML (`button`, `nav`, `main`, `label`, proper heading levels), keyboard focus states, and accessible names from line one.
3. **Ship all real states**: Wire empty, loading, error, disabled, and overflow states cleanly rather than building only the happy path with fake short strings.
4. **Avoid AI UI defaults**: Skip generic purple gradients, nested card-in-card boxes, identical icon tiles above every heading, unnecessary borders, and placeholder marketing fluff.
5. **Verify visually**: Render the real screen across desktop and mobile viewports (and dark mode if supported), interact with its controls, and check for overflow, alignment slips, and contrast problems before declaring done.

After building, run `critique` or `audit` on anything user-facing, then finish with `polish`.
