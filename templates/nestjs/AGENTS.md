# Project instructions for NestJS

This overlay is a starting point for a NestJS service. When adopting it, merge with the project's existing root and nested guidance. Keep the setup pass limited to instructions and documentation. Replace prompts with evidence from this checkout and label decisions for an empty project as planned.

## Map the project

Start at the application bootstrap, root module and one controller. Follow its provider token into the implementation and storage adapter. Identify which setup function enables global pipes, guards, interceptors or error filters.

## Coding standards

In TypeScript files, do not introduce explicit `any`. Validate transport input before it reaches the business operation. Apply the [coding standards](docs/CODING_STANDARDS.md) when writing or reviewing changes. Use the affected package's configured checks.

## Make and verify changes

Keep module import/export and provider scope visible when adding a dependency. For a write spanning repositories, identify who starts the transaction and how both repositories receive its context.

Use the package script and test project already wired in CI. Verify a changed DTO through an HTTP app with the actual global validation setup. A direct service call bypasses decorators and bootstrap wiring.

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
