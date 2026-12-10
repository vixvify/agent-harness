# Architecture

*Template for project adoption.* Keep a map of one production path a contributor can follow from entry point to result. Anchor each step to a repository-relative file and symbol. Identify where state changes, who owns the invariant and how a failure reaches the caller.

## Tracing an installed entry point

Read packaging metadata, the lock or constraints file and runtime invocation. Follow a console script, module or service through imports into the domain logic. Mark where configuration is read and when clients are constructed.

Compare running from the checkout with invoking the installed package. A root-relative import or data path can succeed in the former and fail in the latter.

## Trace to keep

Replace this guidance with a project entry using `entry point → boundary → state owner → visible result`. Cite a file and symbol or an observed local check for each material claim. Link the test that traverses this path. Mark a design decision as proposed until its implementation or accepted decision record exists.
