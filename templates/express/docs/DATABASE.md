# Database

*Template for project adoption.* Identify the engine and version evidence, migration directory, schema owner and a representative reader and writer. Name environment keys only. If the project has no persistent store, omit this page and its link.

## Request lifetime and writes

Trace the route handler through the service to its pool or data adapter. Identify which layer opens, commits and releases a transaction, including on early response or error. Check whether the session store and domain store have independent lifecycles.

For a multi-step write, document what an HTTP retry can repeat and which constraint or idempotency mechanism makes that safe, if present.

## Invariant to keep

Replace this guidance with a project entry using `operation | constraint or transaction owner | old-data behavior | evidence`. Cite a file and symbol or an observed local check for each material claim. For schema changes, record the supported application/schema combinations, backfill order and first irreversible step. Verify migrations only on an authorized disposable database with synthetic data.
