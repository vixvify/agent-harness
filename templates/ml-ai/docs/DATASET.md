# Dataset record

Create a record per version used for fitting, evaluation or indexing. Reference an approved source and immutable revision, manifest or digest. Keep access procedures and raw sensitive examples outside this document.

| Record | Evidence to keep |
| --- | --- |
| Origin and permitted use | Source owner, acquisition boundary, rights or approval evidence and permitted destinations. |
| Schema and labels | Observation ID, grouping key, units, types, missing-value policy, label definition, who produced it and known label noise. |
| Transformation | Ingestion and cleaning entry points, deduplication keys, exclusion criteria and counts before/after each material step. |
| Partition | Split method and seed or time cutoff, grouping unit, counts and overlap check. Identify the partition used to fit transforms. |
| Operational state | Batch identity, durable checkpoint, rejected-row policy, what a resumed import can replay and how duplicate output is prevented. |

For a new dataset, verify the pipeline with a small approved fixture containing a duplicate, a missing field and a late interruption. Record observed output and unresolved quality limitations. Reference this dataset ID from [experiments](EXPERIMENTS.md) instead of copying the manifest.
