# API and interfaces

*Template for project adoption.* Describe an interface from the caller's perspective. Cite its registration or packaging declaration and one real consumer. Capture required and optional inputs, defaults, observable output and the errors a caller must handle.

## Documenting the effective endpoint

Combine controller and method decorators with the application's global prefix and versioning setup. Inspect the DTO, active pipes and content serialization. Use generated API documentation only after cross-checking it against runtime wiring.

For a numeric-looking path or query value, identify where string conversion occurs and whether validation runs before the service sees it. Record the status and error envelope from the HTTP suite.

## Contract to keep

Replace this guidance with a project entry using `interface and version | caller | accepted input | success result | failure result`. Cite a file and symbol or an observed local check for each material claim. Use a small synthetic example checked against a contract test or implementation. Include ordering, pagination and retry semantics only where the interface exposes them.
