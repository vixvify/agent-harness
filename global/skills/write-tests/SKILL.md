---
name: write-tests
description: "Add focused unit, integration, or end-to-end tests for a behavior or regression."
---

# Write Tests

1. Use the existing runner, fixtures, and commands. Choose unit tests for pure rules, integration tests for component boundaries, and E2E for a critical visible journey.
2. Assert observable outcomes and failure cases. Isolate data and time, avoid brittle sleeps, and use disposable test services rather than shared or production systems.
3. Run the focused test, document setup and skipped cases, and avoid application edits unless separately requested.
