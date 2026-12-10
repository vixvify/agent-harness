# Project instructions for Language-agnostic

This overlay is a starting point for a repository with no more specific overlay. When adopting it, merge with the project's existing root and nested guidance. Keep the setup pass limited to instructions and documentation. Replace prompts with evidence from this checkout and label decisions for an empty project as planned.

## Map the project

Read the launch target used by CI or a developer task. Follow it to one executable or exported API, then find the test that invokes it. Identify the component responsible for the most important data or business invariant in that path.

## Coding standards

Keep domain decisions in the component that owns the invariant and validate external input at the boundary. Apply the [coding standards](docs/CODING_STANDARDS.md) when writing or reviewing changes. Use the affected package's configured checks.

## Make and verify changes

Build a command map from the checked-in build definition. Include initial setup, a fast behavior check and the wider check CI uses. Record platform or service prerequisites and what success looks like.

When changing a shared helper, inspect its real consumers first. A helper used by both a command and a worker may have different error-handling obligations at each boundary.

## What to retain after adoption

Keep a short map of the entry point, the rule it owns and a check that exercises it. For installation and local setup, copy the supported runtime, install command, working directory and required services from the project's manifests or CI. Record the exact command and expected observation for a first successful run. If a prerequisite is undocumented, identify where to verify it. Avoid guessing a package manager, service URL or credential.

Keep the topic pages that apply and remove links to pages you omit.

- [Architecture](docs/ARCHITECTURE.md)
- [Testing](docs/TESTING.md)
- [Security](docs/SECURITY.md)
