---
name: figure-it-out
description: Design an auditable workflow when no standard playbook fits, such as a large migration, a multi-part change, or work reviewed after the user steps away.
---

# Figure it out

When a task fits no standard playbook, design one before writing code. The first deliverable is the workflow itself: phases sized to the risk, a verify-as-you-go loop, and a decision log a reviewer can audit later.

## 1. Frame the job

Ground in the codebase first, then lock in three things before starting:

- **Done predicate**: A falsifiable check that proves the task is complete on the real artifact.
- **Scope**: Rough units of work, files or systems affected, and blockers surfaced during exploration.
- **Rigor level**: Scale checks to risk. One-way doors and high blast radius get tighter gates; reversible low-stakes edits get lighter ones. Rigor means real checks and proof artifacts, not "try harder".

Share the framing and tradeoffs once before starting a long run. Proceed on reversible work, but pause for a single checkpoint before committing to a multi-hour job.

## 2. Design the phases

Split the work into small, independently landable units. Order the riskiest unknown first, and build verification before features:

- Build the verification check before changing behavior, capturing a pre-change baseline so every step reads as before vs. after.
- For one-way-door design choices, run `architect` (or `arena` when multiple shapes compete). Skip it for mechanical work with a settled shape.
- Fan out parallel workers (`swarm`) only across clean seams, each in its own branch or worktree.
- Write the phase list down so the user can review the plan.

## 3. Run the loop

Treat each unit as an experiment: state the hypothesis, make the smallest change, verify against the real artifact, keep it if it advances the predicate, revert it if it does not. Verify each unit before starting the next instead of batching checks at the end.

- Inspect the actual output or diff, never a self-report. When a check passes too easily, question the check before trusting the code.
- If a check itself is wrong, fix the check in its own commit instead of routing around it.
- Record each verdict honestly as `VERIFIED`, `NOT VERIFIED`, or `INCONCLUSIVE`. Never treat inconclusive as a pass.

## 4. Log decisions as you go

Use `show-me-your-work` to append one row per phase, fork, or revert to `decisions.tsv`. For large or unattended jobs, commit the log or link it in the PR so a reviewer can trace what happened without reading every transcript.

## 5. Final check and handoff

Verify the full result against the Step 1 done predicate on the real app, not just unit tests. If you hit a recurring mistake during the run, encode the guardrail in a type, lint, test, or script (`correct`) instead of leaving a note.

Report: the workflow designed, rigor level and why, decision log path, what passed the done predicate, and anything still open.
