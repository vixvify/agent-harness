# Project instructions: Express.js

This is an unadapted template, not a statement of repository facts. Follow the user's scope and existing project instructions; ask before resolving conflicting business rules or broadening write access.

## First application

1. Verify the Express major version, package module format, bootstrap entry, route registration order, and middleware/error handling.
2. Inspect source, architecture, current commands and business invariants read-only before adapting this file. Use directly observed paths and behaviors, not stale examples or guesses.
3. For a new repository, document only established decisions and existing files. Mark future decisions as open. For an existing repository, preserve existing instructions and merge a reviewed proposal instead of overwriting them. Treat contradictions as questions, not defaults.
4. Replace this setup section with a short, verified map and actual check commands when ready. Keep optional documentation only when the code and project scope justify it. Do not edit application code while adapting the template.

## Stack-specific checks

- Use the project's existing CommonJS or ESM convention end to end. In Node-native ESM, respect the actual relative import specifier rules.
- Check middleware order and keep one response path per request. Decide async error handling based on the installed Express major version and existing wrapper.
- When needed for testing, separate a reusable app from the listener; reuse the project's actual session store strategy, and verify logged-in behavior through the same test client.

## Documentation

- [Architecture](docs/ARCHITECTURE.md)
- [Testing](docs/TESTING.md)
- [Database](docs/DATABASE.md)
- [API and interfaces](docs/API.md)
- [Security](docs/SECURITY.md)

Keep English documentation grounded in source and communicate validation limits explicitly.
