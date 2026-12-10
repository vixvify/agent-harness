# Architecture

*Template for project adoption.* Keep a map of one production path a contributor can follow from entry point to result. Anchor each step to a repository-relative file and symbol. Identify where state changes, who owns the invariant and how a failure reaches the caller.

## Following middleware order

Locate where the app is constructed and where the listener starts. Expand mounted routers into their full route prefixes. Record the order of parsing, session/authentication, handler, response and error middleware for one route.

Trace a handler rejection using the installed Express major version and any async wrapper. Identify who sends the response and who releases request-scoped resources.

## Trace to keep

Replace this guidance with a project entry using `entry point → boundary → state owner → visible result`. Cite a file and symbol or an observed local check for each material claim. Link the test that traverses this path. Mark a design decision as proposed until its implementation or accepted decision record exists.
