# NestJS coding standards

## Types and module ownership

- In TypeScript code, do not introduce explicit `any` or casts through `any`. Model provider contracts, command results and event shapes explicitly. Give untrusted input type `unknown` until validated. Keep a validated request DTO distinct from a persistence entity when their fields or permissions differ.
- A controller adapts transport input and output. A service owns the business decision. A repository owns the query. Name providers for the capability they supply and export only the tokens that another module consumes.
- Prefer constructor injection with dependencies visible at the call site. Keep request data out of shared provider fields. Before introducing a circular dependency workaround, identify which module should own the shared operation.

## Request, data and failure handling

- Validate the request at the configured pipe or adapter. Check what the running app transforms and rejects. A TypeScript annotation on a DTO property alone cannot validate a network request.
- Use guards for the configured entry-point policy and enforce record ownership where the resource is loaded or changed. Cover non-HTTP callers, including workers invoking the same service.
- Keep writes that enforce one invariant in the same transaction. Pass the transaction-aware repository or manager to every participant. For a queued side effect, record what happens if the database commits and delivery fails.
- Await operations the response depends on. Map expected domain failures through the project's exception/filter conventions. Preserve causes in internal diagnostics and expose only the agreed error shape. Configuration is read and validated at startup, with secret values excluded from logs.
- Use bounded queries and explicit ordering for paginated endpoints. Serialize only the fields in the response contract.

## Checks

Run the service package's configured formatter, lint, typecheck and affected suites. For TypeScript, check both implicit and explicit `any` in the compiler and linter configuration. Pair a service test for the rule with an HTTP or job-level test when wiring changes. For example, verify that invalid input is rejected before persistence through the same global pipes used at bootstrap.
