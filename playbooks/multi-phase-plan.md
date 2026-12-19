# Multi-phase plan

**Goal**: Write an auditable, PR-by-PR execution checklist before implementing multi-phase or stacked work. The plan file is the deliverable; do not implement until the user approves.

1. **Skip for tiny changes**: If the work is 1 or 2 files with an obvious path, say so and skip writing a formal plan.
2. **Settle empirical questions first**: Run quick throwaway checks (`prototype.md`) to resolve technical unknowns before writing the plan. Ask the user only about product or preference calls no test can settle.
3. **Write the plan file**: Include:
   - What changes overall and why.
   - Ordered PR IDs and a dependency graph showing which PRs branch from `main` in parallel, which depend on earlier PRs, and which files each touches.
   - One section per PR with checkboxes for: prerequisites, files touched, the single focused change, observable result, and verification checks.
4. **Define real verification per PR**: Unit tests alone are not enough. Specify concrete live verification steps (real user flow or CLI command with pass criteria) and any performance check (metric, probe, baseline, failure threshold). Mark PRs that alter user-facing behavior as requiring human review before merge.
5. **Stop and hand back the plan**: Wait for explicit user approval before starting implementation.

**Reply with**: Plan file path, PR order and dependencies, review-gated PRs, and any open questions.
