# nestjs-01 — Feature modules with explicit provider wiring

Suggested layout for a new project. Adapt the names and entry points to the actual build and runtime.

```text
src/
  main.ts
  app.module.ts
  orders/
    orders.module.ts
    orders.controller.ts
    orders.service.ts
    dto/
      create-order.dto.ts
    persistence/
      orders.repository.ts
    orders.service.spec.ts
test/
  orders.e2e-spec.ts
```

For a create-order endpoint, register the controller and service in the owning module. Let the request DTO carry the transport contract and let the service own the business decision. Add the persistence provider only when the operation stores data. Keep the HTTP test with the setup that applies the same global pipes as startup.
