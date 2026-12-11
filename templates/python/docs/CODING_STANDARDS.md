# Python coding standards

## Interfaces and module structure

- Use descriptive names and the existing formatter and import conventions. Keep parsing, file or network I/O, and business rules separable. Let the CLI or service entry point construct clients and load configuration so importing a library stays predictable.
- Annotate public interfaces and complex data shapes using syntax supported by the project's minimum Python version. Prefer a specific type, protocol or typed mapping over `Any` when a contract is known. For arbitrary inputs, use `object` and narrow it. A type hint alone does not validate input.
- A function's arguments and return type should express ownership. Avoid mutable default containers and shared per-request state. Use per-instance factories for mutable dataclass fields. Distinguish `None` from valid false, zero and empty values.
- Keep package boundaries stable. Access packaged resources through the packaging mechanism and resolve paths from the intended base. A library should work from the caller's directory.

## Errors, I/O and data

- Catch the specific exception you can handle. Preserve the underlying cause when translating between library, domain and CLI errors. Let the CLI choose exit status and output stream. Include operation context in logs and omit secrets and private payloads.
- Use context managers for resources that require cleanup. Set timeouts for external calls. In async paths, avoid blocking the event loop, propagate cancellation, and await or explicitly own background tasks.
- Parse external records into validated domain values before using them. Parameterize database values, own the transaction at the operation boundary, and make data transformations explicit about missing values, units and time zones.
- Use the existing environment and dependency lock workflow. Keep optional dependencies isolated to the feature or extra that requires them.

## Values, function signatures and typing

- Use keyword-only arguments where adjacent options of the same type are easy to swap. Keep return shapes predictable and represent distinct outcomes explicitly when callers need to make a decision.
- When `None` is a valid supplied value, use an explicit sentinel or presence-aware input model for “argument omitted.” Avoid truthiness defaults that accidentally replace a valid empty list or zero.
- Match annotations to actual consumption. Accept an iterable when one pass suffices and require a sequence when the implementation indexes or revisits items. A generator may be exhausted by an earlier validation pass.
- Choose a dataclass, typed mapping or validated model according to construction, serialization and runtime validation needs. Converting an arbitrary mapping with a type cast leaves its contents unchanged.
- Use exact decimal or integer units for money according to the contract, including an explicit rounding policy. Keep aware timestamps and local calendar dates distinct, and test conversions at the domain boundary.
- Scope type-checker suppressions to the exact diagnostic when a dependency lacks types. Keep the reason near the adapter and prevent unchecked values from spreading into the rest of the package.

## Parsing, files and public behavior

- Specify encoding, newline policy and error handling for portable text formats. Handle binary data as bytes until the decoding boundary. Avoid dependence on the workstation's default locale.
- For CSV or record imports, decide how to handle unexpected columns, malformed rows, duplicate keys and partial success. Include row identifiers in diagnostics where safe and omit sensitive cell contents.
- Resolve user-selected paths against the documented working or configuration directory. Use a temporary directory per run and close file handles before replacement or deletion on platforms that require it.
- Stream large inputs or process bounded chunks. Use a streaming output API when the result can exceed memory. Test an iterator that yields incrementally so an accidental eager conversion becomes visible.
- When replacing an artifact, finish and validate the temporary output before publishing it on the destination filesystem. Preserve the prior artifact if a write or serialization step fails.
- Define CLI stdout, stderr and exit codes as a public contract where scripts consume them. Keep machine-readable output separate from progress messages and test the failure exit path in a subprocess.

## Async work, database state and failures

- Use a task group or the supported equivalent for related async work with a shared lifetime. Retain ownership of detached tasks and surface exceptions. Propagate cancellation after cleanup. [Python task cancellation](https://docs.python.org/3/library/asyncio-task.html)
- Set both concurrency and queue bounds for fan-out. Select async I/O, a thread or a process according to the blocking operation and runtime. Measure memory as well as throughput for batch jobs.
- Choose a transaction scope that matches the invariant. Roll back on a failed write and avoid sharing a session or cursor across concurrent tasks unless its driver documents that use.
- Restrict retries to classified transient failures. Cap attempts and elapsed time. For an external write, record whether a timeout can occur after commit before enabling retries.
- Preserve a useful error chain with `raise ... from ...` when mapping exceptions. A broad exception handler belongs at a boundary that can report, clean up or deliberately convert the outcome.
- Use stable structured logging fields and deferred formatting where supported. Keep raw records, connection strings and credentials out of exception messages that may reach logs.

## Runtime, package and test isolation

- Profile the affected entry point using representative input sizes before optimizing. Record throughput and peak memory for a batch job or latency percentiles for a service. If memoization is justified, bound its size and lifetime, include caller scope in private data keys, and test invalidation after an input or configuration change.

- Declare runtime dependencies in the appropriate package metadata. Keep optional integrations behind their documented extras. Add new syntax only if all supported interpreter versions can parse the module.
- Validate configuration at the entry point and pass the resolved settings explicitly. Test configuration precedence and missing keys with isolated environment fixtures.
- Check that wheel or distribution contents include required resources and entry points. Build and import from outside the repository when changing discovery or packaging metadata.
- Patch the dependency at the boundary used by the unit under test. Use a real adapter for behavior such as SQL constraints, file encoding or CLI argument parsing that a mock would implement differently.
- Parameterize meaningful behavior classes. Include absent, empty, malformed and boundary-sized values when their semantics differ. Use explicit tolerances for approximate numerical comparisons.
- Keep notebooks and scripts import-safe if production code imports them. Put reusable behavior into the package and verify it through the supported module or script entry point.

| Change to review | Acceptance evidence |
| --- | --- |
| An importer processes records as a generator | A one-shot iterable works, malformed rows produce the documented outcome, and a late failure preserves or reports prior progress. |
| A batch request is canceled midway | Tasks finish cleanup, sessions close, cancellation reaches the caller and no unowned work persists. |
| A library gains a CLI alias | The built distribution installs the alias in a clean environment and emits parseable output from outside the source tree. |

## Maintainable implementation choices

- Keep decorators transparent to introspection and preserve the wrapped signature or metadata where framework registration, CLI help or tooling relies on it.
- Use comprehensions for straightforward mappings and filters. Move parsing, error handling or multiple side effects into a named loop when readers need to see their order.
- Make dependency lifetimes explicit. An argument default evaluated during module import can retain a stale timestamp or a shared client. Choose construction time according to the contract.
- Avoid hidden global settings in helpers used by libraries and tests. Pass the small subset of resolved configuration the function needs and cover the default only at its owner.
- When two functions share code, compare their exception behavior and input semantics before factoring. A helper used for both interactive validation and batch imports may need different failure policies.

## Checks

Run the configured formatter, linter, type checker and affected tests using the supported interpreter and environment. Use temporary paths and deterministic fixtures. For a CLI or packaging change, exercise the installed entry point from outside the checkout and assert observable output, errors and exit status.
