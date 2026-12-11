# express-01 — Mounted feature routers and a separate listener

Suggested layout for a new project. Adapt the names and entry points to the actual build and runtime.

```text
src/
  server.ts
  app.ts
  orders/
    orders.router.ts
    orders.service.ts
    orders.repository.ts
  middleware/
    error-handler.ts
test/
  orders.http.test.ts
```

Construct the Express app and mount the orders router in app.ts. Let server.ts start the listener and own shutdown. Test the full mounted path against an isolated store so middleware order and error mapping are exercised. Use the project’s existing module format and file extensions for a JavaScript service.
