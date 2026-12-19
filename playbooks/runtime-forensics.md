# Runtime forensics

**Goal**: Diagnose a live symptom (memory leak, CPU spin, UI glitch) by instrumenting the running process. Deliverable is a cited diagnosis, not a fix.

1. **Capture live signal**: Collect a real artifact from the running process (CPU profile for high CPU, heap snapshot for a leak, browser or runtime trace for a UI glitch). Do not theorize from source alone.
2. **Reduce to the smoking gun**: Identify the hot path, retainer chain to a GC root, or loop firing without input. Delegate parsing of large dumps to a subagent so raw logs stay out of the main thread.
3. **Prove the mechanism**: Confirm the hypothesis on the running process with minimal temporary instrumentation or a live probe before claiming the cause.
4. **Map to source**: Pinpoint the exact file, symbol, and line that allocates, blocks, or schedules the work.

Hand off to `bug-fix.md` or `perf-issue.md` once the cause is confirmed.

**Reply with**: Signal captured, reduced finding, proof of mechanism, source location (`file:line`), and artifact paths.
