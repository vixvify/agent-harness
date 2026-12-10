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
| Change identity, permissions or sensitive data handling | [Security](docs/SECURITY.md) |
| Change an artifact, runtime configuration or rollout sequence | [Deployment](docs/DEPLOYMENT.md) |
| Review sign-in, session expiry, revocation or a suspended account | Project skill `auth-session-review` and the access policy for the affected entry point |

Use [Next.js rendering review](.agents/skills/nextjs-rendering-review/SKILL.md) for route freshness and server/client data flow.
