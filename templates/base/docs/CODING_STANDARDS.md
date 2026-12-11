# Coding standards

## Names, structure and dependencies

- Use the domain term a caller would recognize. A duration should carry its unit in the name or type. Give predicates names that read as conditions, such as `isExpired`.
- Keep the business decision in one place. Give the caller responsibility for orchestrating I/O and let a rule operate on explicit inputs where practical. Extract a helper when it names a real operation or keeps two callers consistent.
- Prefer a direct branch over flags whose combinations nobody can explain. For multi-step state changes, name the valid states and transitions. Comment the invariant or compatibility reason when code alone cannot convey it.
- Reuse the project's formatter, dependency manager and existing libraries. Before adding a dependency, check the runtime targets and whether an existing module already provides the needed behavior.

## Inputs, state and failures

- Validate external input before passing it into domain logic. Check shape, range and permitted values. Distinguish missing, empty, zero and false if they lead to different outcomes.
- Enforce access to protected resources at the point of use. Pass query values through the data adapter's parameter mechanism. Keep credentials in the configured secret source and exclude private input from logs.
- Give related writes a single consistency boundary. When an operation may be retried, define what the second attempt observes. Release files, connections, locks and workers on failure as well as success.
- Handle expected failures explicitly. Preserve causes for diagnostics, map them to a stable caller-facing result and log once at the layer responsible for the outcome. Surface a degraded state if a fallback returns partial information.
- Preserve public contracts, stored formats and defaults used by existing callers. Bound list reads and external calls according to the workload. Measure the affected path before adopting an optimization.

## Functions and module boundaries

- Make parameters communicate their purpose at the call site. If two adjacent booleans select different modes, use named options or distinct operations whose names describe the outcomes.
- Pass dependencies with side effects into the component that uses them. A calculation that only needs today's date can accept a date value. It does not need a clock service, database connection and configuration object.
- Keep parsing and persistence at the edges. Have domain code return a meaningful result that the HTTP handler, CLI or worker can translate for its own caller.
- Choose an abstraction after comparing its consumers. Two calculations that look alike but are governed by different policies may diverge independently. Share a policy only where the same authority owns its future changes.
- Name constants for a stable rule or a unit. Put environment-dependent limits in validated configuration. Keep straightforward local literals readable without a detour through a global constants file.

## Data representation and interface evolution

- Define units and rounding at the interface. For currency, use the project's exact representation and make rounding explicit at the agreed step. Test a value near the rounding boundary.
- Distinguish instants, elapsed durations and local calendar dates. Pass a zone when the rule depends on local midnight. Test the date as seen by the business user on each side of the boundary.
- For partial updates, record separate semantics for an omitted field, an explicit null and a supplied value. Read-modify-write code must preserve fields outside the requested change.
- Design paginated lists around a deterministic order. When multiple rows share a sort key, add a unique tie-breaker and carry it in the cursor. Document consistency during concurrent updates if clients depend on it.
- Identify the owner of serialized data before renaming a field or enum value. Read existing records and consider older readers, delayed events, imports and manually created fixtures. A source-code rename alone cannot migrate stored data.

## Concurrent writes, retries and migrations

- Enforce uniqueness where competing writers meet. A preflight existence check can improve feedback, but two callers may both pass it. Handle the resulting constraint or conditional-write failure as a domain outcome.
- Protect edits that must detect stale state with an atomic version check or the store's equivalent. On conflict, preserve the current record and return enough information for the caller's recovery path.
- Establish which failures may be retried and who owns the retry budget. Set a deadline and cap attempts across nested clients. After a timeout, check whether a side effect may already have completed.
- Separate changes that expand a schema from changes that remove an old representation. Deploy compatible readers and writers, backfill in restartable batches and verify completion before enforcing a new constraint or removing a field.
- If a durable write must trigger another system, choose a handoff that survives a crash between commit and delivery. Document how repeated delivery is recognized and how an operator can find unfinished work.

## Files, configuration and operational behavior

- When a cache exists, record who owns its key, permitted reuse, freshness requirement and invalidation event. Verify a cold read, a cached read and the first read after a write. For private results, include access scope in the key or avoid shared storage.

- Validate required configuration and mutually exclusive options at startup. Make precedence among arguments, environment and defaults observable without printing sensitive values.
- When replacing a complete file, write and validate a temporary file on the destination filesystem before replacing the original using supported filesystem semantics. Define behavior for an existing destination and a failed final write.
- Bound input size, output size and concurrent work separately. A helper that accepts a stream can still consume unbounded memory if its caller collects every result in a list.
- Define the difference between a process that has started and one ready to accept work. On shutdown, stop accepting new work first, allow owned work to finish within a bound, then release resources.
- Log an operation name, outcome, duration and correlation identifier where available. Keep unbounded values such as user IDs or request URLs out of metric labels. Choose a failure counter or queue-age metric that can reveal stuck work.

## Tests and change review

- Test public behavior at the lowest layer that can observe the failure. Use a real adapter or disposable store for uniqueness, rollback or isolation guarantees that an in-memory fake cannot prove.
- Make tests independent of run order, wall-clock sleeps and shared filenames. For concurrency, coordinate workers at a known point and observe completion under a timeout.
- Give golden files and snapshots a small, stable contract. Review the meaningful differences before updating expectations and assert critical values directly when the snapshot obscures the failure.
- For a dependency or runtime upgrade, inspect the lockfile delta, supported runtime and changed defaults. Run the same representative input before and after if parsing, serialization or sorting could change.
- Keep changes reviewable by separating mechanical churn from behavioral edits where practical. Document the operational consequence, compatibility window, checks run and remaining uncertainty for changes with real rollout risk.

| Change to review | Evidence to look for |
| --- | --- |
| A profile update accepts a nullable nickname | Three cases show that omission preserves it, null clears it, and a string replaces it. Read the record after each request. |
| A job times out after a successful write | Redeliver the same synthetic job. Observe the stored result and the number of user-visible side effects. |
| A new release requires an additional column | An old reader still works on the expanded schema, the backfill resumes and the new reader handles an incomplete batch. |

## Day-to-day review decisions

- Reduce nesting by handling preconditions at the boundary. Keep cleanup visible when an early return occurs after acquiring a resource.
- Keep collection transforms readable. If a compact expression hides mutation, exception behavior or several independent decisions, name the steps so failures and intermediate values can be inspected.
- Avoid work at import or module-load time that opens connections, reads private configuration or starts background jobs. Put ownership at the program entry point unless the public contract explicitly requires another lifecycle.
- Decide which caller owns formatting, persistence and transport conversion. A reusable domain function should not require a web request or print a message merely to compute a result.
- When retiring code, inspect callers outside the current build, including scheduled workers, public imports and historical data readers. Remove dead flags, imports and obsolete tests together once the compatibility window closes.

## Review and verification

Use the formatter and checks configured for the affected files. Test a user-visible success case and the failure or boundary most likely to regress. For example, a timed-out job that may already have persisted a result needs a retry test against the stored state. Keep fixtures isolated and control time when asserting expiry. Record the actual command, scope and outcome.
