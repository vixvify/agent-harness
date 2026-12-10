# Retrieval pipeline and evaluation

Keep this page only when the application retrieves external context. Trace one approved source document to the answer shown to a user. For each boundary identify the implementation, version, access scope and evidence.

| Stage | What to pin or observe |
| --- | --- |
| Ingestion | Source revision, document identity, permissions, update/deletion handling and parser or cleaning version. |
| Chunking and indexing | Chunk boundaries and overlap, source spans, embedding identity, dimensions and index revision. |
| Retrieval and ranking | Query transform, filters, search settings, top-k, optional reranker and ordering after deduplication. |
| Context and generation | Token budget, selected passages, truncation, prompt/model revision and citation mapping back to source spans. |

Construct an evaluation set with a question ID, expected supporting source or span and whether an answer is supported. Evaluate retrieval before generation. Record evidence recall at a declared cutoff and ranking quality where judgments exist. Then inspect claims against the **actual supplied context**, citation correctness and abstention for no-evidence questions. Count unsupported claims and label the denominator.

Use the same corpus and labeled queries for a before/after comparison. Include updated documents and access-filtered examples using synthetic identities where relevant. Keep run-level scores in [experiments](EXPERIMENTS.md) and dataset provenance in [the dataset record](DATASET.md).
