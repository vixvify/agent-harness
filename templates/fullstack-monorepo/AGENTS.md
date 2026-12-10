# Project instructions: Full-stack / Monorepo

This is an unadapted template, not a statement of repository facts. Follow the user's scope and existing project instructions; ask before resolving conflicting business rules or broadening write access.

## First application

1. Map package manager, workspace declarations, service/application ownership, dependency graph, shared contracts, and CI filters from source.
2. Inspect source, architecture, current commands and business invariants read-only before adapting this file. Use directly observed paths and behaviors, not stale examples or guesses.
3. For a new repository, document only established decisions and existing files. Mark future decisions as open. For an existing repository, preserve existing instructions and merge a reviewed proposal instead of overwriting them. Treat contradictions as questions, not defaults.
4. Replace this setup section with a short, verified map and actual check commands when ready. Keep optional documentation only when the code and project scope justify it. Do not edit application code while adapting the template.

## Stack-specific checks

- Use the closest applicable AGENTS guidance. Keep root policy small; put real directory-specific rules at the relevant subtree instead of repeating root rules.
- Trace an end-to-end flow across packages and identify the owner of shared contracts and generated outputs before modifying them.
- Run affected-package checks and at least one relevant boundary/contract check. Verify path filters do not skip transitive consumers.
- Separate coordinated code changes from release order. Record compatibility, persisted-data rollback limits, and ownership of each deployment.

## Documentation

- [Architecture](docs/ARCHITECTURE.md)
- [Testing](docs/TESTING.md)
- [Database](docs/DATABASE.md)
- [API and interfaces](docs/API.md)
- [Security](docs/SECURITY.md)
- [Deployment](docs/DEPLOYMENT.md)

Keep English documentation grounded in source and communicate validation limits explicitly.
