---
name: no-prose
description: Audit agent-facing markdown (AGENTS.md, CLAUDE.md, GEMINI.md, rules, skills), replace enforceable rules with code/types/lints/tests, and prune dead prose.
---

# No prose

Audit agent-facing prose in scope (default: repository root), replace enforceable rules with executable checks, and prune everything that does not earn its tokens.

## 1. Inventory and classify

List every agent-facing doc in scope (`AGENTS.md`, `CLAUDE.md`, `GEMINI.md`, `.claude/`, `.codex/`, `.gemini/`, `.agents/`, and architecture/spec docs). Record byte sizes before and after for multi-file audits.

Classify every individual claim into:
- **Redundant**: Restates code, types, scripts, or existing lints.
- **Enforceable**: Can become a type, typed API, lint rule, or test.
- **Irreducible judgment**: Genuine operational, security, or taste guardrail that cannot be mechanically checked.

## 2. Enforce first, delete dead prose

1. Delete every redundant claim immediately.
2. Convert enforceable claims into types, lints (whose error message names the fix), or tests. Verify each new check fails on a real violation, then delete the prose completely. Never keep duplicate prose beside an enforcing check.
3. Never delete operational, runtime, or security guardrails based on speculation; keep them until real enforcing code exists and passes verification.
4. Shrink always-on root files (`AGENTS.md`, `CLAUDE.md`, `GEMINI.md`) to concise unencodable survivors. Move task-specific judgment calls into on-demand skills.

Stop here if zero non-guardrail prose remains.

## 3. Blinded ablation (for large surviving prose sets)

If substantial prose remains and must justify its cost:
1. Pick 1 to 2 representative real repo tasks with objective rubrics and automated tests.
2. Pre-register a prune threshold (e.g., drop the larger doc set unless its median beats the smaller set by at least 2 points with zero test regressions).
3. Run 3 isolated replicates per condition on clean commits differing only in the prose under test (full docs vs. domain-only vs. minimal root).
4. Grade blinded diffs with automated checks plus an independent judge.
5. Delete any doc or skill that fails the pre-registered threshold. Convert recurring failures into tests, types, or lints instead of adding prose.
