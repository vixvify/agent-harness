# Architecture

*Template for project adoption.* Keep a map of one production path a contributor can follow from entry point to result. Anchor each step to a repository-relative file and symbol. Identify where state changes, who owns the invariant and how a failure reaches the caller.

## Resolving an injected dependency

Start at the bootstrap function and root module. Follow a controller method into its injected provider, token binding and persistence adapter. Identify module imports/exports and the scope of the provider instance when it owns state.

Locate global pipes, guards, interceptors and filters registered during bootstrap. Record where one accepted request and one rejected request stop in that chain.

## Trace to keep

Replace this guidance with a project entry using `entry point → boundary → state owner → visible result`. Cite a file and symbol or an observed local check for each material claim. Link the test that traverses this path. Mark a design decision as proposed until its implementation or accepted decision record exists.
