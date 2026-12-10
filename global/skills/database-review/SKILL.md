---
name: database-review
description: "Review schemas, queries, transactions, or migration plans without applying changes to a real database."
---

# Database Review

1. Read migrations, model definitions, and representative call sites. Confirm constraints, nullability, data ownership, ordering, and transactional invariants.
2. Check expected cardinality, locking, indexing, compatibility between app versions, and backfill or rollback risk. Prefer sanitized fixtures or disposable databases for verification; do not run production queries.
3. Report evidence-backed findings, a migration sequence when relevant, and validation steps. No writes, migrations, dumps, or privilege changes against shared systems.
