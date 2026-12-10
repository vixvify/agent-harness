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

## Dataset construction, splits and labels

- Define the unit of observation, prediction and split. Related rows from the same subject, document, device or session must stay together when independence is assumed. Check intersections on the actual grouping keys.
- Detect duplicates or near-identical samples across partitions when the source permits duplication. Record how duplicate groups were assigned and retain enough stable metadata to repeat the split on the same data.
- For a time-based prediction, reconstruct which features were available at decision time. Follow joins and label generation to catch future updates leaking into historical examples. Record the cutoff and time zone.
- Fit imputation, normalization, feature selection and learned vocabularies using training data only. Apply the fitted transform consistently to held-out data and inference. [scikit-learn evaluation pitfalls](https://scikit-learn.org/stable/common_pitfalls.html)
- Distinguish missing labels, negative observations and excluded examples. Report exclusions with counts and reasons. Keep the mapping from class identifier to display label with the model artifact.
- Validate input schema before expensive computation. Check shape, dtype, units, valid ranges, missingness and impossible combinations. Separate data-quality counts from model prediction failures.

## Experiments, metrics and reproducibility

- Create a run manifest with revision, resolved configuration, data/split identifiers, preprocessing artifact, checkpoint, evaluation command and environment. Record mutable provider aliases with available version metadata.
- Keep model selection, early stopping, prompt selection and threshold tuning on a validation partition. Freeze these decisions before final evaluation. Record any reuse that limits interpretation of the final score.
- Choose metrics that match the decision cost and unit of use. Specify denominator, averaging rule, threshold and handling of empty groups. Report counts beside percentages and define what happens when a metric is undefined.
- Evaluate relevant slices such as source, language, input size or time period when sample sizes support interpretation. Report uncertainty or insufficiency on sparse slices and avoid conclusions that exceed the evaluation design.
- Persist checkpoints and manifests coherently. A resumable run should identify optimizer, scheduler and progress state when needed, alongside weights. Verify that resume begins at the intended step and refers to the same split.
- Compare baseline and candidate on matched inputs. If batching, precision, retrieval index or decoding settings changed as well, record that confounder and narrow claims accordingly.

## Serving, inference and structured generation

- Set the serving model's inference mode and gradient policy where the framework distinguishes them. Check shape and label order on a synthetic batch of one and a larger batch.
- Treat preprocessing, tokenizer, label map, input schema and thresholds as versioned dependencies. Refuse or visibly degrade an incompatible combination before accepting requests.
- Cap input and output size, concurrent requests, queue length and per-request work using actual resource constraints. Handle empty batches and input that exceeds the supported size explicitly.
- For a retrieval or generation system, version prompt template, retrieval configuration, index and output parser. Include a no-evidence case and a grounded case with a known supporting fixture.
- Validate structured output before handing it to downstream code. Define behavior for truncated output, absent fields and an unavailable provider. Separate invalid output from a legitimate empty answer in both metrics and UI.
- Scope stored responses and retrieval caches to the privacy boundary and relevant model/config versions. Define refresh and invalidation when source documents or access rights change.

## Runtime operations, telemetry and release

- Keep secrets, raw prompts, private examples and completions outside default logs. Log model/config revision, timing, outcome and token or item counts where permitted. Use sanitized synthetic inputs in bug reports.
- Resolve approved artifacts by immutable reference where available and verify compatibility when loading them. Publish a complete artifact set together so serving cannot observe a partially written release.
- Track data validation failures, empty retrieval results, model errors and provider timeouts as separate outcomes. Observe input distribution or missingness changes using permitted aggregate statistics.
- Attribute latency to preprocessing, queueing, inference and postprocessing. Compare throughput, latency and memory on representative input sizes. Include warmup behavior for hardware-backed inference.
- Define rollout criteria relative to an identified baseline and a compatible rollback artifact. If feedback labels arrive late, distinguish early operational signals from a verified change in model quality.
- For stochastic results, record the source of variation and evaluate repeated runs when it matters. In CI, verify shapes, contracts and allowed ranges with deterministic fixtures rather than exact free-text outputs.

| Change to review | Acceptance evidence |
| --- | --- |
| An offline score improves after changing preprocessing | Baseline and candidate use the same held-out IDs, no group overlaps training, the transform was fitted only on training data and the reported denominator matches. |
| The serving loader switches tokenizers | A synthetic example yields compatible token IDs or the intended documented difference. The manifest ties each result to the precise model/tokenizer pair. |
| An AI application changes its structured output | Valid, truncated, malformed and empty fixture outputs reach the documented caller outcomes without a live provider call. |

## Maintainable pipeline code

- Give a transformation a named input schema and a defined output schema. Use explicit axis, label and feature names around reshapes or joins where a numerically valid array can have the wrong meaning.
- Separate fit-time state changes from transformations applied to new data. A loader used by evaluation or serving must not silently refit encoders from the incoming batch.
- Keep randomness under an explicit run or component seed when reproducibility is required. Avoid a helper resetting global random state midway through an experiment.
- Give stages explicit inputs, output locations and completion criteria. Reusing a cached dataset or embedding requires matching the source revision and transformation configuration.
- Scope notebooks to exploration and reporting when the same workflow is required in CI or serving. Move reusable code into an importable module and verify the notebook and application resolve the same implementation.

## Checks

Use small synthetic examples to verify shape, empty input, label order and evaluation/serving parity. For a retrieval application, include a no-result case. For training changes, compare against an identified baseline on the same split and metric with sample counts. Reserve expensive or external runs for the requested evaluation. Apply the language formatter, lint and type checks already configured for pipeline or serving code.
