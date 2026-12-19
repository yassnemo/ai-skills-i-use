---
name: colorize
description: Build or fix a cohesive, accessible UI color system with intentional neutral surfaces, restrained accents, and verified contrast.
---

# Colorize

Bring intentional color and contrast to drab, muddy, or clashing interfaces while keeping every text and control accessible.

## Rules

1. **Assign clear roles, not random hex codes**: Define semantic tokens for canvas background, elevated surface, subtle border, primary/secondary text, one primary accent, and semantic states (success, warning, danger, info).
2. **Use perceptual balance (OKLCH when supported)**: Derive shades and tinted neutrals coherently so lightness and chroma stay balanced across light and dark modes instead of harsh pure `#000`/`#fff` or muddy grays.
3. **Keep accent color scarce**: Reserve the primary accent for primary actions, active states, and key focus points. When everything is accented, nothing stands out.
4. **Kill AI color clichés**: Remove unprompted purple-to-blue gradients, neon glow borders on dark cards, rainbow status-chip soup, and low-contrast gray text sitting on colored backgrounds.
5. **Verify contrast everywhere**: Meet WCAG AA minimum (4.5:1 for normal text, 3:1 for large text and UI controls) in both light and dark themes, including hover, active, and disabled states.

Update `DESIGN.md` tokens if you establish or refine the palette, and inspect rendered contrast across themes.
