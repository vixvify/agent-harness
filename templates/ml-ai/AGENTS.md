# Project instructions for Machine learning / AI

This overlay is a starting point for an ML pipeline or AI application. When adopting it, merge with the project's existing root and nested guidance. Keep the setup pass limited to instructions and documentation. Replace prompts with evidence from this checkout and label decisions for an empty project as planned.

## Map the project

First establish whether the project trains models or consumes an existing one. For training, trace data provenance, split assignment, transforms, checkpoint and metric. For an application, trace the request, retrieval or prompt construction, inference and output handling.

## Coding standards

Version the inference contract and keep evaluation data out of fitting and model selection. Apply the [coding standards](docs/CODING_STANDARDS.md) when writing or reviewing changes. Use the affected package's configured checks.

## Make and verify changes

Record the grouping unit and which data selected thresholds or checkpoints. Compare serving and offline preprocessing and label order. Use synthetic or already approved fixtures and keep artifact identifiers separate from private data.

List the fast test path separately from checks requiring weights, GPU, data access or a provider. Record unmeasured limitations and the exact comparison a score supports. Downloads or provider calls need their own authorization.

## What to retain after adoption

Keep a short map of the entry point, the rule it owns and a check that exercises it. For installation and local setup, copy the supported runtime, install command, working directory and required services from the project's manifests or CI. Record the exact command and expected observation for a first successful run. If a prerequisite is undocumented, identify where to verify it. Avoid guessing a package manager, service URL or credential.

Use [ML evaluation check](.agents/skills/ml-evaluation-check/SKILL.md) for baseline comparisons and serving parity. The optional [evaluation auditor](.codex/agents/ml-evaluation-auditor.toml) describes a read-only role for an authorized independent review.

Keep the topic pages that apply and remove links to pages you omit.

- [Architecture](docs/ARCHITECTURE.md)
- [Testing](docs/TESTING.md)
- [Security](docs/SECURITY.md)
- [Deployment](docs/DEPLOYMENT.md)
