---
name: animate
description: Add purposeful, fast state transitions and UI feedback animations using GPU-composited properties while respecting prefers-reduced-motion.
---

# Animate

Add motion that explains spatial relationships and state changes rather than decorating static screens.

## Rules

1. **Every animation needs a job**: Use motion to show where an element came from, confirm an action registered, or smooth a state change (expanding drawers, modal entry/exit, tab indicator shifts, list reorder, loading feedback). Skip decorative entrances that block the user from interacting.
2. **Keep it fast and crisp**:
   - Micro-feedback (hover, press, toggle): `100ms` to `150ms`.
   - Standard UI transitions (menus, panels, dialogs): `150ms` to `250ms` with ease-out entering and ease-in exiting.
   - Never make frequent actions wait on slow animations.
3. **Animate cheap properties only**: Stick to `transform` and `opacity` (or CSS Grid/height transitions only where smooth and non-janky). Avoid animating `top`, `left`, `margin`, or `width` on busy layouts.
4. **Always respect `prefers-reduced-motion`**: Wrap non-essential movement in `@media (prefers-reduced-motion: reduce)` and fall back to instant state swaps or brief opacity fades.

Test transitions live (including rapid repeated clicks and reduced-motion mode) to confirm zero flicker or stuck states.
