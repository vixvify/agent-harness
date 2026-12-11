# Project instructions for Elysia

Adapt these instructions to the installed Elysia version, runtime and adapter. Find the manifest, lockfile, exported application, launch entry and registration of plugins, routes, schemas and hooks. Preserve existing project and package guidance. Stage documentation separately before merging it into an existing project.

Trace a request from the composed app through validation, identity, its handler and any transaction or background handoff. A plugin's hook scope and position can change the behavior of adjacent routes. Verify with the composed application and the actual entry point where the change depends on the adapter.

## Choose documentation by task

| Task | Start here |
| --- | --- |
| Place a route, plugin, worker or shared module | [Architecture](docs/ARCHITECTURE.md) and neighboring implementations |
| Write or review TypeScript and request lifecycle code | [Coding standards](docs/CODING_STANDARDS.md) |
| Change public input, status, headers or serialization | [API contracts](docs/API.md) |
| Modify permissions, sessions or protected data | [Security](docs/SECURITY.md) and the project skill `auth-session-review` |
| Change persistence, retries or event delivery | [Database](docs/DATABASE.md) and `docs/DOMAIN.md` for business invariants |
| Select unit, composed-app or adapter tests | [Testing](docs/TESTING.md) |
| Set up the development environment or diagnose a failure | `docs/DEVELOPMENT.md` or `docs/TROUBLESHOOTING.md` |
| Change build, health checks, deployment or shutdown | [Deployment](docs/DEPLOYMENT.md) |
| Record a consequential choice | `docs/decisions/ADR-TEMPLATE.md` |

Use the existing package manager, supported runtime versions, module layout and check commands. Keep only pages backed by source or confirmed project decisions.
