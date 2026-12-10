# Go coding standards

## Packages, names and contracts

- Name packages for a cohesive capability. Avoid packages that only group unrelated helpers. Export the smallest surface consumers need. Describe non-obvious contracts on exported symbols, including zero-value usability or resource ownership.
- Prefer concrete types until a consumer needs an interface. Define small interfaces at the consuming boundary. Use typed domain values for IDs, units and states when mixing them would produce a valid-looking error.
- Use `any` when a contract genuinely accepts arbitrary values, such as a generic constraint. Decode known external shapes into typed structs and validate semantics at the boundary. Do not use unchecked type assertions to pass data between layers.

## Errors, concurrency and persistence

- Return errors for expected runtime failures. Add operation context where it helps diagnose the problem. Wrap an error when callers should be able to inspect it with `errors.Is` or `errors.As`. Handle or return an error where its outcome can be decided.
- Pass the caller's `context.Context` through blocking work and honor cancellation. Release derived contexts. Give each goroutine an owner, an exit signal and a way to observe completion. Keep parallelism bounded to the workload.
- Document who may send on or close a channel. Protect shared mutable state with a clear synchronization strategy. Avoid holding a lock while performing an unrelated network call or invoking unknown caller code.
- Acquire resources and arrange cleanup together. Check iteration and finalization errors where they affect the result. For database changes, use the transaction handle for every participating operation and expose success only after commit succeeds.
- Preserve ordering promises and the wire distinction between an empty collection and a missing value where clients rely on it. Keep sensitive values out of wrapped messages or logs.

## Checks

Format changed Go files with the project's Go formatter. Run tests for the affected packages with the same module, tags and flags used by CI. Use table-driven cases for meaningful input variations. Verify goroutine shutdown with signals and bounded waits. Run the race detector for shared-state changes on a supported target, and database integration tests when the invariant depends on the engine.
