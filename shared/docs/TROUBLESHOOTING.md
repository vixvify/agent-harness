# Troubleshooting

Create an entry after observing a problem or verifying a documented failure mode. Include enough context for another contributor to distinguish similar symptoms. Leave speculative diagnoses as hypotheses.

| Field | What to record |
| --- | --- |
| Symptom and scope | First failing step, concise redacted error, affected runtime, revision and environment. |
| Diagnostic sequence | Start with a local observation that discriminates between causes. For each check record the expected result and what a different result would imply. |
| Cause and evidence | The first divergent input, missing dependency or incorrect decision, including the evidence that distinguishes it from a downstream failure. |
| Recovery | Smallest reversible correction, affected state and how to recover if it fails. Identify steps that require the system owner. |
| Confirmation | Repeat the original operation, verify any durable side effect and name the regression check. |

Keep normal startup steps in [local development](DEVELOPMENT.md). Before sharing diagnostics, remove secret values, identifying data and full environment or configuration dumps. Record a link to the responsible file or job, plus the last revision where the entry was verified.
