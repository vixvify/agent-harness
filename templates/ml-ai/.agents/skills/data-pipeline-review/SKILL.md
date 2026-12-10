---
name: data-pipeline-review
description: "Review an ingestion or preprocessing pipeline for reproducible dataset versions, data quality, split isolation and restart-safe batch imports."
---

# Data pipeline review

Use when source records become cleaned, deduplicated, split or versioned data, especially after an interrupted import. Start from a local manifest, importer, transform or test. Use approved fixtures with synthetic identifiers.

## Workflow

1. Trace source version, schema, row identity and grouping key through decoding, validation, cleaning, deduplication, split assignment and final dataset publication. Identify which transform can discard records, merge identities or change labels.
2. Account for valid, rejected, missing, duplicate and quarantined records according to actual stage semantics. Specify how legitimate zero, empty, absent and unknown labels differ. Identify the deterministic winner when duplicate records disagree.
3. Check time or group isolation at the unit the model predicts. Trace feature availability and learned transforms back to the training partition. Record enough manifest and transform identity to determine whether a cached batch or checkpoint belongs to the same dataset.
4. Follow a batch through durable write and checkpoint advance. Determine which rows are replayed after a failure on either side of that boundary. Inspect idempotent writes, ordering and version publication before recommending a retry.

## Verification and output

Compare an uninterrupted synthetic import with one interrupted and resumed at a batch boundary. Check record identities and values, disposition counts, manifest version and split membership. Compare stable content rather than timestamps when those are deliberately regenerated. A checkpoint that advances past a failed write should be visible in missing IDs even when counts happen to match. If execution is unavailable, identify the missing fixture or check. Report the affected stage, invariant, evidence, consequence and smallest corrective action.
