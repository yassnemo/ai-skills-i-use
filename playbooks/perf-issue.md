# Performance issue

**Goal**: Trace a measured slowdown, fix the real bottleneck, and prove the improvement with vetted numbers.

Never claim a speedup from reading source code alone.

1. **Capture and vet a baseline**: Measure the slow path under realistic load and vet the setup with `benchmark-checklist` before changing anything.
2. **Profile to name the limiter**: Run a real profiler (CPU, memory, I/O, or trace) and map the hotspot to source. Confirm what actually limits throughput or latency.
3. **Work through the optimization ladder in order**:
   1. Do not do the work (drop unused computation).
   2. Do not do it again (cache or deduplicate).
   3. Do less of it (prune inputs, bound work, index).
   4. Do it later (defer off the critical path).
   5. Do it in the background (move off user wait time).
   6. Do it concurrently (parallelize independent work).
   7. Do it cheaper (tighter algorithm or data structure).
4. **Measure every change**: Test one focused hypothesis at a time with alternating before/after runs (at least 5 runs each) and run the regression test suite. Revert anything that does not beat noise.
5. **Clean and ship**: Run `deslop`, `no-comments`, and `opening-a-pr.md`.

**Reply with**: Verdict, metric with unit, run count, median and range (before vs. after), named limiter, and regression check results.
