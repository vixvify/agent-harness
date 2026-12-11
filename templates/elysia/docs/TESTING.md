# Testing Elysia applications

Identify the runner and exact command from scripts and CI. Record the supported runtime, working directory, required services and discovered test count.

| Layer | Behavior to exercise |
| --- | --- |
| Domain unit | Pure rules such as an expiry boundary or a state transition, including the last valid value. |
| Composed application | Send a synthetic Web Request to the registered application handler, such as `app.handle(request)` when supported. Assert schema rejection, status, headers and side effects through the actual plugin chain. |
| Adapter or end-to-end | Use an isolated listener for changes that depend on network transport, streaming, proxy headers, shutdown or a real deployed consumer. |

Record which layer was executed and the result. A composed application test can run without opening a port. Add an integration test with a disposable store when the guarantee depends on uniqueness or transactions. [Elysia testing](https://elysiajs.com/patterns/unit-test)
