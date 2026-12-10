# Project instructions: Machine learning / AI

This is an unadapted template, not a statement of repository facts. Follow the user's scope and existing project instructions; ask before resolving conflicting business rules or broadening write access.

## First application

1. Find data preparation, split assignment, training, evaluation, serving, and artifact-loading entry points. Check whether this is model training, an AI application, or both.
2. Inspect source, architecture, current commands and business invariants read-only before adapting this file. Use directly observed paths and behaviors, not stale examples or guesses.
3. For a new repository, document only established decisions and existing files. Mark future decisions as open. For an existing repository, preserve existing instructions and merge a reviewed proposal instead of overwriting them. Treat contradictions as questions, not defaults.
4. Replace this setup section with a short, verified map and actual check commands when ready. Keep optional documentation only when the code and project scope justify it. Do not edit application code while adapting the template.

## Stack-specific checks

- Trace one input from its consent/licensing and provenance record to preprocessing, split, artifact generation and inference. Do not download data or weights or send data to a provider without approval.
- Verify split isolation using the correct grouping unit and keep final evaluation data out of training, model selection, and threshold tuning.
- Treat unrun benchmarks as unverified. Document model/data versions, seeds where meaningful, thresholds, metrics and limitations; check evaluation and serving preprocessing parity.
- Use synthetic or approved non-sensitive fixtures for tests; never imply clinical or safety-critical reliability from a prototype benchmark.

## Documentation

- [Architecture](docs/ARCHITECTURE.md)
- [Testing](docs/TESTING.md)
- [Security](docs/SECURITY.md)
- [Deployment](docs/DEPLOYMENT.md)

Keep English documentation grounded in source and communicate validation limits explicitly.
