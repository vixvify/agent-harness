# Deployment

*Template for project adoption.* Trace the checked-in release definition from build input to runtime entry point. Record the artifact identity, environment key names, dependency ordering, readiness signal and owner of rollback. Label stages that live outside the repository as unverified.

## Bootstrapping the built application

Read the build target, start script and container or CI definition to identify the executable output. Check the runtime's module format, alias resolution, configuration validation and any migration job ordering.

Locate shutdown handling for listeners, workers and database connections. Record which readiness check distinguishes a started process from one ready to serve traffic.

## Release record to keep

Replace this guidance with a project entry using `artifact and build source → runtime configuration → readiness observation → recovery action`. Cite a file and symbol or an observed local check for each material claim. Record a local build or smoke check separately from a deployed result. Document what requires operator access and whether persistent state remains compatible after reverting the artifact.
