# ML and AI coding standards

## Data and model contracts

- Make input shape, dtype, units, feature order, missing-value handling and label ordering explicit at the transformation boundary. Reject incompatible input or apply a documented fallback. Keep preprocessing code and artifacts shared or versioned across evaluation and serving.
- Split at the correct grouping unit before fitting transforms, tuning thresholds or selecting checkpoints. Where time determines availability, use only information available at prediction time. Fit statistics on the training split and freeze them for evaluation.
- Name experiments, metrics and configuration fields precisely enough to reproduce a comparison. Record the data and split revision, code revision, artifact identity, seeds, model settings and metric definition. Distinguish deterministic fixtures from experiments with runtime variance.
- Keep reusable feature, training and inference logic in importable modules when it serves multiple callers. Separate experiment configuration from implementation. Derive file paths, device and resource limits from the existing configuration.

## Inference, privacy and resource use

- Validate model or provider outputs against the consumer contract. For structured generation, parse and validate the returned shape before using it. Treat retrieved material and generated text as data. Enforce tool permissions in application code.
- Bound context size, batch size, retries, latency and compute for the supported workload. Keep training and external inference out of module initialization and unit tests. Reuse loaded artifacts where their concurrency contract permits it.
- Keep data access within approved sources, consent and licensing terms. Log artifact versions, timing and aggregate failures while excluding private examples, prompts, credentials and raw model responses from routine telemetry.
- Version the model, tokenizer or preprocessor, schema and decision thresholds as a compatible set. Define the behavior for a missing artifact, provider timeout or output that fails validation. Record degraded results separately from successful predictions.

## Checks

Use small synthetic examples to verify shape, empty input, label order and evaluation/serving parity. For a retrieval application, include a no-result case. For training changes, compare against an identified baseline on the same split and metric with sample counts. Reserve expensive or external runs for the requested evaluation. Apply the language formatter, lint and type checks already configured for pipeline or serving code.
