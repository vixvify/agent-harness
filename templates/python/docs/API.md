# API and interfaces

*Template for project adoption.* Describe an interface from the caller's perspective. Cite its registration or packaging declaration and one real consumer. Capture required and optional inputs, defaults, observable output and the errors a caller must handle.

## Recording package and command interfaces

Resolve module names, public imports and console-script aliases from packaging metadata. For a CLI, capture argument names, defaults, exit status and stdout/stderr. For a library, identify the supported return value and exception types.

Use an example invocable from the documented working directory. Check whether it depends on editable installation, a particular dependency group or bundled package data.

## Contract to keep

Replace this guidance with a project entry using `interface and version | caller | accepted input | success result | failure result`. Cite a file and symbol or an observed local check for each material claim. Use a small synthetic example checked against a contract test or implementation. Include ordering, pagination and retry semantics only where the interface exposes them.
