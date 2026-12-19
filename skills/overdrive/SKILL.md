---
name: overdrive
description: Build ambitious, high-craft visual effects such as spring physics, scroll-driven motion, interactive canvas, or shaders on hero or flagship screens.
---

# Overdrive

Push visual and interactive craft on hero sections, landing pages, interactive demos, or flagship surfaces where standout presentation is the point. Do not apply to routine settings forms or dense CRUD tables.

## Workflow

1. **Scope to one focal element**: Pick one interaction worth investing in (spring-driven gesture physics, scroll-linked choreography, interactive WebGL/Canvas background, fluid shared-element transition, or tactile 3D/lighting detail).
2. **Keep frame rate locked**: Target steady 60fps. Drive updates via `requestAnimationFrame`, GPU-composited transforms, CSS scroll-driven animations, or lightweight canvas/shader code. Clean up all listeners, timers, and WebGL contexts on unmount.
3. **Build clean fallbacks**:
   - Honor `prefers-reduced-motion` with a polished static or minimal-fade alternative.
   - Degrade gracefully on low-power devices, small mobile viewports, or browsers without WebGL/scroll-timeline support.
4. **Protect usability**: Keep text crisp and readable over any visual effect, keep primary buttons immediately clickable, and keep initial bundle impact reasonable (lazy-load heavy visual libraries).

Verify live frame smoothness, mobile fallback, reduced-motion fallback, and unmount cleanup.
