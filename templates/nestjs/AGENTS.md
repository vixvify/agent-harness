# Project instructions: NestJS

This is an unadapted template, not a statement of repository facts. Follow the user's scope and existing project instructions; ask before resolving conflicting business rules or broadening write access.

## First application

1. Locate the actual entry point, root/feature modules, dependency injection wiring, validation setup, and data adapter from source.
2. Inspect source, architecture, current commands and business invariants read-only before adapting this file. Use directly observed paths and behaviors, not stale examples or guesses.
3. For a new repository, document only established decisions and existing files. Mark future decisions as open. For an existing repository, preserve existing instructions and merge a reviewed proposal instead of overwriting them. Treat contradictions as questions, not defaults.
4. Replace this setup section with a short, verified map and actual check commands when ready. Keep optional documentation only when the code and project scope justify it. Do not edit application code while adapting the template.

## Stack-specific checks

- Trace controller, guards/pipes, service, and persistence boundaries for one route. Keep ownership and transaction boundaries explicit.
- Use providers/tokens already established by the codebase; do not introduce base classes or extra adapter layers by default.
- Exercise HTTP wiring with the real application bootstrap semantics where possible and verify DTO rejection and auth behavior with ordinary expected-denial tests.

## Documentation

- [Architecture](docs/ARCHITECTURE.md)
- [Testing](docs/TESTING.md)
- [Database](docs/DATABASE.md)
- [API and interfaces](docs/API.md)
- [Security](docs/SECURITY.md)
- [Deployment](docs/DEPLOYMENT.md)

Keep English documentation grounded in source and communicate validation limits explicitly.
