# Project instructions for Next.js

This overlay is a starting point for a Next.js project. When adopting it, merge with the project's existing root and nested guidance. Keep the setup pass limited to instructions and documentation. Replace prompts with evidence from this checkout and label decisions for an empty project as planned.

## Map the project

Locate the Next.js dependency and lockfile, active router roots and runtime configuration. Pick a real route and identify its server data source, browser interaction and mutation or navigation path. Record the route segment that owns loading and error handling.

## Coding standards

In TypeScript files, do not introduce explicit `any`. Validate external data before passing it into components. Apply the [coding standards](docs/CODING_STANDARDS.md) when writing or reviewing changes. Use the affected package's configured checks.

## Make and verify changes

When organizing a page, split components around state ownership, interaction lifecycle, reuse and server/client boundaries. Keep route-private UI close to the route. Use the [component splitting guide](docs/CODING_STANDARDS.md#when-to-split-a-component) for extraction decisions and a worked form example.

Trace cache ownership before changing a fetch or invalidation call. Check whether a request is personalized, where the output is serialized and which layer can reuse it. Verify the route under the runtime mode affected by the change.

For UI changes, cover first load, empty state and at least the changed interaction. For a mutation, revisit the route and check the displayed value against the backing fixture. Record the repository's actual dev, build and test scripts.

## What to retain after adoption

Keep a short map of the entry point, the rule it owns and a check that exercises it. For installation and local setup, copy the supported runtime, install command, working directory and required services from the project's manifests or CI. Record the exact command and expected observation for a first successful run. If a prerequisite is undocumented, identify where to verify it. Avoid guessing a package manager, service URL or credential.

Use [Next.js rendering review](.agents/skills/nextjs-rendering-review/SKILL.md) for route freshness and server/client data flow.

Keep the topic pages that apply and remove links to pages you omit.

- [Architecture](docs/ARCHITECTURE.md)
- [Testing](docs/TESTING.md)
- [API and interfaces](docs/API.md)
- [Security](docs/SECURITY.md)
- [Deployment](docs/DEPLOYMENT.md)
