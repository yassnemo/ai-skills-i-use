---
name: typescript-best-practices
description: TypeScript rules for strict domain modeling, boundary parsing, narrowing, and clean tests when reading or editing .ts or .tsx files.
---

# TypeScript best practices

Apply `engineering-principles` (boundary discipline and type system discipline) alongside these rules:

| Rule | Practice |
|---|---|
| Discriminated unions | Model states with a literal `kind` (or `type`) field so illegal combinations cannot exist. Avoid bags of optional fields. |
| Branded primitives | Brand IDs and domain strings with `& { readonly __brand: "Name" }` and construct them only through a validating boundary guard, never `as`. |
| Constructive types | Encode structural invariants in the type (`[T, ...T[]]` for non-empty, `start` + `duration` for ranges) when loose types would force `!` or runtime throws. |
| Keep types total | Leave plain `T[]` alone when every consumer handles empty arrays cleanly; tighten only where looseness causes casts or checks. |
| `unknown` at boundaries | Type all external input (HTTP, CLI, files, JSON) as `unknown`, validate once at the boundary, and trust domain types inside. |
| Schemas over manual guards | Use the repo's schema library (such as Zod or Valibot) and infer types from the schema instead of hand-writing property checks. |
| Avoid `as` casts | Treat every `as` cast as an unchecked assumption. Cast only after explicit runtime validation. |
| Narrowing order | Prefer discriminant `switch`, then `in`, then `typeof`/`instanceof`, then verified type guards, then `as` last. |
| Honest type guards | Name guards `isX` or `hasX` and verify every property they claim. A lying guard is worse than `as`. |
| Exhaustive switches | Put `const _exhaustive: never = value;` in default branches so adding a union variant fails at compile time. |
| `satisfies` over `as` | Use `satisfies` to validate an object literal against a type without losing literal inference. |
| Derive types | Use `Pick`, `Omit`, `Parameters`, `ReturnType`, `Awaited`, and `typeof` before declaring duplicate interfaces. |
| Named object arguments | Pass an options object when a function takes 3+ arguments or booleans (skip on hot inner loops). |
| Real tests | Prefer running real modules and framework test utilities over mocking internals. Mock only external boundaries you cannot run locally. |
| Structured logs | Use the project's structured logger with IDs and context. Leave zero `console.log` calls in shipped code. |
