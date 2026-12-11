# ml-ai-01 — Versioned preprocessing shared by training and serving

Suggested layout for a new project. Adapt the names and entry points to the actual build and runtime.

```text
pyproject.toml
src/
  classifier/
    data/
      ingest.py
      splits.py
    features/
      transform.py
    training/
      train.py
      evaluate.py
    serving/
      predict.py
configs/
  baseline.toml
tests/
  fixtures/
  test_split_isolation.py
  test_inference_parity.py
docs/
  DATASET.md
  EXPERIMENTS.md
  MODEL.md
```

Use this for a project that trains and serves a model. Fit transformations on training data, persist the fitted state with the model, and have evaluation and serving load compatible artifacts. Store synthetic miniature inputs under tests/fixtures. Keep large datasets, weights and private experiment outputs in their approved storage. A provider-only AI application can omit the training directories.
