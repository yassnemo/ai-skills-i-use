# Prototype

**Goal**: Settle a design or empirical question cheaply with a throwaway build before writing production code.

Speed beats polish here. Skip production abstractions and unit tests; the rigor is in comparing real options quickly so the production build starts from evidence.

1. **Name the decision**: State the exact question the prototype settles (layout, interaction flow, timing, library behavior, or data model). If there is no real fork, skip prototyping and run `feature.md`.
2. **Build in a scratch directory**: Keep prototype code completely outside production source (for example `/tmp/proto-<slug>/`). Use the lightest setup that runs the idea (plain HTML/CSS/JS or a tiny standalone script).
3. **Compare variants side by side**: When weighing 2 or 3 options, put them behind a simple switcher or run script so every variant is directly comparable.
4. **Observe the real thing**: Run each variant and inspect actual screenshots, timings, or output. Observation is the test.
5. **Recommend and hand off**: State the tradeoffs and your pick. Hand the chosen direction to `feature.md` (and `architect`) for the real implementation.

**Reply with**: Variants tested, observed output or screenshots, tradeoffs, recommendation, scratch path, and an explicit note that the prototype is throwaway.
