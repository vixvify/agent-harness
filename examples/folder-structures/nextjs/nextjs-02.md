# nextjs-02 — Glory Portal layered frontend

Choose this when a portal organizes routes and UI separately from application-wide service, port and infrastructure directories. The following paths are a selected movie workflow from Glory Portal revision `1b7a2327cf6a3f28666c1b48ead50d11854121e9`.

```text
src/
  app/
    movies/
      [id]/
        page.tsx
  components/
    movie/
      detail/
        movie-info-panel.tsx
    ui/
    views/
  hooks/
    db/
      use-movies.ts
    system/
  core/
    constants/
    domain/
      movie.ts
    ports/
      movie.repository.ts
    schema/
      movie.ts
    service/
      movie.service.ts
  infra/
    container.ts
    interface/
      response.ts
    repositories/
      movie.repository.ts
  lib/
    http.ts
  store/
    use-store.ts
  tests/
    movie-service.test.ts
  utils/
```

**Adding a mutation.** Place the UI entry under `app/` and reusable movie UI under `components/movie/`. The movie query/mutation hook obtains the wired service from `infra/container.ts`. The service uses the port in `core/ports/`; the concrete repository in `infra/repositories/` implements it using `lib/http.ts`. This gives a service test a small port to substitute and keeps response-envelope handling close to the HTTP adapter.

Here `hooks/db/` is the portal's existing name for data-access hooks. Keep view state, transport responses and domain values distinct even when a screen needs all three.
