# Deployment

*Template for project adoption.* Trace the checked-in release definition from build input to runtime entry point. Record the artifact identity, environment key names, dependency ordering, readiness signal and owner of rollback. Label stages that live outside the repository as unverified.

## Ordering independently deployed packages

Identify which packages produce artifacts and how CI chooses them. Derive required release order from consumer compatibility, schema migrations and generated clients. Record which packages can deploy independently.

For a coordinated schema change, describe the observation that permits each next step and which old artifact can still run after the migration. Distinguish code rollback from recovery of persisted data.

## Release record to keep

Replace this guidance with a project entry using `artifact and build source → runtime configuration → readiness observation → recovery action`. Cite a file and symbol or an observed local check for each material claim. Record a local build or smoke check separately from a deployed result. Document what requires operator access and whether persistent state remains compatible after reverting the artifact.
