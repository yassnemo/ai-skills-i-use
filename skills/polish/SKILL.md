---
name: polish
description: Run a final pre-ship visual and interaction finish pass fixing alignment, spacing, contrast, hover/focus states, and rough edges.
---

# Polish

Run this last, right before shipping a UI change. Fix the small visual and interaction rough edges that separate "almost done" from "feels finished".

## Checklist

1. **Optical alignment and spacing**: Fix 1 to 3px icon/text baseline slips, uneven padding, awkward line wraps, orphaned words in headings, and inconsistent gap sizes.
2. **Interactive states**: Confirm every button, link, input, row, and tab has deliberate hover, active/pressed, focus-visible, and disabled states using the right cursor (`pointer` on clickable controls, `default` on plain text, `not-allowed` only when appropriate).
3. **Borders, radii, and shadows**: Check nested corner radii (inner radius = outer radius minus padding), consistent border opacity, and clean dark/light theme parity.
4. **Copy and micro-details**: Catch typos, inconsistent casing, awkward truncation, raw dates/numbers missing formatting or `tabular-nums`, and leftover placeholder text or debug logs.
5. **Final live sweep**: Walk through the screen at desktop and mobile widths, tab through with a keyboard, and check zero console errors or warnings.

Keep edits tight and visual; do not redesign architecture during a polish pass. Report what you tightened and confirm the final live check.
