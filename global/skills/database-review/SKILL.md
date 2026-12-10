---
name: database-review
description: "Review schema, query, transaction and migration changes for integrity, compatibility and operational risk."
---

# Database Review

Read the schema and migration history alongside the actual readers and writers. Identify which invariant each constraint protects, how nulls and duplicates are handled, and who owns the transaction. Compare previous migrations to learn the engine and tooling this project uses.

For a query change, inspect filtering, join cardinality, ordering and pagination on representative data. A seemingly harmless join can duplicate parent rows before a limit is applied. Use an existing plan or a disposable fixture to verify an assumption about an index. Label estimates when representative cardinality is unavailable.

For a schema change, walk through old app/new schema and new app/partially migrated data. Describe the ordering of additive changes, backfill, constraint enforcement and removal if relevant. Identify lock exposure, resumability and any point after which reverting code cannot recover data.

Report the affected query or migration, the violated invariant, evidence and the smallest corrective action. Restrict execution to authorized disposable databases with synthetic data. Shared migrations, dumps, privilege changes and production queries are outside this review.
