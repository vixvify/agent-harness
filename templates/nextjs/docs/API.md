# API and interfaces

*Template for project adoption.* Describe an interface from the caller's perspective. Cite its registration or packaging declaration and one real consumer. Capture required and optional inputs, defaults, observable output and the errors a caller must handle.

## Distinguishing callable entry points

Inventory route handlers or API routes, form/server actions and upstream calls separately. For one changed interface, record its caller, auth owner, validation and the browser-visible result, including redirects or refreshes after a write.

If an internal action wraps an upstream API, show where upstream failures are mapped and which fields the client actually receives. Link a request test or navigation that exercises the path.

## Contract to keep

Replace this guidance with a project entry using `interface and version | caller | accepted input | success result | failure result`. Cite a file and symbol or an observed local check for each material claim. Use a small synthetic example checked against a contract test or implementation. Include ordering, pagination and retry semantics only where the interface exposes them.
