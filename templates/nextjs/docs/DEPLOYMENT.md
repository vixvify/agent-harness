# Deployment

*Template for project adoption.* Trace the checked-in release definition from build input to runtime entry point. Record the artifact identity, environment key names, dependency ordering, readiness signal and owner of rollback. Label stages that live outside the repository as unverified.

## Build-time and runtime inputs

Inspect the actual adapter, runtime and build script, then identify which environment keys must exist during build and which are read per request. Cite how routes are served and where invalidation is handled on this host.

Use the production build path when checking route generation or serialization. Record the readiness signal and what happens to cached output after a rollback if the hosting setup documents it.

## Release record to keep

Replace this guidance with a project entry using `artifact and build source → runtime configuration → readiness observation → recovery action`. Cite a file and symbol or an observed local check for each material claim. Record a local build or smoke check separately from a deployed result. Document what requires operator access and whether persistent state remains compatible after reverting the artifact.
