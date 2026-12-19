---
name: extract
description: Pull repeated inline styles, magic values, and copy-pasted UI blocks into reusable design tokens and shared components.
---

# Extract

Turn repeated visual patterns into reusable design tokens and primitives so changes happen in one place instead of ten.

## Workflow

1. **Find real repetition**: Scan the target screens or stylesheets for patterns repeated 3 or more times (hardcoded colors, spacing stacks, button variants, form fields, modal shells, status badges, section headers). Do not extract one-off layouts.
2. **Choose the right level**:
   - Repeated raw values (colors, radii, shadows, type sizes): extract to semantic design tokens (CSS variables or theme config).
   - Repeated structural markup and states: extract to a small, composable component with a narrow typed API.
3. **Preserve behavior and visuals**: Replace every matching call site in the same wave so old inline styles and new components do not coexist.
4. **Update `DESIGN.md`**: Document any new token or primitive where future work will find it.
5. **Verify**: Inspect the rendered screens before and after to confirm zero visual or behavioral regressions.

Report: tokens or components extracted, call sites migrated, and verification result.
