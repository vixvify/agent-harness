# API and interfaces

*Template for project adoption.* Describe an interface from the caller's perspective. Cite its registration or packaging declaration and one real consumer. Capture required and optional inputs, defaults, observable output and the errors a caller must handle.

## Defining a Go consumer contract

Determine whether the supported entry is HTTP, a CLI or an exported Go API. Trace registration or exported symbols to actual callers. Describe context lifetime, returned errors and any typed or wrapped errors callers inspect.

For a handler, record how a domain error becomes a status and response. For a library, check how existing callers distinguish missing data, cancellation and an ordinary empty result.

## Contract to keep

Replace this guidance with a project entry using `interface and version | caller | accepted input | success result | failure result`. Cite a file and symbol or an observed local check for each material claim. Use a small synthetic example checked against a contract test or implementation. Include ordering, pagination and retry semantics only where the interface exposes them.
