# Project instructions for Go

This overlay is a starting point for a Go module or workspace. When adopting it, merge with the project's existing root and nested guidance. Keep the setup pass limited to instructions and documentation. Replace prompts with evidence from this checkout and label decisions for an empty project as planned.

## Map the project

Inspect go.mod, any go.work, main packages, exported APIs and CI flags. Follow a command or handler into its package, context-aware I/O and cleanup path. Identify which package owns each invariant.

## Coding standards

Carry the caller's context through blocking operations and give concurrent work a defined lifetime. Apply the [coding standards](docs/CODING_STANDARDS.md) when writing or reviewing changes. Use the affected package's configured checks.

## Make and verify changes

For concurrent work, document cancellation, channel close ownership and the signal that a goroutine has exited. For persistence, trace the same transaction through each write participating in the operation.

Record the package selector and build tags from CI. Use an integration check for a database invariant, and a race-enabled test when relevant and supported. Note which cases ordinary package tests skip.

## What to retain after adoption

Keep a short map of the entry point, the rule it owns and a check that exercises it. For installation and local setup, copy the supported runtime, install command, working directory and required services from the project's manifests or CI. Record the exact command and expected observation for a first successful run. If a prerequisite is undocumented, identify where to verify it. Avoid guessing a package manager, service URL or credential.

Keep the topic pages that apply and remove links to pages you omit.

- [Architecture](docs/ARCHITECTURE.md)
- [Testing](docs/TESTING.md)
- [Database](docs/DATABASE.md)
- [API and interfaces](docs/API.md)
- [Deployment](docs/DEPLOYMENT.md)
