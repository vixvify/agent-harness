---
name: nextjs-rendering-review
description: "Review a changed Next.js route for rendering, cache freshness and data crossing the server/client boundary."
---

# Next.js rendering review

Identify the installed Next.js version, router style, route entry and deployment runtime. Inspect route-specific configuration, request inputs and fetch or query wrappers. Derive effective cache behavior from this project and version.

Trace an initial request, a client navigation and a return visit following a mutation. Record which layer supplies the data at each step, the intended freshness, the scope of the cache key and what invalidates it. Compare personalized output with data that is safe to share across users.

Inspect server-only imports, serialized props and any data returned to the browser. For a stale screen after a successful save, locate the first stale value in the mutation response, server read, route output or client state. Exercise ordinary navigation with local fixtures and the relevant runtime mode when available.

Report the affected route and source references, expected versus observed freshness and the smallest check that covers the changed boundary. Keep verification local and review-only unless a fix is requested.
