# base-01 — Small application with one executable

Suggested layout for a new project. Adapt the names and entry points to the actual build and runtime.

```text
src/
  main
  orders/
    place-order
    order
  adapters/
    order-store
tests/
  orders/
  integration/
docs/
```

Read these as module names and apply the language’s file extensions. Start with the executable, one domain operation and the adapter it actually calls. A rule that decides whether an order may be placed belongs beside the order model. Opening a connection and choosing the concrete store belongs at startup. Add another directory only when there is a real owner for it.
