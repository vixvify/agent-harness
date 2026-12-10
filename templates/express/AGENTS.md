# Project instructions for Express.js

This overlay is a starting point for an Express application. When adopting it, merge with the project's existing root and nested guidance. Keep the setup pass limited to instructions and documentation. Replace prompts with evidence from this checkout and label decisions for an empty project as planned.

## Map the project

Resolve the installed Express major version and CommonJS or ESM convention. Locate app construction, listener startup, route mounts, parsing, authentication and the final error middleware in registration order.

## Coding standards

In TypeScript files, do not introduce explicit `any`. Validate request input and give every handler a single response path. Apply the [coding standards](docs/CODING_STANDARDS.md) when writing or reviewing changes. Use the affected package's configured checks.

## Make and verify changes

Follow the request until exactly one component sends the response. Inspect existing async wrappers and the installed version's error semantics before changing propagation. Preserve the import specifiers expected by the runtime.

Exercise the mounted app for a route change. For session-backed flows, keep one test client across login and follow-up requests and verify session-store cleanup. Record the app's actual start and HTTP test commands.

## What to retain after adoption

Keep a short map of the entry point, the rule it owns and a check that exercises it. For installation and local setup, copy the supported runtime, install command, working directory and required services from the project's manifests or CI. Record the exact command and expected observation for a first successful run. If a prerequisite is undocumented, identify where to verify it. Avoid guessing a package manager, service URL or credential.

Keep the topic pages that apply and remove links to pages you omit.

- [Architecture](docs/ARCHITECTURE.md)
- [Testing](docs/TESTING.md)
- [Database](docs/DATABASE.md)
- [API and interfaces](docs/API.md)
- [Security](docs/SECURITY.md)
