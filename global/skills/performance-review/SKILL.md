---
name: performance-review
description: "Investigate a measurable latency, throughput, memory or resource regression for a defined workload."
---

# Performance Review

Define the unit of work, dataset size, concurrency, runtime and user-facing metric. Capture the baseline and how it was collected. Separate cold startup from steady state if both affect the report. Compare like percentiles over comparable sample sizes.

Trace where the time or allocations accumulate. For a slow list endpoint, separate database round trips, rows materialized and response serialization. A query count growing with fixture size is evidence for a different change than a single slow query. Use existing local profiling and synthetic data.

Rank observed costs, propose the smallest change addressing the dominant one, and state its tradeoff, such as extra memory for lower latency. If implementation is requested, repeat the same measurements and report baseline, result, spread and functional checks. For review-only work, give the exact experiment that could confirm the estimate.

Record relevant hardware and data limitations. Keep load tests off shared services.
