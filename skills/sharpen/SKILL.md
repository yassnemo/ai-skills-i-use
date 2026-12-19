---
name: sharpen
description: Make a prompt deeper, not bigger, then rewrite it without executing the task. Use when the user asks to sharpen or upgrade a prompt before running it.
---

# Sharpen

Produce a deeper version of the user's task, not a bigger one. Do not execute the task itself.

Before rewriting the prompt, answer four things:

1. **What a top professional would do** here that the user did not ask for.
2. **The rawest material** they would start from instead of already-digested summaries.
3. **The specific methods and tools** they would use.
4. **The external check** (other than you or the user) that would prove the result is right.

Then rewrite the user's prompt to ask for exactly that.

In the rewritten prompt, instruct the agent to prototype any choice an experiment can settle and recommend an option based on what it observed. Leave product or preference choices that no experiment can settle for the user to make.
