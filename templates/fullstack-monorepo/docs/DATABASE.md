# Database

*Template for project adoption.* Identify the engine and version evidence, migration directory, schema owner and a representative reader and writer. Name environment keys only. If the project has no persistent store, omit this page and its link.

## Coordinating readers and writers

Identify the package that owns migrations and all services, jobs or generators that read the affected schema. Map which versions may run concurrently during deployment and which component applies a data backfill.

For a column rename, document the compatibility period for old readers and writers, how backfill completion is observed and when removal becomes safe. Rehearse transitions on disposable data.

## Invariant to keep

Replace this guidance with a project entry using `operation | constraint or transaction owner | old-data behavior | evidence`. Cite a file and symbol or an observed local check for each material claim. For schema changes, record the supported application/schema combinations, backfill order and first irreversible step. Verify migrations only on an authorized disposable database with synthetic data.
