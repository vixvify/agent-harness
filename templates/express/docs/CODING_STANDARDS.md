# Express coding standards

## Application structure and types

- Keep app construction usable by the HTTP tests. Start the listener and wire process shutdown at the executable entry point. Use the package's established module format, import paths and runtime.
- Register middleware deliberately. Name handlers for the action they perform. Keep HTTP parsing and response mapping in the handler, domain decisions in the owning service and persistence in the data adapter.
- In TypeScript files, do not introduce explicit `any` or `as any`. Give params, validated bodies, response shapes and request-local state meaningful types. Treat raw input as `unknown` and narrow it before access. The same runtime validation applies to JavaScript handlers.

## Requests and side effects

- Bound request bodies and validate parsed fields, including query values that may arrive as arrays. Associate authenticated identity with the request. Enforce ownership in the operation that loads or changes protected data.
- Every control path should send one response or transfer control once. After sending an early response, exit the handler. Follow the installed Express version's async error semantics and the project's wrapper to deliver a rejected promise to the error middleware once.
- Keep request-specific state off module globals. Reuse configured connection pools and release per-operation resources on failure. Use parameterized queries and a transaction for related writes. Define duplicate-request behavior for retried mutations.
- Map expected errors to stable status codes and bodies. Handle stream errors according to whether headers have already been sent. Keep stack traces, cookies, authorization headers and raw bodies out of public errors and routine logs.
- Set cookie, proxy and CORS behavior according to the actual deployment. Preserve explicit origin and credential rules when changing the middleware chain.

## Router registration and middleware contracts

- Mount the specific route before a catch-all when both could match. Keep not-found handling after the routers it covers. Test two neighboring paths when introducing a dynamic segment.
- Configure parsers at the scope that expects their content type. A signed webhook that requires original bytes must receive the correct body representation before any middleware transforms it.
- Normalize params, query strings and headers into a typed command at the boundary. Define behavior for repeated query keys, unsupported sort fields, oversized pages and invalid identifiers.
- Store request-scoped facts under a consistent owner such as the project's request context or response locals. A module-level “current user” is shared by concurrent requests.
- Keep middleware exit behavior explicit for success, rejection and delegation. For error middleware, preserve the framework's expected signature. When headers are already sent, use the established delegation path. [Express error handling](https://expressjs.com/en/guide/error-handling.html)
- Keep method, status, media type and response body consistent across router branches. Use an empty body for a no-content response and preserve headers that clients use for pagination or caching.

## Session, files and public data

- Configure trusted proxies for the actual network topology. Derive secure-cookie and client-address behavior from that configuration and test behind the expected local proxy setup when relevant.
- For cookie-authenticated writes, use the application's established cross-site request protection. Treat session rotation, expiry and logout as state changes. Check the previous session is unusable after an identity transition where rotation is required.
- Scope a protected lookup by both record and authorized owner. Keep filtering before pagination so a page count or cursor reflects the permitted dataset.
- Apply an explicit writable-field mapping for create and update routes. Distinguish omission from null in PATCH and derive protected fields from server context. Test that rejected requests cause no writes.
- For uploads, bound the size and accepted formats, generate storage keys under an owned location and release temporary resources when validation, persistence or the client connection fails.
- Keep shared HTTP cache behavior separate for public and personalized responses. Inspect cache headers at the mounted endpoint where session middleware, proxies and handlers interact.

## Durable writes, streams and shutdown

- Translate uniqueness or version conflicts from the data adapter into stable API outcomes. Test two concurrent accepted inputs aimed at the same resource against a disposable store.
- Give repeated submissions a stable operation key where double processing matters. Decide what happens when a client reuses a key with a different payload and cover it in the API contract.
- Define a request deadline for outbound work. Bound retries to operations safe to repeat and stop request-owned work on cancellation where supported. An accepted durable job has a separate lifetime.
- Stream large responses using the runtime's backpressure facilities. Cover source error, destination close and normal completion. Release the upstream stream in each case.
- Keep synchronous CPU-heavy or filesystem work off hot request paths. Measure event-loop delay, response latency and memory with a representative local input before choosing a worker or different implementation.
- During shutdown, stop admission, drain active requests within a bound and close pools after the handlers that use them. Track long-lived connections separately from ordinary request counts.

## Test and operate the mounted app

- Keep startup configuration validated and injected. Tests should be able to construct two isolated app instances with independent stores and clocks without mutating process-wide defaults.
- Exercise CORS preflight and actual response headers when cross-origin behavior changes. Use representative permitted and unpermitted fixture origins according to the application's policy.
- For request logging, record route templates, method, status and elapsed time. Treat query strings, cookies and bodies as private by default. Use route templates for bounded metric labels.
- Verify session and error paths with real middleware ordering. A handler unit test cannot show that the parser rejects oversize input before the business operation or that a session survives a second request.
- Keep JS/TS module format consistent with the deployed entry point. Exercise the built or packaged server if a change touches ESM imports, transpilation, aliases or runtime-only dependencies.

| Change to review | Acceptance evidence |
| --- | --- |
| A new literal route sits beside a parameter route | Requests to both paths reach the intended handlers, and an unrelated path still gets the documented 404. |
| A large export streams rows | A fixture completes normally, another closes early, and the source releases its cursor in both cases. |
| Session storage is replaced | An existing test client stays authenticated across requests, logout invalidates access, and a second client receives an independent session. |

## JavaScript and TypeScript implementation choices

- Keep parsing functions small enough to use in isolation. For example, a page-size parser should accept the raw query shape and return a bounded integer or a validation result that the handler can translate.
- Keep transport names out of domain APIs. A service that needs a tenant ID and a validated filter should accept those values directly so a worker can call it without fabricating `req` and `res`.
- Use nullish defaults where zero and false are valid inputs. Narrow optional request state after the middleware that establishes it. Keep TypeScript assertions at verified boundaries and avoid double casts.
- Return the promise for work the middleware chain depends on. Avoid fire-and-forget writes in array callbacks and test setup. For deliberately backgrounded work, give it durable ownership and an observable outcome.
- Keep route groups cohesive around a resource or operation. Split a large router where mount prefixes, authorization policy or lifecycle differ, and test the resulting registration order.

## Checks

Run the package's configured lint, typecheck for TypeScript, and mounted-app HTTP suite. For TypeScript projects using typescript-eslint, verify explicit `any` is covered alongside the compiler's implicit-any checks. Exercise one accepted and one rejected request, including session continuity if relevant. Confirm denied writes leave fixture data intact.
