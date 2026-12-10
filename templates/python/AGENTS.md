# Project instructions: Python

This is an unadapted template, not a statement of repository facts. Follow the user's scope and existing project instructions; ask before resolving conflicting business rules or broadening write access.

## First application

1. Identify the interpreter constraint, packaging/dependency tool, application or CLI entry points, and test configuration from checked-in files.
2. Inspect source, architecture, current commands and business invariants read-only before adapting this file. Use directly observed paths and behaviors, not stale examples or guesses.
3. For a new repository, document only established decisions and existing files. Mark future decisions as open. For an existing repository, preserve existing instructions and merge a reviewed proposal instead of overwriting them. Treat contradictions as questions, not defaults.
4. Replace this setup section with a short, verified map and actual check commands when ready. Keep optional documentation only when the code and project scope justify it. Do not edit application code while adapting the template.

## Stack-specific checks

- Use the existing package invocation and dependency lock convention. Confirm imports from the entry point used in production or distribution, not only from a developer's cwd.
- Keep import-time network, I/O, and process side effects out of library modules unless established and explicitly required.
- Use existing local fixtures and isolated runtimes; separate external-service integration from default fast tests.

## Documentation

- [Architecture](docs/ARCHITECTURE.md)
- [Testing](docs/TESTING.md)
- [API and interfaces](docs/API.md)
- [Deployment](docs/DEPLOYMENT.md)

Keep English documentation grounded in source and communicate validation limits explicitly.
