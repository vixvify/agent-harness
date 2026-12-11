# Model and inference contract

Use a record for each supported artifact set or provider-backed model. Identify the implementation family, purpose, source revision and the preprocessing, tokenizer, label map and threshold that must move with it. Cite the actual loader or adapter.

| Boundary | What a caller needs |
| --- | --- |
| Architecture | Identify the model components and data flow from the implementation or artifact manifest. Record trainable versus frozen parts and runtime dependencies. For a hosted model, record the provider boundary and any undisclosed internals as unknown. |
| Input | Shape or schema, units, encoding, length limits, batch behavior and handling of missing fields. |
| Output | Shape, class order, units or score meaning, decision rule and invalid or empty output behavior. |
| Runtime | Supported device and precision, startup resources, concurrency limits and any measured latency with workload context. |
| Recovery | Compatible earlier artifact set, readiness observation and fallback when loading or inference fails. |

Document one synthetic input with its expected shape and allowed output, including tolerance if appropriate. Compare offline and serving paths under the same artifact versions. Link the [experiment record](EXPERIMENTS.md) supporting each performance claim. State the domains, classes or conditions that were not evaluated and the observed failure modes.
