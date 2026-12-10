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

## Checks

Run the configured formatter, linter, type checker and affected tests using the supported interpreter and environment. Use temporary paths and deterministic fixtures. For a CLI or packaging change, exercise the installed entry point from outside the checkout and assert observable output, errors and exit status.
