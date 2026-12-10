---
name: nextjs-rendering-review
description: "Review rendering, data freshness and server/client boundaries for a changed Next.js route. Not a generic code review."
---

# Next.js rendering review

1. Confirm Next.js version, router, hosting runtime and route path from local sources.
2. Trace the data fetch from request through rendering. Identify runtime and user-specific inputs and any framework or HTTP cache settings.
3. Check server-only imports, serialization across the client boundary, and stale/private data risks. Use an existing local test or ordinary navigation under an approved environment; do not probe remote services.
4. Report intended freshness, observed behavior, files and test gaps. Stay read-only unless explicitly asked to fix.
