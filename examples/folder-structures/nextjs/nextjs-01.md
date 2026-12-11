# nextjs-01 — Bangmod Guesser features with an HTTP backend

Choose this for a Next.js frontend backed by a separately deployed API. Keep the feature folders, route entries and shared UI from Bangmod Guesser. The deliberate change is the implementation of each repository port: it sends HTTP requests to the backend. [Reference revision](https://github.com/vixvify/bangmod-guesser/tree/af8017fb3f98ffac82e469fb9e4091280370e1c3)

```text
src/
  app/
    game/
      [gameId]/
        page.tsx
  features/
    game/
      game.ts
      game.schema.ts
      components/
      hooks/
      server/
        game.factory.ts
        game.service.ts
        game.repository.port.ts
        game.repository.ts
  shared/
    components/
      layout/
      ui/
    errors/
    lib/
      http.ts
tests/
  integration/
    repositories/
  unit/
e2e/
```

**Adding a read.** The page calls the game service assembled by the feature factory. The service depends on `game.repository.port.ts`. Its HTTP adapter in `game.repository.ts` builds the backend request, invokes the shared transport, validates the response and maps it to the feature type. The shared transport owns common timeout and response handling. The backend owns database access and migrations.

Keep backend credentials and request-specific identity on the server. For browser interactions needing that server boundary, a thin action or route handler can call the same feature service. Test the adapter against a controlled HTTP response and verify both a valid response and a backend error. A presentational component can consume the resulting feature model without knowing an endpoint URL.
