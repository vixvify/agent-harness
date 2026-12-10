# Deployment

*Template for project adoption.* Trace the checked-in release definition from build input to runtime entry point. Record the artifact identity, environment key names, dependency ordering, readiness signal and owner of rollback. Label stages that live outside the repository as unverified.

## Verifying the distributable

Identify the build backend, supported interpreter range and output type from project files and CI. Record how a wheel, image or source distribution reaches the runtime, and which dependency groups are installed.

In an isolated environment, check the packaged entry point from outside the source tree when an artifact is available. Look for missing data files, extras and runtime configuration needed for startup.

## Release record to keep

Replace this guidance with a project entry using `artifact and build source → runtime configuration → readiness observation → recovery action`. Cite a file and symbol or an observed local check for each material claim. Record a local build or smoke check separately from a deployed result. Document what requires operator access and whether persistent state remains compatible after reverting the artifact.
