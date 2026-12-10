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

## Checks

Run the package's configured lint, typecheck for TypeScript, and mounted-app HTTP suite. For TypeScript projects using typescript-eslint, verify explicit `any` is covered alongside the compiler's implicit-any checks. Exercise one accepted and one rejected request, including session continuity if relevant. Confirm denied writes leave fixture data intact.
