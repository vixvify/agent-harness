---
name: fix-bug
description: "Restore expected application behavior when it is broken. Own the production fix and its regression test together, including requests to fix a bug and add tests."
---

# Fix Bug

Reduce the report to the entry point, starting state, input, expected result and observed result. Check the relevant version and working directory. Preserve the failing example with synthetic data when possible. For an intermittent failure, record which ordering or persisted state the evidence supports.

Trace the first divergence. Compare one working case with the failing case at parsing, lookup, state change and presentation, as applicable. A UI showing an empty list can indicate either an empty query result or a client adapter dropping valid records. Inspect both sides before changing a default.

Fix the owner of the incorrect decision. Keep error reporting and compatibility with already stored values intact. Where feasible, show the same focused test failing on the original behavior and passing after the repair. Use an isolated fixture or baseline to avoid disturbing local edits.

Rerun the reported path and the closest passing neighbor. In the handoff, identify the confirmed cause, the change and its regression evidence. If reproduction depends on an unavailable environment, distinguish the source-supported repair from the observation still needed.
