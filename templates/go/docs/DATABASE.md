# Database

*Template for project adoption.* Identify the engine and version evidence, migration directory, schema owner and a representative reader and writer. Name environment keys only. If the project has no persistent store, omit this page and its link.

## Following the transaction handle

Find the driver or generated query layer, connection owner and migration tool. Trace context and transaction handles across a complete operation. Identify where rows, statements and transactions are closed or finalized.

For a transaction touching two repositories, check that both execute through the same transaction object. Document the disposable integration case that distinguishes full rollback from a partial write.

## Invariant to keep

Replace this guidance with a project entry using `operation | constraint or transaction owner | old-data behavior | evidence`. Cite a file and symbol or an observed local check for each material claim. For schema changes, record the supported application/schema combinations, backfill order and first irreversible step. Verify migrations only on an authorized disposable database with synthetic data.
