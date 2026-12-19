---
name: blast-radius
description: Find what a small-looking change could break elsewhere beyond the diff, and prove the key safety assumption by running real code instead of writing an unverified essay.
---

# Blast radius

Find what a change could break somewhere else before it ships. Listing direct callers via grep is not the job; the job is the breakage grep will not show you.

## Do not trust your own writeup

A blast-radius writeup sounds convincing even when it is wrong. Find the one or two facts the change's safety depends on and push each as far down this evidence ladder as is cheap, stating where you stopped:

1. **Asserted**: You said so. Worthless on its own.
2. **Cited**: You pointed at a real `file:line` or library source.
3. **Traced**: You walked the failure path step by step and showed it cannot reach.
4. **Executed**: A script or test calls the real code/library and fails loudly if you are wrong.
5. **Reproduced**: Verified in the running application.

Aim for step 4 at minimum: a small script that imports the real module/library and exercises the exact edge case you are worried about.

## Steps

1. **Read the change**: Inspect the full diff, commits, and symbols added, changed, or deleted, including implicit behavior changes.
2. **Find the load-bearing safety fact**: Most risky-looking changes are safe because of one core fact (e.g., "this call only evicts dead entries"). Identify it and test it first.
3. **Look where grep stops**: Read pinned dependency source and local patches. Check timing/lifecycle (microtasks, teardown, retries, concurrency), wire formats, JSON schemas, DB columns, cross-language consumers, feature flags, and code several hops downstream.
4. **Separate confirmed risks from cleared items**: For every risk, give realistic likelihood, real impact, and a real `file:line`. Never invent callers or APIs.
5. **Prove the safety fact**: Write and run a script or test against the real code and include its actual output.

## Output

- **What it does**: Concrete summary including non-obvious behavior changes.
- **Load-bearing safety fact**: State it, name the evidence level (1 to 5), and paste the proof (or mark it `UNPROVEN`).
- **Risks**: Each with how it breaks, `file:line`, likelihood/impact, and proof or check.
- **Cleared**: What you checked and why it is safe.
- **Before merge**: The cheapest test or script that catches the real bug.
