# Project instructions: Go

This is an unadapted template, not a statement of repository facts. Follow the user's scope and existing project instructions; ask before resolving conflicting business rules or broadening write access.

## First application

1. Inspect go.mod, actual binaries, packages, build tags and CI; verify the framework, if any, instead of assuming one.
2. Inspect source, architecture, current commands and business invariants read-only before adapting this file. Use directly observed paths and behaviors, not stale examples or guesses.
3. For a new repository, document only established decisions and existing files. Mark future decisions as open. For an existing repository, preserve existing instructions and merge a reviewed proposal instead of overwriting them. Treat contradictions as questions, not defaults.
4. Replace this setup section with a short, verified map and actual check commands when ready. Keep optional documentation only when the code and project scope justify it. Do not edit application code while adapting the template.

## Stack-specific checks

- Carry context through blocking work and assign ownership of goroutine shutdown, cancellation, and channel closing.
- Keep transaction ownership at the operation that enforces the invariant. Use integration tests when consistency depends on database behavior rather than mocks.
- Use project-native test/build commands; consider race checks where toolchain and platform support them, and record the exact package scope.

## Documentation

- [Architecture](docs/ARCHITECTURE.md)
- [Testing](docs/TESTING.md)
- [Database](docs/DATABASE.md)
- [API and interfaces](docs/API.md)
- [Deployment](docs/DEPLOYMENT.md)

Keep English documentation grounded in source and communicate validation limits explicitly.
