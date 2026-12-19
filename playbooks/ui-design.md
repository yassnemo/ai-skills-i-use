# UI design

**Goal**: Ship a clean, usable, accessible interface through a clear sequence instead of guessing at CSS until it looks okay.

1. **Setup (once per project)**: Read `PRODUCT.md` and `DESIGN.md`. If missing, run `design-init` to capture audience and brand guardrails, `design-document` to map existing tokens, or `extract` to pull repeated styles into shared primitives.
2. **Plan and build**: Run `shape` to lock user flow, hierarchy, and every state (default, empty, loading, error, overflow) before writing markup. Then run `craft` to build it against existing tokens and semantic HTML.
3. **Diagnose**: Run `critique` (score out of 40 + AI-slop check) and `audit` (accessibility, responsiveness, theming, performance P0 to P3) on the live rendered UI.
4. **Fix what broke**: Apply only the targeted fixes `critique` and `audit` surfaced: `harden`, `clarify`, `adapt`, `optimize`, or `onboard`.
5. **Tune style**: Apply only what the screen needs: `distill` (remove clutter first), `layout`, `typeset`, `colorize`, and either `bolder` or `quieter`.
6. **Add motion (when earned)**: Run `animate` for clear state transitions, `delight` for 1 or 2 subtle craft touches, or `overdrive` on hero/flagship surfaces only.
7. **Polish last**: Run `polish` right before shipping for optical alignment, hover/focus states, theme parity, and final live walkthrough, then open the PR via `opening-a-pr.md`.

**Reply with**: `critique` score and key fixes applied, responsive and accessibility checks verified, and any open UX calls.
