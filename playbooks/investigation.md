# Investigation

**Goal**: Produce a cited explanation or recommendation without editing code.

1. Trace the relevant code using `how`. For historical or rationale questions, also run `why`.
2. Structure the answer around overview, key concepts, runtime flow, where things live, and gotchas. For decisions between alternatives, include a concrete tradeoffs table and a clear recommendation.
3. Run `unslop` on the reply before sending.

Do not open a PR or run `architect` unless the investigation hands off into a code change. If it does, finish the answer first and then switch to `bug-fix.md` or `feature.md`.

**Reply with**: Cited explanation (`file:line` and commits), explicit unknowns, and your honest judgment if the premise is flawed.
