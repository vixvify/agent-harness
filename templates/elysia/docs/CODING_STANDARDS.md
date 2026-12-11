# Elysia coding standards

## Route schemas and types

- In TypeScript code, do not introduce explicit `any`, including handler context casts. Define input and response shapes on the route or its reusable schema and let the composed handler infer validated types. Decode external payloads as `unknown` before using fields.
- Specify body, params, query, headers and cookies according to the public contract. Test actual coercion and validation against the installed framework. Bound collection sizes and validate collection elements as well as the container.
- Map validated fields into explicit commands. A partial update must preserve an omitted value, distinguish an explicitly nullable field and exclude server-owned actor or tenant identifiers.
- Type success and expected failure responses at the status codes callers actually use. Keep domain error codes stable and retain the original cause in internal diagnostics.
- If the project exports an app type for a typed client, check a real consumer after changing schema composition, plugin exports or the return type. Runtime validation still matters for independently deployed consumers. [Elysia validation](https://elysiajs.com/essential/validation)

## Plugins, hooks and lifetime

- Follow the project's existing feature boundaries. A plugin is useful when routes share lifecycle behavior, dependencies or a registration unit. Pure price or eligibility logic can remain an ordinary function.
- Trace the phase and scope of every hook you change. Validate both an intended route and a public sibling to detect accidentally widened access policy or error mapping.
- Derive request identity from verified context. Keep actor, tenant, locale and mutable request state out of shared decorations and module variables. Include a concurrent two-identity test when changing scope.
- Use the framework's configured early response and error mechanism. A denial must stop the operation before the write. Cover the observable status, body and durable state.
- Keep reusable application construction available to tests and open the listener at the entry point that owns its lifetime. Only startup should create long-lived connections that it can reliably close.

## Storage, caches and background work

- Use parameterized queries, bounded pagination and a deterministic tie-breaker. Keep related writes on a single transaction handle and return success only after its commit.
- For a retried create or webhook, define the operation identity and how to handle the same identity with different content. Enforce the invariant at the store and check behavior after a timeout following commit.
- A durable job needs an acknowledgment boundary, bounded retry policy and an outcome visible to operators. Keep request-scoped cancellation distinct from the lifetime of an accepted job.
- Choose a cache key using the validated scope, including tenant or actor for private data. Invalidate after commit and test both detail and list reads after a write.
- Budget concurrent calls against pool size and upstream limits. Cancel request-owned work when supported and avoid building unbounded arrays or queues when streaming a large response.

## Observability, performance and verification

- Log route template, method, status, latency and correlation identifier. Redact authorization values, cookies and sensitive schema fields. Prefer bounded dimensions for metrics.
- Separate parsing/validation time from handler and database time when investigating latency. Compare representative input sizes and the same adapter/runtime before claiming a speed gain.
- Use the configured lint and typecheck for edited files. Run domain unit tests, a composed-app request for hook/schema changes, and an adapter-level smoke check for listener, streaming, proxy or deployment changes.
- Example review case: two plugins expose a private write and a public read. After moving a guard, assert a permitted write succeeds, an ordinary denied fixture leaves storage unchanged, and the public route remains reachable.
