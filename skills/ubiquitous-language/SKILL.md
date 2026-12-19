---
name: ubiquitous-language
description: Extract, standardize, and maintain a repo GLOSSARY.md so code, docs, UI copy, and agents use one canonical name per domain concept.
---

# Ubiquitous language

Keep one shared domain vocabulary across the entire repo so humans and agents stop calling the same concept three different names (`workspace`, `project`, `org`, `tenant`).

## Workflow

1. **Audit current terms**: Scan domain models, database schemas, API routes, UI labels, docs, and recent PRs for core business nouns and verbs.
2. **Spot collisions and synonyms**:
   - **Synonyms**: Multiple words used for the same concept (pick one canonical term and mark the rest deprecated).
   - **Overloaded words**: One word meaning different things in different modules (split into distinct, specific names).
   - **Vague names**: Generic labels (`Item`, `Data`, `Manager`, `Info`, `Handler`) hiding real domain concepts.
3. **Resolve ambiguities with the user**: Propose canonical names for any genuine conflict and confirm before renaming code.
4. **Write or update `GLOSSARY.md`**: Keep entries short and concrete:
   - **Term**: Exact spelling and casing.
   - **Definition**: One plain sentence stating what it is and what it owns.
   - **Not to be confused with**: Adjacent terms people mix up.
   - **Do not use**: Deprecated synonyms to avoid in new code, copy, and docs.
5. **Link it where agents look**: Reference `GLOSSARY.md` from `AGENTS.md` / `CLAUDE.md` / `GEMINI.md` if present, and rename drifted identifiers only when explicitly requested.
