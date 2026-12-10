# Project instructions: Next.js

This is an unadapted template, not a statement of repository facts. Follow the user's scope and existing project instructions; ask before resolving conflicting business rules or broadening write access.

## First application

1. Read the package manifest, lockfile, Next config, router roots, and CI workflow. Identify the installed Next.js version and actual routing style before using framework features.
2. Inspect source, architecture, current commands and business invariants read-only before adapting this file. Use directly observed paths and behaviors, not stale examples or guesses.
3. For a new repository, document only established decisions and existing files. Mark future decisions as open. For an existing repository, preserve existing instructions and merge a reviewed proposal instead of overwriting them. Treat contradictions as questions, not defaults.
4. Replace this setup section with a short, verified map and actual check commands when ready. Keep optional documentation only when the code and project scope justify it. Do not edit application code while adapting the template.

## Stack-specific checks

- Map a representative route from the browser to its data owner. Identify the Server/Client Component boundary and keep server credentials and data access server-side.
- Check the route's rendering and freshness requirements before changing caching, revalidation, or streaming. Verify the observed behavior against the installed Next.js version.
- Use existing route and UI test entry points; check loading, empty, error, and auth states for changed flows.

## Documentation

- [Architecture](docs/ARCHITECTURE.md)
- [Testing](docs/TESTING.md)
- [API and interfaces](docs/API.md)
- [Security](docs/SECURITY.md)
- [Deployment](docs/DEPLOYMENT.md)

Keep English documentation grounded in source and communicate validation limits explicitly.
