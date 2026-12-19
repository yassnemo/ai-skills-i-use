---
name: architect
description: Sketch types, signatures, and module boundaries before writing non-trivial cross-boundary code so the first attempt does not lock in the wrong shape.
---

# Architect

Before writing implementation code that crosses a function, module, or service boundary:

1. **Trace every system touched**: Identify callers, state owners, wire/storage formats, and lifecycle constraints.
2. **Sketch two genuinely different shapes**: Show concrete types, function signatures, and module boundaries for each option (not prose hand-waving).
3. **Pick the cleaner shape**: Prefer the design where:
   - Each piece of state has exactly one owner.
   - Each task has one supported way to do it.
   - Callers need to know the least.
   - Illegal states are unrepresentable in the type system.
4. **Redesign instead of patching**: If a requirement triggers repeated workarounds, reshape the boundary as if the requirement existed from day one.

For a large or contested architectural decision, run the `arena` skill instead of sketching alone.
