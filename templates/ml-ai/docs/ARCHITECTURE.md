# Architecture

*Template for project adoption.* Keep a map of one production path a contributor can follow from entry point to result. Anchor each step to a repository-relative file and symbol. Identify where state changes, who owns the invariant and how a failure reaches the caller.

## Separating offline and online paths

Trace approved data provenance, split membership, fit-time transforms, training, artifact registration and evaluation. Trace inference separately from incoming input through the deployed preprocessor and model or provider adapter. For an AI app without training, start at the request and its retrieval or prompt inputs.

Identify the versioned pair that must travel together, such as label map and checkpoint. Record where parity is checked using a synthetic input and which components remain external.

## Trace to keep

Replace this guidance with a project entry using `entry point → boundary → state owner → visible result`. Cite a file and symbol or an observed local check for each material claim. Link the test that traverses this path. Mark a design decision as proposed until its implementation or accepted decision record exists.
