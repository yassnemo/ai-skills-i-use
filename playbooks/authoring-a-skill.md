# Authoring a skill

**Goal**: Write or edit a concise, high-signal `SKILL.md` with zero filler.

1. **Check whether a skill is the right tool**: If the rule can be enforced by a type, lint, test, or script instead of prose, encode it in code first (`no-prose`, `correct`).
2. **Keep frontmatter clean**: Include `name` (lowercase kebab-case matching the folder name) and a sharp `description` stating what the skill does and when to trigger it.
3. **Cut ruthlessly**: Keep only instructions that change what an agent actually does. State the action directly and skip long justifications unless the rule would be misread without one. Reference companion skills by name instead of copy-pasting their rules.
4. **Unslop and validate**:
   - Run `unslop` and `technical-writing` over every line.
   - Verify all referenced files, commands, and cross-skill names exist.
   - Test structural skills on a real sample task before shipping.
5. **Ship cleanly**: Update `skills/README.md` (and `README.md` if needed), then run `opening-a-pr.md`.

**Reply with**: Summary of the skill, key rules kept or cut, and validation checks run.
