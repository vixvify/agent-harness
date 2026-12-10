# Project instructions for Python

This overlay is a starting point for a Python package, CLI or service. When adopting it, merge with the project's existing root and nested guidance. Keep the setup pass limited to instructions and documentation. Replace prompts with evidence from this checkout and label decisions for an empty project as planned.

## Map the project

Identify the supported interpreter, packaging tool, dependency groups and lock or constraints file. Resolve one real entry point from packaging metadata or launch configuration and follow its imports into the application.

## Coding standards

Keep public interfaces typed where supported and make resource ownership and import-time behavior explicit. Apply the [coding standards](docs/CODING_STANDARDS.md) when writing or reviewing changes. Use the affected package's configured checks.

## Make and verify changes

Keep import-time side effects visible. When changing a package path or resource, check execution from outside the source root in the supported environment. Include the installed entry point if users receive a wheel or image.

Locate the configured test runner, markers and working directory. Distinguish tests using the source tree from those that install the artifact. Record which dependencies a contributor needs for each.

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
| Change an externally callable route, command or package interface | [API and interfaces](docs/API.md) |
| Change an artifact, runtime configuration or rollout sequence | [Deployment](docs/DEPLOYMENT.md) |
