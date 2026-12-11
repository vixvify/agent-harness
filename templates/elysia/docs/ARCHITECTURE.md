# Elysia architecture

Locate application construction, plugin composition and adapter startup from the entry used in the project. Record the actual paths and exported symbols in registration order for one public route and one protected route. Identify when request-local context is created, what is shared at process scope and where response mapping happens. Document which hooks apply to the selected route and a neighboring route. [Elysia plugins](https://elysiajs.com/essential/plugin) · [Request lifecycle](https://elysiajs.com/essential/life-cycle)

## Organizing a change

Co-locate a route schema, handler and fixture where they share a feature owner. Extract domain logic usable by a handler and a job when the two callers share a rule. Promote a plugin to a wider scope only when its hooks, state and dependencies are appropriate for every affected mount. Inspect the current tree before proposing directories.

For distributed work, trace which component commits state, which component acknowledges delivery and where a retry is deduplicated. Record the cache owner, key scope, expiry and invalidating write only where caching exists. Link accepted decisions to the project ADR record.
