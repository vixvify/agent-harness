# Project instructions for Go

This overlay is a starting point for a Go module or workspace. When adopting it, merge with the project's existing root and nested guidance. Keep the setup pass limited to instructions and documentation. Replace prompts with evidence from this checkout and label decisions for an empty project as planned.

## Map the project

Inspect go.mod, any go.work, main packages, exported APIs and CI flags. Follow a command or handler into its package, context-aware I/O and cleanup path. Identify which package owns each invariant.

## Coding standards

Carry the caller's context through blocking operations and give concurrent work a defined lifetime. Apply the [coding standards](docs/CODING_STANDARDS.md) when writing or reviewing changes. Use the affected package's configured checks.

## Make and verify changes

For concurrent work, document cancellation, channel close ownership and the signal that a goroutine has exited. For persistence, trace the same transaction through each write participating in the operation.

Record the package selector and build tags from CI. Use an integration check for a database invariant, and a race-enabled test when relevant and supported. Note which cases ordinary package tests skip.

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
| Change an artifact, runtime configuration or rollout sequence | [Deployment](docs/DEPLOYMENT.md) |
