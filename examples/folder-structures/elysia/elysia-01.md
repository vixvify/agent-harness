# elysia-01 — Glory Core Service modules

Based on the Elysia checkout named `glory-be`, whose Git remote is named `glory-core-service`, at revision `e5b2cc872db1afbdb0d717f15b7eb594245e3706`. This selected slice shows how the movies module relates to routing, persistence and application wiring.

```text
prisma/
src/
  index.ts
  server/
    index.ts
  routes/
    index.ts
  modules/
    movies/
      controller.ts
      domain/
        movie.ts
        movie.repository.ts
        movie-crew.repository.ts
      factory.ts
      parser.ts
      service.ts
    ratings/
      controller.ts
      domain/
      factory.ts
      service.ts
  infrastructure/
    movie.repository.ts
    movie-crew.repository.ts
  lib/
    container.ts
    prisma.ts
  middleware/
    auth.ts
    rate-limit.ts
  core/
    config/
    constants/
    error/
    interceptor/
    plugin/
    types/
    utils/
```

**Adding an endpoint.** The movie controller defines an Elysia router and obtains its service from `lib/container.ts`. The API router in `routes/index.ts` mounts feature controllers. Keep the movie operation in the module service, describe its storage contract under the module's `domain/`, and put the concrete persistence implementation under `infrastructure/`. Inspect the existing factory and parser before assigning them responsibilities in a new module; their names alone do not establish what they construct or parse.

Check a route through the composed app so that registration, scoped middleware, validation and response mapping all take effect. For a persistence invariant, exercise the concrete repository with a disposable database.
