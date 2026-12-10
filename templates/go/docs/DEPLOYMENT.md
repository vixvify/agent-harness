# Deployment

*Template for project adoption.* Trace the checked-in release definition from build input to runtime entry point. Record the artifact identity, environment key names, dependency ordering, readiness signal and owner of rollback. Label stages that live outside the repository as unverified.

## Identifying the binary

Read module or workspace configuration, CI build flags, target package, build tags and any CGO or platform dependencies. Record the actual binary and runtime files copied into the release artifact.

Check startup configuration and termination handling. For a worker, explain how shutdown stops new work and handles in-flight tasks before a previous binary can resume.

## Release record to keep

Replace this guidance with a project entry using `artifact and build source → runtime configuration → readiness observation → recovery action`. Cite a file and symbol or an observed local check for each material claim. Record a local build or smoke check separately from a deployed result. Document what requires operator access and whether persistent state remains compatible after reverting the artifact.
