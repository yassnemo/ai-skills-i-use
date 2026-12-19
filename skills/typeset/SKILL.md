---
name: typeset
description: Fix font selection, type scale, line height, measure, weight contrast, and readability across a UI.
---

# Typeset

Upgrade typography so text is effortless to scan and read, with clear hierarchy and intentional character.

## Rules

1. **Choose fonts with intent**: Respect `DESIGN.md` if set. If picking fonts, match the product's voice instead of blindly defaulting to `Inter` everywhere or slapping an unprompted italic display serif on a utility app. Limit to 1 or 2 families plus monospace for code and numeric data.
2. **Build clear hierarchy**: Use distinct jumps between page title, section heading, body text, and metadata through size, weight, and color contrast rather than tiny 1px differences.
3. **Tune reading comfort**:
   - Keep body copy readable (`14px` to `16px` for apps, `16px` to `18px` for long-form reading).
   - Cap long prose paragraphs around `60` to `75` characters per line (`max-w-prose`).
   - Tighten line height (`1.1` to `1.25`) and slightly tighten tracking on large headings; keep comfortable line height (`1.45` to `1.65`) on body text.
4. **Format numbers properly**: Use `font-variant-numeric: tabular-nums` on tables, counters, timers, and prices so digits align vertically and do not jitter when values update.
5. **Avoid muddled contrast**: Keep primary text crisp and secondary metadata legible (at least WCAG AA contrast). Never use faint low-contrast gray on tinted fills.

Verify headings, body text, labels, and numeric tables in the rendered app.
