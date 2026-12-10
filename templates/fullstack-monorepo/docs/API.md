# API and interfaces

*Template for project adoption.* Describe an interface from the caller's perspective. Cite its registration or packaging declaration and one real consumer. Capture required and optional inputs, defaults, observable output and the errors a caller must handle.

## Following a contract into its consumers

Identify the canonical schema or server contract, generator if used, exported client and consuming applications. Record the producing and consuming versions that may be deployed together.

For a field change, trace its shape through serialization, generated types and a real client read. Identify where an older client could still receive a newer payload and which contract check covers that case.

## Contract to keep

Replace this guidance with a project entry using `interface and version | caller | accepted input | success result | failure result`. Cite a file and symbol or an observed local check for each material claim. Use a small synthetic example checked against a contract test or implementation. Include ordering, pagination and retry semantics only where the interface exposes them.
