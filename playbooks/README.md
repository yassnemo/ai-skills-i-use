# Playbooks

Step-by-step checklists for common engineering jobs. You do not need to memorize them: start in `rigor-mode`, describe the job, and let it pick the right playbook.

| Playbook | When to use it |
|---|---|
| [`investigation.md`](./investigation.md) | Read-only question: how something works, why it exists, or whether an assumption holds. |
| [`bug-fix.md`](./bug-fix.md) | Reproduce a bug live, isolate the root cause, fix it minimally, and prove it is gone. |
| [`feature.md`](./feature.md) | Build new or changed behavior starting from a named data shape. |
| [`refactoring.md`](./refactoring.md) | Improve code structure while keeping observable behavior identical. |
| [`prototype.md`](./prototype.md) | Throwaway scratch build to settle a design or empirical fork cheaply. |
| [`perf-issue.md`](./perf-issue.md) | Trace a measured slowdown and improve it against a vetted baseline. |
| [`hillclimb.md`](./hillclimb.md) | Sustained iterative optimization of one metric against a target. |
| [`runtime-forensics.md`](./runtime-forensics.md) | Diagnose a live symptom (leak, CPU spin, UI glitch) by instrumenting the running process. |
| [`trace-forensics.md`](./trace-forensics.md) | Diagnose an already-captured profile, trace, spindump, or heap snapshot. |
| [`visual-parity.md`](./visual-parity.md) | Migrate UI components with pixel-exact equivalence checked by image diff. |
| [`ui-design.md`](./ui-design.md) | Plan, build, critique, harden, style, and polish a UI screen end to end. |
| [`multi-phase-plan.md`](./multi-phase-plan.md) | Produce an auditable PR-by-PR plan before implementing multi-phase work. |
| [`opening-a-pr.md`](./opening-a-pr.md) | Turn a finished branch into a clean, reviewable PR (runs at the end of code playbooks). |
| [`babysit.md`](./babysit.md) | Drive an open PR to merge-ready: conflicts, review threads, and CI. |
| [`shipping.md`](./shipping.md) | Independently verify a green PR stack and land it bottom-up via `gh`. |
| [`autonomous-run.md`](./autonomous-run.md) | Drive a long task to a checkable exit condition without stopping. |
| [`pause-safely.md`](./pause-safely.md) | Suspend in-flight work at a clean boundary with a cold-start resume note. |
| [`session-pickup.md`](./session-pickup.md) | Take over prior in-flight work from git state and logs without redoing finished steps. |
| [`authoring-a-skill.md`](./authoring-a-skill.md) | Write or update a `SKILL.md` file cleanly. |
| [`eval.md`](./eval.md) | Blinded evaluation of how a skill or prompt change affects agent output. |
