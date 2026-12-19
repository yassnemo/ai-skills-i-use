---
name: design-mode
description: Default UI and frontend design mode that routes interface work through setup, shaping, critique, fixes, styling, motion, and final polish without AI design slop.
---

# Design mode

Default entry point for frontend and UI work. Keeps interfaces intentional, usable, accessible, and free of generic AI template patterns.

## Non-negotiables

1. **Read context first**: Check for `PRODUCT.md` and `DESIGN.md` in the repo before designing. If missing on a real UI project, run `design-init` or `design-document` first.
2. **Reject AI UI slop**: Never default to purple-to-blue gradients, cards nested inside cards, gray text on colored fills, mandatory rounded-square icon tiles above every heading, status-chip soup, identical card grids for unrelated data, or blind font defaults (`Inter` everywhere or unprompted italic serif on beige).
3. **Name the user job before styling**: Know who uses the screen, their primary action, and the content hierarchy before picking colors or layout.
4. **Separate judgment from checks**: Verify contrast, overflow, keyboard focus, and responsive breakpoints in the real rendered app, not by guessing from CSS.
5. **Restraint beats decoration**: Every border, shadow, badge, and animation must earn its pixels.

## 7-stage routing

Pick the stage that matches the task instead of running everything blindly:

1. **Setup**: `design-init` (capture users, brand, and rules in `PRODUCT.md`), `design-document` (extract current tokens into `DESIGN.md`), `extract` (turn repeated patterns into shared components and tokens).
2. **Plan and build**: `shape` (settle user flow, hierarchy, and visual direction before coding), `craft` (build the screen or component end to end).
3. **Diagnose**: `critique` (heuristic UX review scored out of 40 + AI-slop check), `audit` (technical P0 to P3 report on accessibility, responsiveness, theming, and performance).
4. **Fix**: `harden` (edge cases, error/loading states, long text, i18n), `clarify` (UI copy and microcopy), `adapt` (responsive and touch/pointer layout), `optimize` (CLS, render speed, assets), `onboard` (first-run and empty states).
5. **Style**: `layout` (spacing rhythm and grid), `typeset` (type scale and readability), `colorize` (cohesive color roles), `bolder` (sharper point of view), `quieter` (calm restraint), `distill` (strip clutter and extra chrome).
6. **Motion**: `animate` (purposeful state transitions), `delight` (subtle earned micro-interactions), `overdrive` (ambitious hero effects like spring physics or scroll-driven motion).
7. **Polish (last)**: `polish` (final visual and interaction pass right before shipping).

See `playbooks/ui-design.md` for the full screen-to-ship checklist.
