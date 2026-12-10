# Architecture

*Template for project adoption.* Keep a map of one production path a contributor can follow from entry point to result. Anchor each step to a repository-relative file and symbol. Identify where state changes, who owns the invariant and how a failure reaches the caller.

## Following rendering and data ownership

Identify the installed Next.js version and whether the route lives in App Router, Pages Router or both. Trace the page or handler, its data source and the component that introduces browser-only behavior. Mark which values cross into the client bundle or serialized response.

For a mutation, follow the next read through server and client caches. Record the route's intended freshness and the specific configuration or invalidation call that implements it.

## Trace to keep

Replace this guidance with a project entry using `entry point → boundary → state owner → visible result`. Cite a file and symbol or an observed local check for each material claim. Link the test that traverses this path. Mark a design decision as proposed until its implementation or accepted decision record exists.
