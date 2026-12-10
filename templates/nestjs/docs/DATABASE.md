# Database

*Template for project adoption.* Identify the engine and version evidence, migration directory, schema owner and a representative reader and writer. Name environment keys only. If the project has no persistent store, omit this page and its link.

## Matching application and migration settings

Find the registered data provider, module importing it, schema definition and migration runner. Compare how the application and CLI choose the data source, schema and migration directory without opening secret values.

For a service using a transaction, trace every participating repository to the same transaction context. Verify an ordinary failed operation leaves the expected rows unchanged in a disposable store.

## Invariant to keep

Replace this guidance with a project entry using `operation | constraint or transaction owner | old-data behavior | evidence`. Cite a file and symbol or an observed local check for each material claim. For schema changes, record the supported application/schema combinations, backfill order and first irreversible step. Verify migrations only on an authorized disposable database with synthetic data.
