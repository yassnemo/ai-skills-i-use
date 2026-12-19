---
name: benchmark-checklist
description: Vet any measured performance number (speedup, latency, throughput, regression, or eval) before trusting, reporting, or acting on it.
---

# Benchmark checklist

Use this whenever you produce or evaluate a performance number. Answer every question with evidence from an actual run, never guesses from reading code.

For a quick ballpark the user explicitly asked for, one run is acceptable if you still verify questions 4 and 7 and label it as a single run. A decision between options is never a ballpark.

## Before measuring

- Write down the exact claim you plan to make (e.g., "export is 30% faster at p50 on 60k rows").
- Inspect the benchmark script to know what it times, counts, and ignores.
- Check host load and CPU count. If the machine is busy and you cannot quiet it, interleave A/B runs so both see the same noise, and note it.

## The 7 questions

1. **Why not double? (Name the limiter.)** Profile in a separate unmeasured run (CPU profiler, `py-spy`, `node --cpu-prof`, `perf`, I/O wait, syscall counts) and map the hotspot to source. Check whether the load generator saturated first.
2. **Was it tuned?** Run every side in production configuration (release builds, production flags, batching/transactions, connection pools, realistic cache warmth, matching versions/data). If one side is bottlenecked by an untuned default, tune it and re-measure before picking a winner.
3. **Did it break physical or Amdahl limits?** Check the math: bytes/sec vs disk/network bandwidth, ops/sec vs cores, and speedup vs the changed component's share of total runtime. Removing a 10% component can yield at most ~11% total speedup; anything higher measured a cache, no-op, or bug.
4. **Did it error?** Count failures and non-success responses and validate output correctness. Fast rejections and slow retries distort numbers.
5. **Does it reproduce?** Run each side at least 5 times, alternating (`A, B, A, B...`). Report median and range. If the gap is smaller than run-to-run variance, there is no measurable difference.
6. **Does it matter end to end?** Pair microbenchmarks with the user-facing end-to-end path at realistic data size and concurrency, reporting the micro piece's share of the whole.
7. **Did the work actually happen?** Confirm the work executed inside the timed window (requests reached the server, rows were written, promises awaited, generators iterated, results not dead-code eliminated by the JIT).

## Report

- Lead with the verdict: `faster`, `slower`, `no measurable difference`, or `inconclusive`.
- Include the metric with unit, run count, median and range, and named limiter.
- Mark the verdict `inconclusive` if you cannot name the limiter, a side ran untuned, or questions 4 and 7 were not checked.
