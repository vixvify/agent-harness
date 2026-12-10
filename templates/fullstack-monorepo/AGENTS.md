# Project instructions for Full-stack / Monorepo

This overlay is a starting point for a repository with multiple workspace packages. When adopting it, merge with the project's existing root and nested guidance. Keep the setup pass limited to instructions and documentation. Replace prompts with evidence from this checkout and label decisions for an empty project as planned.

## Map the project

Resolve the workspace manager, lockfile, package graph and independently deployed units. Trace one user action across a client, its API, any schema or generated types and the service that persists the result.

## Coding standards

Keep package contracts explicit. In TypeScript packages, do not introduce explicit `any` and validate values crossing runtime boundaries. Apply the [coding standards](docs/CODING_STANDARDS.md) when writing or reviewing changes. Use the affected package's configured checks.

## Make and verify changes

Locate instructions at the root and in each affected subtree. Put package-only commands with the package. Edit the canonical contract before regenerating its outputs and inspect all consumers, including jobs or clients outside the import graph.

Record exact package filters and at least one check across the changed boundary. Check CI path filters for missed consumers. For a migration, identify compatible server, client and schema versions during a staggered rollout.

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
| Change a query, transaction, schema or migration | [Database](docs/DATABASE.md) |
| Change an externally callable route, command or package interface | [API and interfaces](docs/API.md) |
| Change identity, permissions or sensitive data handling | [Security](docs/SECURITY.md) |
| Change an artifact, runtime configuration or rollout sequence | [Deployment](docs/DEPLOYMENT.md) |
| Review sign-in, session expiry, revocation or a suspended account | Project skill `auth-session-review` and the access policy for the affected entry point |

Use [workspace impact map](.agents/skills/workspace-impact-map/SKILL.md) when selecting package checks from a diff. The optional [workspace boundary auditor](.codex/agents/workspace-boundary-auditor.toml) covers dependency direction and shared contracts in an authorized independent review.
