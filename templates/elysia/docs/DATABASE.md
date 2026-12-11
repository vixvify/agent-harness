# Persistence and delivery

Keep this page if the application owns persistent state. Identify the adapter, migration runner and lifecycle owner from checked-in code. Trace one command from its handler through the service or repository, transaction and returned outcome. Verify that every participating write uses the same transaction context and preserves resource scope.

For a migration, record old-reader and new-writer compatibility, a resumable backfill and the first irreversible step. For a job or webhook, identify the durable operation key, commit-to-delivery gap and the result of repeated delivery. Exercise integrity only in a disposable store and record the before/after state for a rejected write.
