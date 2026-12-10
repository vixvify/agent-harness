# Architecture

*Template for project adoption.* Keep a map of one production path a contributor can follow from entry point to result. Anchor each step to a repository-relative file and symbol. Identify where state changes, who owns the invariant and how a failure reaches the caller.

## Finding the working path

Start from the command or service invoked by the build or launch configuration. Follow one action through its collaborators to the result that another component consumes. For a write, note when the result becomes durable and how the caller learns it failed.

If a command schedules work, distinguish the successful enqueue from completion of the job. Identify which event, record or exit status actually signals completion.

## Trace to keep

Replace this guidance with a project entry using `entry point → boundary → state owner → visible result`. Cite a file and symbol or an observed local check for each material claim. Link the test that traverses this path. Mark a design decision as proposed until its implementation or accepted decision record exists.
