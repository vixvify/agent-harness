---
name: implement-feature
description: "Implement a requested behavior change or new feature against existing product and code contracts. Not for bug diagnosis or review only."
---

# Implement Feature

1. Trace the entry point to persistence or the final consumer. Extract acceptance examples and existing invariants; label assumptions instead of promoting them to requirements.
2. Prefer a small end-to-end slice that reuses existing seams. Preserve API, data, and UI compatibility unless the request calls for a change.
3. Test the smallest seam that proves the new behavior and run the affected entry point if available. Update only docs or migration notes made stale by the change.
4. Report delivered behavior, relevant checks, and any untested boundary.
