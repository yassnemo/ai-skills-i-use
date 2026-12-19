---
name: technical-writing
description: Clear, concrete technical writing standard for docs, READMEs, RFCs, PR descriptions, and commit messages.
---

# Technical writing

Write so a tired engineer understands on the first read.

## Core habits

- Cut every word that does no work.
- Use plain everyday words: "use", not "utilize"; "start", not "initialize" when plain English works.
- Name the real symbol, file, flag, or command instead of describing it vaguely.
- Be concrete: write "renaming the column breaks the migration", not "schema changes can cause issues".
- Apply `unslop` to everything you write so AI vocabulary, filler, and formatting tells never slip in.

## Pick one document mode

Keep one mode per document. Split and link instead of mixing them:

- **Tutorial**: Learning by doing. State what the reader will build; every step produces a visible result.
- **How-to**: Steps to reach a goal. Assume competence. Commands and decisions only.
- **Reference**: Dry lookup facts. Describe accurately and mirror the structure of the thing documented.
- **Explanation**: Context, tradeoffs, history, and why things are shaped this way. Opinion belongs here and nowhere else.

## Sentence and structure rules

- Address the reader as "you" in present tense.
- Use active voice. Name who does what.
- Write instructions as direct commands. Put the condition or warning before the action it guards.
- One thought per sentence. Split sentences the reader has to reread.
- Keep "only" and "not" next to the word they modify. Make every "it", "this", and "they" point to one unambiguous noun.
- Call each concept by one consistent name everywhere.
- Use sentence case for headings, one H1 per page, no skipped levels.
- Use numbered lists for ordered steps and bullets for unordered sets.
- Put code, paths, and flags in backticks. Use periods instead of em dashes or semicolons.
- Never write "simply", "just", "easily", or "obviously" in instructions.

## PR descriptions and commit messages

- Treat a PR body as a one-minute briefing: goal, what changed, tradeoffs, blast radius, and proof.
- Link long logs, SHA lists, or benchmark tables instead of pasting walls of text.
- Keep every file path, count, and directory tree accurate at the commit that lands it.
