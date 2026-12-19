---
name: optimize
description: Fix frontend performance defects including layout shifts, slow renders, heavy bundles, oversized assets, and janky animations.
---

# Optimize

Measure and fix real frontend rendering and loading bottlenecks. Pair with `benchmark-checklist` before claiming numbers.

## Workflow

1. **Measure first**: Check load time, Largest Contentful Paint (LCP), Cumulative Layout Shift (CLS), interaction latency, bundle size, and React/framework re-render hotspots. Do not optimize blind.
2. **Fix high-impact issues in order**:
   - **Layout shifts**: Reserve explicit `width`/`height` or `aspect-ratio` on images, media, and async slots; avoid injecting banners above rendered content.
   - **Assets and fonts**: Compress and size images properly, lazy-load below-the-fold media, preload critical LCP assets, and prevent font-swap layout jumps.
   - **Render work**: Remove unnecessary re-renders on keystrokes/scrolls, virtualize long lists (hundreds of rows), and defer non-critical scripts or heavy modals with code splitting.
   - **Animation cost**: Animate GPU-composited properties (`transform`, `opacity`) instead of layout-triggering properties (`width`, `height`, `top`, `left`).
3. **Re-measure**: Verify the before and after metrics on the same workload and confirm zero visual or functional regressions.

Report the baseline metric, bottleneck found, change made, and post-change measurement.
