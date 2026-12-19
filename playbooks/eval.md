# Eval

**Goal**: Measure whether a skill or prompt change actually improves agent output using a blinded comparison. Skip full evals for obvious typo or mechanical fixes.

## Blinding rules

- Never include `eval`, `test`, `judge`, `experiment`, `rubric`, `score`, `compare`, `benchmark`, `candidate`, or `arena` in paths, branch names, or prompts shown to candidates.
- Write candidate prompts like real user requests describing the goal, never the meta-experiment.
- Never ask candidates to report which skills or rules they used. Grade the actual code or artifact, not self-reports.
- Never tell a candidate that other candidates exist.
- Show outputs to the judge by anonymous labels only (never model or variant names). For pairwise judging, run both A/B and B/A orders (treat flips as ties) and check for verbosity bias.

## Steps

1. **Pick representative tasks**: Choose 1 to 3 real tasks where the change should make a concrete difference, with objective checks (tests, lints, build) plus a 3 to 5 item rubric.
2. **Pre-register the bar**: Decide up front what improvement justifies keeping the change (for example: beats baseline on rubric median with zero test regressions).
3. **Run isolated replicates**: Run baseline and candidate variants in clean isolated worktrees (at least 3 runs per variant for noisy tasks).
4. **Grade blinded**: Run automated checks first, then have an independent judge score anonymized diffs against the rubric.
5. **Decide**: Keep the change only if it clears the pre-registered bar. Otherwise drop it or convert the lesson into a deterministic check instead of more prose.

**Reply with**: Tasks run, automated check pass rates, blinded judge scores, verbosity/flip notes, and keep-or-drop verdict.
