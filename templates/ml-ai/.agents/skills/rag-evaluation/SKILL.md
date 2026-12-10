---
name: rag-evaluation
description: "Evaluate a retrieval-augmented application by attributing answer errors to ingestion, retrieval, ranking, context assembly or generation."
---

# RAG evaluation

Use for retrieval-augmented answer quality, grounding and citation claims. Select a permitted corpus snapshot and a small question set with stable document/span identifiers. Include answerable, ambiguous and no-evidence items where relevant. For an existing system, use recorded traces or approved local fixtures.

## Workflow

1. Trace document extraction, version and access scope into chunk IDs, boundaries, embedding configuration and vector index. Confirm the labeled evidence exists in the indexed version. Record the embedding/query preprocessing and any metadata filters.
2. Capture initial vector-search candidates, scores or ranks, and the post-rerank list. For answerable queries compute the chosen retrieval measure against labeled evidence, specifying k and its denominator. Preserve per-query results so a ranking regression can be localized.
3. Inspect the actual model context after deduplication, order, formatting and token budget. Record whether the supporting span survived. An index hit can disappear during truncation.
4. Score the answer at the claim level against the supplied context. Check that each citation resolves to the stated version and supports the associated claim. Track unsupported factual claims, incorrect references and appropriate abstention on no-evidence items separately.
5. Compare changes on the same questions and corpus. When traces allow, hold the generator input fixed to examine generation or supply a known supporting passage to separate generation failures from retrieval misses. Record model, prompt, retriever, reranker and index versions.

## Verification and output

Return retrieval and generation results with denominators, a representative failure traced to its earliest failed stage, and any unmeasured stage. Use a compact per-question record with relevant span IDs, retrieved ranks, context inclusion, claim support and citation decision. Count no-evidence cases separately from retrieval recall. Mark replayed traces versus actual runs. External inference, new embeddings and corpus uploads require the scope to cover them.
