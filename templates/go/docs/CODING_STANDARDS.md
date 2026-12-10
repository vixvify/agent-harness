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

## Type semantics and API design

- Make the zero value usable where practical. If construction is required, expose a constructor that establishes the invariant and document what callers own and must close.
- Choose value or pointer receivers according to mutation, size and identity. Keep types containing mutexes or other noncopyable state behind stable pointers after use.
- Understand slice and map ownership at package boundaries. A slice shares its backing array. Copy when retaining a caller-owned buffer or exposing internal state would permit later mutation.
- Return a genuine nil error on success. A typed nil pointer boxed inside an error interface still compares unequal to nil. Test both success and failure through the declared interface when adapting error types.
- Use the comma-ok form for map lookup or type assertions when absence is a valid outcome. Preserve the distinction between an absent entry and a present zero value.
- Keep generics proportional to the shared operation. Prefer a narrow constraint representing the operations the implementation needs and keep concrete domain rules at the owning type.

## HTTP, storage and external calls

- Reuse configured HTTP clients/transports where appropriate and bound outbound request lifetimes. Close response bodies on all successful acquisitions. Check HTTP status before accepting a decoded body.
- Bound request body size before decoding. If the interface accepts one JSON document, reject trailing values according to the contract. Document how unknown fields and missing versus zero values are handled.
- Represent time and durations explicitly at boundaries. Serialize under the published time-zone and precision convention. Use an injected clock or explicit timestamp for rules such as expiry.
- After a `database/sql` iteration, inspect `rows.Err()` as well as individual scan results. Use deterministic ordering and bounded page sizes. Cover a multi-row result and a scan/iteration failure where material.
- Begin a transaction with the operation's context, call its `Tx` methods, and check the commit result. Treat commit failure as a failed or uncertain result according to the storage contract. [Go transactions](https://go.dev/doc/database/execute-transactions)
- Distinguish no matching record from a query failure. Translate errors at the owning boundary and avoid promising driver-specific error types unless they are intentionally part of the public API.

## Goroutines, backpressure and lifetime

- In a producer/consumer pipeline, ensure blocked sends and receives can stop when the consumer exits. A canceled context alone cannot release a send that never checks it.
- Register workers with their wait mechanism before waiting can complete. Close shared result channels only after all senders have finished. Use ownership or synchronization to guarantee a single close.
- Bound concurrency by the external resource as well as CPU. A goroutine per item can exhaust database connections even when each goroutine does little work. Check queueing and cancellation under saturation.
- Keep shared maps synchronized or confine them to one goroutine. When returning cached state, clarify whether callers may mutate the result after the lock is released.
- In long-running loops, close or release per-iteration resources before acquiring the next one. A defer scoped to the outer function can retain resources until the entire batch returns.
- Surface worker errors to the operation owner. Decide whether one failure cancels siblings, permits partial results or is recoverable. Document what result is safe for the caller to consume.

## Build, verification and operations

- Keep library code free of process termination. Return an error to the executable so cleanup, status mapping and structured logging happen at the correct boundary.
- Keep module dependencies, build tags and generated files reproducible with the repository toolchain. For generated sources, change the input, regenerate and inspect the resulting public API.
- Use cleanup tied to the test lifecycle for servers, temp data and clients. Avoid parallel tests that mutate shared environment variables or global registries.
- Test concurrent behavior with channels or barriers that express the ordering being verified. Use timeouts as failure bounds. A sleep that usually hides a race gives weak evidence.
- Benchmark the operation with representative input sizes and allocation measurements when performance matters. Separate setup, fixture creation and network waits from the measured code.
- Record runtime health using bounded labels and useful failure categories. For shutdown work, verify a server stops accepting new work and existing requests either finish or observe the documented cancellation.

| Change to review | Acceptance evidence |
| --- | --- |
| A worker exits after the first downstream error | A blocked producer observes cancellation, workers return, and the result channel reaches its documented terminal state. |
| An adapter caches a byte slice supplied by a caller | Mutate the original buffer after insertion and check that the documented ownership contract holds. |
| A lookup starts wrapping database errors | Existing callers can still distinguish missing records from timeouts using the supported error contract. |

## Readable implementation choices

- Keep the normal path visible by returning early on errors. Use a small helper when it names an operation and gives resource acquisition and cleanup a clear scope.
- Name interfaces for the behavior their consumers need. Add a new interface when it narrows a boundary or supports a real alternative. Repeating every method of a concrete implementation increases the maintenance surface.
- Prefer explicit parameters to context values for business inputs. Use context values for request-scoped metadata that follows call chains and use collision-resistant keys for package-owned values.
- Prefer standard encoders, readers and writers for their documented semantics. Use a narrow streaming interface where a function performs sequential I/O so tests can supply small in-memory inputs.
- Write package and symbol documentation for observable ownership, errors and concurrency guarantees. Include examples when the safe order to construct, use and close a resource is easy to miss.

## Checks

Format changed Go files with the project's Go formatter. Run tests for the affected packages with the same module, tags and flags used by CI. Use table-driven cases for meaningful input variations. Verify goroutine shutdown with signals and bounded waits. Run the race detector for shared-state changes on a supported target, and database integration tests when the invariant depends on the engine.
