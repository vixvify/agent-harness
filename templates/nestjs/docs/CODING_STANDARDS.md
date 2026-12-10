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

## DTOs, transformations and serialization

- Resolve route prefixes and versioning from bootstrap before changing a decorated method. Preserve the effective method, path, status and envelope consumed by older clients.
- Use a runtime DTO class or the project's schema adapter where validation depends on runtime metadata. Keep interfaces for compile-time contracts. Check the effective transformation and whitelist settings. [Nest validation](https://docs.nestjs.com/techniques/validation)
- Validate nested objects and collection elements as well as the outer container. Cap list sizes and ensure pagination limits are bounded after coercion. Reject a nonnumeric page size according to the API contract.
- For an update DTO, specify whether omitted, null and empty values are permitted per field. Map writable properties explicitly into a command. Prevent client input from replacing server-owned actor, tenant or audit fields.
- Document which layer converts date strings, numeric identifiers and boolean query values. Cover values such as the string `"false"` through a real HTTP test so generic truthiness cannot silently change meaning.
- Define response DTOs or projections for public APIs. Verify what the active serializer actually emits for nested data, dates and optional properties. An annotation alone does not exclude a sensitive entity field.

## Module dependencies and application lifecycle

- Keep domain rules callable by HTTP, jobs and command-line handlers without manufacturing a web request. Pass the authenticated actor and command data explicitly to the application operation.
- Scope custom provider tokens to their contract. Import the module that exports the provider rather than registering a second instance to repair injection errors. Duplicated stateful providers can create extra pools or divergent caches.
- Check provider lifetimes when injecting request-scoped dependencies into widely used providers. Keep tenant/user data per call and validate that two concurrent requests cannot share mutable state.
- Keep heavy external initialization in a lifecycle step with timeouts and observable failure. Close owned clients and stop accepting jobs during shutdown. A readiness check should reflect dependencies required to serve the documented operation.
- Centralize bootstrap settings shared by runtime and end-to-end tests. Global validation, serialization and exception filters affect the public contract even if a controller returns the expected value in a unit test.

## Database commands and queued work

- Put the transaction at the operation enforcing the invariant. Check that helpers do not escape to a globally injected repository midway through it. Simulate failure after the first write in a disposable database.
- Make conflict detection atomic. For concurrent updates use a version precondition or the database mechanism appropriate for the invariant. Map a conflict to the documented domain result.
- Load only relations the response needs. Inspect query count for a multi-row page and use stable ordering with a unique tie-breaker where the contract offers pagination.
- Give durable jobs a versioned payload, stable operation identity and explicit outcome. Verify that a retry after the side effect but before acknowledgment does not repeat the visible action.
- Classify validation failures, dependency outages and permanent domain failures before deciding a retry policy. Cap retries and record how exhausted jobs are identified and inspected without logging payloads.
- Keep application schema changes compatible with running workers and old producers. Run data backfills in resumable batches and check for remaining old records before enforcing new constraints.

## Access, diagnostics and tests

- Reuse the authority for a business permission across controllers, workers and scheduled jobs. Validate a tenant-scoped read or update at the resource query, including the “record belongs elsewhere” outcome.
- Preserve existing distinction between invalid input, missing records, conflicts and unavailable dependencies. A blanket filter converting every exception into one status breaks caller recovery logic.
- Attach a correlation identifier at request/job entry and carry it across service calls. Log domain outcome, duration and dependency failures. Avoid request bodies, tokens and unbounded IDs as metric labels.
- Test provider overrides at the narrowest useful boundary. If a test overrides guards, pipes, database adapters or interceptors, name the missing behavior and cover it in the relevant integration suite.
- Exercise generated/open API descriptions against the implemented handler when changing a public DTO. Check optionality, enum values and error shapes used by the actual consumer.
- Validate configuration at startup, including mutually exclusive providers or missing queue settings. Verify failure using a fixture configuration so a broken environment is visible before it receives requests.

| Change to review | Acceptance evidence |
| --- | --- |
| A profile PATCH adds a nullable field | HTTP cases for omitted, null, malformed and valid values show both status and stored state under the actual global pipes. |
| An order service publishes a notification | A simulated commit/delivery interruption and repeated job delivery yield one durable order and the documented number of notifications. |
| A module switches repository implementation | The production-like module graph resolves the token once, the transaction rolls back on failure and the public error shape stays stable. |

## Service code and TypeScript conventions

- Use a command or options object when multiple positional identifiers or flags can be swapped at a call site. Name actor, target and tenant explicitly if all three share the same primitive type.
- Keep ORM entity types and web framework request objects out of domain rules when those rules are also called from queues or scheduled jobs. Pass validated values with the minimum relevant fields.
- Model a service result with the data its caller needs. Distinguish an accepted command, a completed mutation and a missing record. Avoid returning a bare success flag when clients need to act on the reason.
- Handle a known union of domain failures exhaustively at the transport boundary. Narrow caught errors before accessing provider-specific fields. Avoid non-null assertions to bypass missing injection or lookup results.
- Keep concurrent side effects explicit. An async callback passed to an iteration helper may leave writes unawaited. Choose sequential iteration for ordered writes and bounded parallel work for independent operations.

## Checks

Run the service package's configured formatter, lint, typecheck and affected suites. For TypeScript, check both implicit and explicit `any` in the compiler and linter configuration. Pair a service test for the rule with an HTTP or job-level test when wiring changes. For example, verify that invalid input is rejected before persistence through the same global pipes used at bootstrap.
