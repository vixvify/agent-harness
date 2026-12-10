# Project instructions: Language-agnostic

This is an unadapted template, not a statement of repository facts. Follow the user's scope and existing project instructions; ask before resolving conflicting business rules or broadening write access.

## First application

1. Find manifest/build files, executable entry points, tests, and CI definitions; do not infer a stack from folder names.
2. Inspect source, architecture, current commands and business invariants read-only before adapting this file. Use directly observed paths and behaviors, not stale examples or guesses.
3. For a new repository, document only established decisions and existing files. Mark future decisions as open. For an existing repository, preserve existing instructions and merge a reviewed proposal instead of overwriting them. Treat contradictions as questions, not defaults.
4. Replace this setup section with a short, verified map and actual check commands when ready. Keep optional documentation only when the code and project scope justify it. Do not edit application code while adapting the template.

## Stack-specific checks

- Name the real owners of domain invariants and check callers before changing a public contract.
- Use the build and test entry points already wired in the project. Do not initialize frameworks or install tooling to make the template look complete.

## Documentation

- [Architecture](docs/ARCHITECTURE.md)
- [Testing](docs/TESTING.md)
- [Security](docs/SECURITY.md)

Keep English documentation grounded in source and communicate validation limits explicitly.
