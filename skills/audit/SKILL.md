---
name: audit
description: Technical UI quality audit covering accessibility, responsive layout, theming, and frontend performance, ranked P0 to P3 with concrete fixes.
---

# Audit

Run a technical quality check across a screen, component, or app. Focus on objective defects verified in code and the live rendered browser. Report findings first; fix only if asked.

## What to check

1. **Accessibility**:
   - Color contrast (WCAG AA: 4.5:1 normal text, 3:1 large text and UI controls).
   - Keyboard navigation, visible focus rings, tab order, modal focus traps, and Escape behavior.
   - Semantic landmarks, heading hierarchy, form labels, `aria-*` validity, and `prefers-reduced-motion`.
2. **Responsive behavior**:
   - Check narrow mobile (360px), tablet (768px), and desktop (1280px+) for horizontal overflow, clipped text, overlapping elements, and touch targets smaller than 44x44px.
3. **Theming and tokens**:
   - Hardcoded colors breaking dark mode or high-contrast mode, inconsistent spacing/radii, and unreadable text on tinted backgrounds.
4. **Frontend performance**:
   - Unsized images or dynamic banners causing layout shift (CLS), unoptimized media, render-blocking scripts, unnecessary re-renders, and animating layout properties (`top`, `left`, `width`, `height`) instead of `transform` and `opacity`.

## Output

Group findings by severity (`P0` blocker, `P1` major, `P2` moderate, `P3` minor). For each finding include: exact element or `file:line`, what fails, how you observed it, and the concrete fix or follow-up skill (`harden`, `adapt`, `optimize`, `polish`).
