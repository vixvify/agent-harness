# Project instructions for Machine learning / AI

This overlay is a starting point for an ML pipeline or AI application. When adopting it, merge with the project's existing root and nested guidance. Keep the setup pass limited to instructions and documentation. Replace prompts with evidence from this checkout and label decisions for an empty project as planned.

## Map the project

First establish whether the project trains models or consumes an existing one. For training, trace data provenance, split assignment, transforms, checkpoint and metric. For an application, trace the request, retrieval or prompt construction, inference and output handling.

## Coding standards

Version the inference contract and keep evaluation data out of fitting and model selection. Apply the [coding standards](docs/CODING_STANDARDS.md) when writing or reviewing changes. Use the affected package's configured checks.

## Make and verify changes

Record the grouping unit and which data selected thresholds or checkpoints. Compare serving and offline preprocessing and label order. Use synthetic or already approved fixtures and keep artifact identifiers separate from private data.

List the fast test path separately from checks requiring weights, GPU, data access or a provider. Record unmeasured limitations and the exact comparison a score supports. Downloads or provider calls need their own authorization.

## Choose documentation by task

Open the row relevant to the change and follow its evidence into source. During adoption, point these routes at the project's existing pages where they already serve the same purpose. Omit inapplicable topics.

| Task | Start here |
| --- | --- |
| Understand a business rule, lifecycle or rejected transition | `docs/DOMAIN.md` |
| Set up local dependencies, environment or run commands | `docs/DEVELOPMENT.md` |
| Diagnose a known failure or verify a recovery | `docs/TROUBLESHOOTING.md` |
| Record a consequential design choice | `docs/decisions/ADR-TEMPLATE.md` and existing decisions |
| Trace a request or job and locate the module that owns a change | [Architecture](docs/ARCHITECTURE.md) |
| Select fixtures and checks that exercise the changed behavior | [Testing](docs/TESTING.md) |
| Change identity, permissions or sensitive data handling | [Security](docs/SECURITY.md) |
| Change an artifact, runtime configuration or rollout sequence | [Deployment](docs/DEPLOYMENT.md) |
| Review ingestion, labels, splits or a resumed import | [Dataset record](docs/DATASET.md) and the `data-pipeline-review` skill |
| Plan or compare training runs | [Experiment ledger](docs/EXPERIMENTS.md) and `ml-experiment-workflow` |
| Change loading, preprocessing or inference behavior | [Model contract](docs/MODEL.md) |
| Evaluate retrieval, ranking or grounded answers | [Retrieval pipeline](docs/RAG.md) and `rag-evaluation` |

For assigned implementation work use [ml-engineer](.codex/agents/ml-engineer.toml). For an independent read-only assessment use [ml-evaluation-auditor](.codex/agents/ml-evaluation-auditor.toml). Use [ml-evaluation-check](.agents/skills/ml-evaluation-check/SKILL.md) when assessing already recorded scores or serving parity.
