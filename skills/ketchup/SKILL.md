---
name: ketchup
description: Catch the user up on what changed since their last message in plain words, listing every decision waiting on them so they can decide from the reply alone.
---

# Ketchup

Catch the user up on what changed since the last message they wrote, and lay out every decision waiting on them so they can act from your reply alone. Assume the user remembers their last message and nothing after it.

Use plain words, short sentences, and no jargon. Say what changed for the user, not how you did it ("the tests pass", not "CI is green"). Omit hashes, file paths, commands, build numbers, and test counts unless needed to act.

## 1. Gather what changed (read-only)

Do not edit code, start jobs, or post anything. Collect your work, subagent reports, and current states of PRs, branches, or tasks touched since the user's last message. Verify every number against its source.

An **action item** is a call only the user can make: a product choice, approval, irreversible action, or missing access. Include older unresolved items still waiting on the user. Work you can do yourself is not an action item. Never invent a call to fill space.

## 2. Write the reply

Spend words on the decisions, not the backstory. Keep "what happened" under 100 words (shorter if little happened). Give each action item roughly 30 words. Never drop items to save space; the reply alone must be enough to decide.

1. **Opening line**: One short sentence naming what waits on the user, or saying nothing does. If nothing happened and nothing waits, say so and stop.
2. **What happened**: One short bullet per thing the user asked for: what came of it, and whether it is done, still running, failed, or not checked. Write how you would speak ("Search was slow from a missing index", not "Search review: done"). Never mark something done if it still waits on the user. Add at most 3 short lines underneath for anything else that changes what the user must know or do, plus 1 line naming remaining work you can finish yourself.
3. **Action items**: State the call the user owns (merge, approve, pick) and your recommendation.
   - Single item: one bullet with the call, your pick, what changes for users, the evidence, and the risk (even if low).
   - Multiple items sharing a call: state the call and default pick once, then one bullet per item, riskiest first (link/name, user impact, evidence, risk, and item-specific pick only if it differs).
   - Choice between options: list every option weighed with its gain and cost.
4. **Visuals (when helpful)**: Embed existing screenshots or draw a small Mermaid diagram (max 6 boxes, max 8 words per box) only when a picture communicates faster than text. Never invent numbers or duplicate facts across text and diagrams.
