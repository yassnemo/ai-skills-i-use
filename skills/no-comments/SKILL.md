---
name: no-comments
description: Audit and strip unnecessary comments from a diff before review, fix workarounds revealed by comments, and encode real constraints in types, tests, or lints.
---

# No comments

Audit comments in the target files or current branch diff (default: diff against `main` including uncommitted changes) before review.

## Rules for every comment

1. **Delete narrating comments**: Remove comments that restate what code does, summarize control flow, or echo function/variable names.
2. **Delete stale or hedged comments**: Remove outdated notes, TODOs without an owner/ticket, and apologetic explanations.
3. **Treat workaround comments as bugs**: If a comment explains a hack, weird ordering, or surprising behavior in *our* code, do not just delete the comment and move on. Fix the root cause or reshape the code so the surprise disappears, then remove the comment.
4. **Keep only external/unchangeable constraints**: A comment survives only with proof it documents something outside our control (an upstream library bug with version/issue link, a hardware/OS quirk, a legal/license header, or a required public API doc).
5. **Audit lint/type suppressions**: Flag every `@ts-ignore`, `@ts-expect-error`, `eslint-disable`, `noqa`, or `#[allow(...)]` in scope. Remove any suppression hiding a real correctness or safety issue by fixing the underlying code.
6. **Encode constraint comments**: For comments like `do not remove`, `must stay in sync with X`, or `do not change wording`, propose the cheapest enforcement (type, test, runtime assertion, or lint rule). If approved, encode it and delete the comment.

## Output

Report: comments deleted, comments kept (with justification), root-cause fixes made, suppressions audited, and constraint encodings proposed or applied.
