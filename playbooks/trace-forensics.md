# Trace forensics

**Goal**: Diagnose an already-captured profiling artifact (`.cpuprofile`, `.heapsnapshot`, `.json.gz` trace, spindump) without re-running the workload.

1. **Identify the format**: Inspect the capture format and parse large artifacts in a subagent so raw frames stay out of the main thread.
2. **Make it queryable**: Load or convert large captures into a queryable form (for example SQLite tables for samples, frames, or retainer nodes, or a small parser script) before drawing conclusions.
3. **Narrow to the cause**: Query the top self/total time frames, walk the retainer chain from leaked objects to GC roots, or isolate threads stuck on CPU or blocked on locks.
4. **Resolve symbols to source**: Map hot frames to exact file, symbol, and line using the artifact's symbols or source maps. If symbols are missing, state that plainly rather than guessing.
5. **Confirm with paired captures (if available)**: Diff before and after captures to confirm. Without a paired capture, label the finding as the strongest hypothesis supported by the trace.

Hand off to `bug-fix.md` or `perf-issue.md` once the cause is clear.

**Reply with**: Artifact format and path, reduced finding, resolved source location, and whether a paired capture confirmed it.
