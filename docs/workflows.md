# Workflow chains

How the skills and playbooks chain together in common day-to-day situations.

## 1. Idea to shipped feature (spec-driven)

Goal: Turn a fuzzy idea into verified, shipped code without drifting or overbuilding.

1. `grill-me` walks every decision branch one question at a time until nothing is ambiguous.
2. `to-spec` turns the settled decisions into a crisp spec with acceptance criteria and non-goals.
3. `to-tickets` slices the spec into small vertical tickets (skip for single-PR changes).
4. `architect` settles data types and module boundaries before writing logic.
5. `implement-spec` builds slice by slice using `tdd`, checking every acceptance criterion on the real app.
6. `deslop`, `no-comments`, and `deep-code-review` clean up the diff and check both spec compliance and code structure (`interrogate` if risky).
7. `technical-writing` and `unslop` produce a tight PR description via [`playbooks/opening-a-pr.md`](../playbooks/opening-a-pr.md).

## 2. Fixing a bug

Goal: Fix the real cause, not a band-aid, and prove it is gone.

1. `rigor-mode` picks [`playbooks/bug-fix.md`](../playbooks/bug-fix.md).
2. Reproduce the bug live before touching code.
3. `how` and `why` explain how the code works and why it was written that way.
4. `tdd` adds a small failing regression test first when a cheap local test path exists.
5. Apply the minimal root-cause fix.
6. Rerun the exact reproduction and check `blast-radius` if the area is sensitive.
7. Run `deslop`, `no-comments`, and open the PR with what broke, why, and the proof.

## 3. Reading unfamiliar code (read-only)

Goal: Build a clear mental model without editing files.

- Coming back after a few days: `recall`
- How it works right now: `how`
- Why it was built this way: `why`
- Plain explanation with step-by-step diagrams: `teach`
- Jargon-heavy answer translated to plain speech: `bro`

## 4. Matching design weight to risk

| Situation | Use |
|---|---|
| Finished diff you want stress-tested | `interrogate` |
| Change crosses function or module boundaries | `architect` |
| High-stakes design where one try could pick the wrong shape | `arena` |
| Same check across many files or packages | `swarm` |
| Open question an experiment can settle | [`playbooks/prototype.md`](../playbooks/prototype.md) |
| Large or unusual job with no standard playbook | `figure-it-out` |

## 5. Refactoring safely

Goal: Improve structure without changing observable behavior.

1. `how` maps what the code currently does.
2. Pin current behavior with tests or an equivalence script before moving code.
3. `architect` settles the new shape if boundaries move.
4. Subtract dead code first, migrate all callers, and delete legacy paths in the same wave.
5. Run [`playbooks/refactoring.md`](../playbooks/refactoring.md) checks to prove zero behavior regressions.

## 6. Checking a performance claim

Goal: Confirm a speedup or latency number is real.

1. `benchmark-checklist` vets the harness, build flags, error counts, and workload before changing code.
2. Profile to name the actual limiter.
3. Apply one focused change following [`playbooks/perf-issue.md`](../playbooks/perf-issue.md) (or [`playbooks/hillclimb.md`](../playbooks/hillclimb.md) for a multi-step loop).
4. Run at least 5 alternating before/after trials and report median, range, and limiter.

## 7. Getting a PR merged

Goal: Turn a finished branch into a clean merge.

1. [`playbooks/opening-a-pr.md`](../playbooks/opening-a-pr.md) cleans commits and writes a briefing body (or `make-pr-easy-to-review` for an existing PR).
2. `babysit` coordinates `fix-merge-conflicts`, `get-pr-comments`, and `fix-ci`, stopping at merge-ready.
3. [`playbooks/shipping.md`](../playbooks/shipping.md) handles independent verification and bottom-up merging for PR stacks.

## 8. Running long or unattended work

Goal: Step away and still verify every choice when you return.

1. `figure-it-out` (or [`playbooks/autonomous-run.md`](../playbooks/autonomous-run.md)) locks in a checkable exit condition.
2. `show-me-your-work` logs every fork, step, revert, and proof to an append-only `decisions.tsv`.
3. When you return, run `ketchup` for a plain catch-up and list of decisions waiting on you.

## 9. Building or refining a UI screen

Goal: Ship a sharp, usable interface without generic AI template patterns.

1. `design-mode` picks [`playbooks/ui-design.md`](../playbooks/ui-design.md).
2. First time in a repo: `design-init` writes `PRODUCT.md` and `design-document` writes `DESIGN.md` (use `extract` later when styles repeat).
3. `shape` settles user flow, hierarchy, and all states before coding; `craft` builds the screen.
4. `critique` scores UX out of 40 and flags AI UI slop; `audit` checks accessibility, responsiveness, theming, and speed.
5. Apply only what failed: `harden`, `clarify`, `adapt`, `optimize`, or `onboard`.
6. Tune visuals as needed: `distill` first, then `layout`, `typeset`, `colorize`, and `bolder` or `quieter`.
7. Add motion only where earned (`animate`, `delight`, or `overdrive` for hero pages).
8. Finish with `polish` right before shipping.

## 10. Tightening the system over time

Goal: Stop repeating yourself across sessions.

- Useful lessons from a session: `reflect` proposes targeted edits to existing skills.
- Mistakes agents keep repeating: `correct` blocks them with architecture, types, lints, or tests.
- Your own daily router mode: `automate-me` drafts `<your-name>-mode` from how you actually work.
- Bloated agent markdown files: `no-prose` replaces enforceable rules with code checks and cuts dead text.
