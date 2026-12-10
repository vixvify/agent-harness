---
name: performance-review
description: "Diagnose a measurable performance concern and recommend changes with evidence."
---

# Performance Review

1. Define the affected workload and metric. Capture a baseline using permitted local or disposable data; label estimates and environmental differences.
2. Trace the dominant cost before proposing tuning. Check I/O, allocations, query plans, concurrency, latency tails, or throughput as the case warrants. Avoid load against shared services.
3. Compare the same workload and settings before and after when implementation is separately authorized. Report measurement limits and tradeoffs.
