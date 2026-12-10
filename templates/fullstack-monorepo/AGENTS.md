# Project instructions for Full-stack / Monorepo

This overlay is a starting point for a repository with multiple workspace packages. When adopting it, merge with the project's existing root and nested guidance. Keep the setup pass limited to instructions and documentation. Replace prompts with evidence from this checkout and label decisions for an empty project as planned.

## Map the project

Resolve the workspace manager, lockfile, package graph and independently deployed units. Trace one user action across a client, its API, any schema or generated types and the service that persists the result.

## Coding standards

Keep package contracts explicit. In TypeScript packages, do not introduce explicit `any` and validate values crossing runtime boundaries. Apply the [coding standards](docs/CODING_STANDARDS.md) when writing or reviewing changes. Use the affected package's configured checks.

## Make and verify changes

Locate instructions at the root and in each affected subtree. Put package-only commands with the package. Edit the canonical contract before regenerating its outputs and inspect all consumers, including jobs or clients outside the import graph.

Record exact package filters and at least one check across the changed boundary. Check CI path filters for missed consumers. For a migration, identify compatible server, client and schema versions during a staggered rollout.

## What to retain after adoption

Keep a short map of the entry point, the rule it owns and a check that exercises it. For installation and local setup, copy the supported runtime, install command, working directory and required services from the project's manifests or CI. Record the exact command and expected observation for a first successful run. If a prerequisite is undocumented, identify where to verify it. Avoid guessing a package manager, service URL or credential.

Use [workspace impact map](.agents/skills/workspace-impact-map/SKILL.md) when selecting package checks from a diff. The optional [workspace boundary auditor](.codex/agents/workspace-boundary-auditor.toml) covers dependency direction and shared contracts in an authorized independent review.

Keep the topic pages that apply and remove links to pages you omit.

- [Architecture](docs/ARCHITECTURE.md)
- [Testing](docs/TESTING.md)
- [Database](docs/DATABASE.md)
- [API and interfaces](docs/API.md)
- [Security](docs/SECURITY.md)
- [Deployment](docs/DEPLOYMENT.md)
