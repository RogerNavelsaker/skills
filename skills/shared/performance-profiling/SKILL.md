---
name: performance-profiling
description: Measure runtime/memory, find hot paths, verify fixes against a baseline.
---

Never optimize without a measurement. A profile beats intuition; a benchmark beats a profile when comparing two implementations.

## Workflow

1. **Define the question** — latency P50/P95? throughput? RSS? cold-start? Pick one metric.
2. **Capture a baseline** — run the workload three times, record numbers, commit a benchmark script if none exists.
3. **Profile** — pick the cheapest tool that answers the question (table below).
4. **Form one hypothesis** — "function X is N% of CPU because of Y". Evidence first.
5. **Change one thing** — keep the diff isolated.
6. **Re-measure** — same workload, same machine, same N runs. Report delta with variance.
7. **Decide** — accept the change, revert it, or escalate to a deeper profile.

## Tool Table

| Concern | Tool |
|---------|------|
| CPU sampling (Linux, any lang) | `perf record -g <cmd>` + `perf report` |
| Flame graph | `cargo flamegraph` (Rust), `py-spy record -- <cmd>` (Python), `0x <cmd>` (Node) |
| Rust micro-bench | `cargo bench` (Criterion) |
| JS/TS micro-bench | `tinybench`, `mitata`, `node --prof` |
| Python micro-bench | `pytest-benchmark`, `timeit`, `pyperf` |
| Go bench | `go test -bench=. -benchmem` |
| Memory (heap) | `heaptrack <cmd>` (Linux), `pprof` (Go), `tracemalloc` (Python), `--inspect`/Chrome (Node) |
| Allocations (Rust) | `dhat`, `valgrind --tool=massif` |
| I/O / syscalls | `strace -c -e trace=openat,read,write <cmd>` |
| HTTP load | `wrk2 -t4 -c64 -R1000 -d30s <url>`, `oha`, `vegeta` |
| Database query | `EXPLAIN (ANALYZE, BUFFERS) ...` (Postgres), slow-query log |

## Baseline rules

- Run on a quiescent machine; close other CPU-heavy work.
- Pin frequency where possible (`sudo cpupower frequency-set -g performance`).
- Run ≥3 iterations; report median + min/max, not single number.
- Use the same workload size and seed for before/after.

## Anti-patterns

- "Optimizing" before measuring.
- Comparing different workloads or machines as before/after.
- Reporting a single run as a result.
- Optimizing code that runs once at startup.
- Trusting microbenchmarks for end-to-end latency.

## Report shape

```
Workload: <description>
Tool: <perf/flamegraph/etc>
Baseline: P50=Xms P95=Yms RSS=ZMB (n=N)
After:    P50=Xms P95=Yms RSS=ZMB (n=N) — delta -A% / +B%
Hot path: <fn> at <file:line> — <reason>
Change:   <one-line summary, link to diff>
```