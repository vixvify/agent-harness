# Deployment

*Template for project adoption.* Trace the checked-in release definition from build input to runtime entry point. Record the artifact identity, environment key names, dependency ordering, readiness signal and owner of rollback. Label stages that live outside the repository as unverified.

## Releasing compatible inference assets

Trace the model or provider version, preprocessing, tokenizer or feature schema, label map and decision threshold used by the serving loader. Record artifact identity, supported hardware, resource bounds and fallback behavior.

Use a synthetic input to document expected input and output shapes at readiness. Identify the previous compatible set of artifacts needed to roll back a prediction change.

## Release record to keep

Replace this guidance with a project entry using `artifact and build source → runtime configuration → readiness observation → recovery action`. Cite a file and symbol or an observed local check for each material claim. Record a local build or smoke check separately from a deployed result. Document what requires operator access and whether persistent state remains compatible after reverting the artifact.
