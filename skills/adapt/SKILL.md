---
name: adapt
description: Make layouts work cleanly across mobile, tablet, desktop, and touch or pointer devices without horizontal overflow or cramped controls.
---

# Adapt

Fix responsive layout behavior so the interface feels native at every screen size instead of desktop shrunk into a phone.

## Workflow

1. **Test real breakpoints**: Inspect at `360px` (small mobile), `768px` (tablet), `1024px` (small laptop), and `1440px` (wide desktop). Eliminate accidental horizontal scrollbars.
2. **Reflow, do not just shrink**:
   - Stack multi-column sidebars, toolbars, and split panes into clear vertical or drawer flows on narrow screens.
   - Replace wide tables on mobile with clean stacked rows or intentional horizontal scroll containers with clear visual cues.
   - Cap line length and max-width on wide screens so content does not stretch edge to edge.
3. **Respect touch and pointer ergonomics**:
   - Keep interactive touch targets at least `44x44px` on touch screens.
   - Never hide essential actions behind hover-only states (`:hover` must have a visible or focus/tap equivalent).
   - Keep sticky headers, bottom bars, and modals safe around mobile viewport height (`dvh`) and soft keyboards.

Verify across breakpoints in the running app and list the layout issues resolved.
