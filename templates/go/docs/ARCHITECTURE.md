# Architecture

*Template for project adoption.* Keep a map of one production path a contributor can follow from entry point to result. Anchor each step to a repository-relative file and symbol. Identify where state changes, who owns the invariant and how a failure reaches the caller.

## Following package and cancellation boundaries

Start at a main package or exported package API. Trace construction, handler or worker, domain operation and storage call. Identify who creates a context, which blocking calls receive it and where cleanup is deferred.

For each long-lived goroutine in the selected flow, record its owner, exit condition and who waits for completion. Trace cancellation through a local test or existing shutdown path.

## Trace to keep

Replace this guidance with a project entry using `entry point → boundary → state owner → visible result`. Cite a file and symbol or an observed local check for each material claim. Link the test that traverses this path. Mark a design decision as proposed until its implementation or accepted decision record exists.
