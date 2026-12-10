# Project instructions for Express.js

This overlay is a starting point for an Express application. When adopting it, merge with the project's existing root and nested guidance. Keep the setup pass limited to instructions and documentation. Replace prompts with evidence from this checkout and label decisions for an empty project as planned.

## Map the project

Resolve the installed Express major version and CommonJS or ESM convention. Locate app construction, listener startup, route mounts, parsing, authentication and the final error middleware in registration order.

## Coding standards

In TypeScript files, do not introduce explicit `any`. Validate request input and give every handler a single response path. Apply the [coding standards](docs/CODING_STANDARDS.md) when writing or reviewing changes. Use the affected package's configured checks.

## Make and verify changes

Follow the request until exactly one component sends the response. Inspect existing async wrappers and the installed version's error semantics before changing propagation. Preserve the import specifiers expected by the runtime.

Exercise the mounted app for a route change. For session-backed flows, keep one test client across login and follow-up requests and verify session-store cleanup. Record the app's actual start and HTTP test commands.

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
| Review sign-in, session expiry, revocation or a suspended account | Project skill `auth-session-review` and the access policy for the affected entry point |
