# Architecture

*Template for project adoption.* Keep a map of one production path a contributor can follow from entry point to result. Anchor each step to a repository-relative file and symbol. Identify where state changes, who owns the invariant and how a failure reaches the caller.

## Mapping owners across packages

Resolve workspaces from manifests, then identify deployable applications, internal libraries, generated clients and schema owners. Trace a browser action through the client, service, write and subsequent read. Cite one source for each cross-package edge.

Mark runtime edges that the package manager cannot see, such as a worker consuming events. Identify which team or package owns compatibility at that boundary.

## Trace to keep

Replace this guidance with a project entry using `entry point → boundary → state owner → visible result`. Cite a file and symbol or an observed local check for each material claim. Link the test that traverses this path. Mark a design decision as proposed until its implementation or accepted decision record exists.
