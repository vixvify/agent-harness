# Testing

*Template for project adoption.* Extract commands from the actual test configuration, package scripts or CI. Give the working directory, runtime, fixture dependencies and the behavior each command exercises. Distinguish a command found in configuration from one run successfully.

## Checking navigation and freshness

Identify tests that exercise server reads, browser interaction and the built application. Record the router in use, runtime mode and what the fixture stubs. Follow loading, empty, success and error states when relevant to the route.

For a changed save flow, check the return navigation and a fresh visit to the same route. Compare what the user sees with the stored fixture to distinguish stale rendering from a failed write.

## Check record to keep

For a form, test parsing or state transitions at unit scope, action and persistence wiring at integration scope, and the submit → navigate → reload journey through an end-to-end browser check when available. Assert focus and retained input after a rejected save.

Replace this guidance with a project entry using `command | working directory | prerequisites | assertion | observed result or reason skipped`. Cite a file and symbol or an observed local check for each material claim. Describe which dependencies are real, simulated or unavailable and how fixtures are reset. Record the narrow check for a changed path and the broader suite used when a shared boundary changes.
