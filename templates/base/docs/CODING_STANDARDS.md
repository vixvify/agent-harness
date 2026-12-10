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

## Review and verification

Use the formatter and checks configured for the affected files. Test a user-visible success case and the failure or boundary most likely to regress. For example, a timed-out job that may already have persisted a result needs a retry test against the stored state. Keep fixtures isolated and control time when asserting expiry. Record the actual command, scope and outcome.
