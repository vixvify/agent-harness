# Project instructions for Python

This overlay is a starting point for a Python package, CLI or service. When adopting it, merge with the project's existing root and nested guidance. Keep the setup pass limited to instructions and documentation. Replace prompts with evidence from this checkout and label decisions for an empty project as planned.

## Map the project

Identify the supported interpreter, packaging tool, dependency groups and lock or constraints file. Resolve one real entry point from packaging metadata or launch configuration and follow its imports into the application.

## Coding standards

Keep public interfaces typed where supported and make resource ownership and import-time behavior explicit. Apply the [coding standards](docs/CODING_STANDARDS.md) when writing or reviewing changes. Use the affected package's configured checks.

## Make and verify changes

Keep import-time side effects visible. When changing a package path or resource, check execution from outside the source root in the supported environment. Include the installed entry point if users receive a wheel or image.

Locate the configured test runner, markers and working directory. Distinguish tests using the source tree from those that install the artifact. Record which dependencies a contributor needs for each.

## What to retain after adoption

Keep a short map of the entry point, the rule it owns and a check that exercises it. For installation and local setup, copy the supported runtime, install command, working directory and required services from the project's manifests or CI. Record the exact command and expected observation for a first successful run. If a prerequisite is undocumented, identify where to verify it. Avoid guessing a package manager, service URL or credential.

Keep the topic pages that apply and remove links to pages you omit.

- [Architecture](docs/ARCHITECTURE.md)
- [Testing](docs/TESTING.md)
- [API and interfaces](docs/API.md)
- [Deployment](docs/DEPLOYMENT.md)
