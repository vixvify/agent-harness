# Project instructions for NestJS

This overlay is a starting point for a NestJS service. When adopting it, merge with the project's existing root and nested guidance. Keep the setup pass limited to instructions and documentation. Replace prompts with evidence from this checkout and label decisions for an empty project as planned.

## Map the project

Start at the application bootstrap, root module and one controller. Follow its provider token into the implementation and storage adapter. Identify which setup function enables global pipes, guards, interceptors or error filters.

## Coding standards

In TypeScript files, do not introduce explicit `any`. Validate transport input before it reaches the business operation. Apply the [coding standards](docs/CODING_STANDARDS.md) when writing or reviewing changes. Use the affected package's configured checks.

## Make and verify changes

Keep module import/export and provider scope visible when adding a dependency. For a write spanning repositories, identify who starts the transaction and how both repositories receive its context.

Use the package script and test project already wired in CI. Verify a changed DTO through an HTTP app with the actual global validation setup. A direct service call bypasses decorators and bootstrap wiring.

## What to retain after adoption

Keep a short map of the entry point, the rule it owns and a check that exercises it. For installation and local setup, copy the supported runtime, install command, working directory and required services from the project's manifests or CI. Record the exact command and expected observation for a first successful run. If a prerequisite is undocumented, identify where to verify it. Avoid guessing a package manager, service URL or credential.

Keep the topic pages that apply and remove links to pages you omit.

- [Architecture](docs/ARCHITECTURE.md)
- [Testing](docs/TESTING.md)
- [Database](docs/DATABASE.md)
- [API and interfaces](docs/API.md)
- [Security](docs/SECURITY.md)
- [Deployment](docs/DEPLOYMENT.md)
