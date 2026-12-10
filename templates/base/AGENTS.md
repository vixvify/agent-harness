# Project instructions for Language-agnostic

This overlay is a starting point for a repository with no more specific overlay. When adopting it, merge with the project's existing root and nested guidance. Keep the setup pass limited to instructions and documentation. Replace prompts with evidence from this checkout and label decisions for an empty project as planned.

## Map the project

Read the launch target used by CI or a developer task. Follow it to one executable or exported API, then find the test that invokes it. Identify the component responsible for the most important data or business invariant in that path.

## Coding standards

Keep domain decisions in the component that owns the invariant and validate external input at the boundary. Apply the [coding standards](docs/CODING_STANDARDS.md) when writing or reviewing changes. Use the affected package's configured checks.

## Make and verify changes

Build a command map from the checked-in build definition. Include initial setup, a fast behavior check and the wider check CI uses. Record platform or service prerequisites and what success looks like.

When changing a shared helper, inspect its real consumers first. A helper used by both a command and a worker may have different error-handling obligations at each boundary.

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
| Change identity, permissions or sensitive data handling | [Security](docs/SECURITY.md) |
