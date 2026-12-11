# Testing

*Template for project adoption.* Extract commands from the actual test configuration, package scripts or CI. Give the working directory, runtime, fixture dependencies and the behavior each command exercises. Distinguish a command found in configuration from one run successfully.

## Checking packages and their seams

Read the root task configuration, package manifests, project references and CI path filters. Map a change to the producer, its transitive consumers and runtime contracts that have no declared package dependency.

For generated types, identify the authoritative generation check and one runtime or contract test across the API boundary. Record the exact workspace filter and working directory for each affected suite.

## Check record to keep

Connect the levels for the changed contract. Start with a producer unit assertion, exercise serialization and decoding together in an integration test and use an end-to-end flow through a real consumer when release compatibility depends on runtime wiring. Document which package owns each command.

Replace this guidance with a project entry using `command | working directory | prerequisites | assertion | observed result or reason skipped`. Cite a file and symbol or an observed local check for each material claim. Describe which dependencies are real, simulated or unavailable and how fixtures are reset. Record the narrow check for a changed path and the broader suite used when a shared boundary changes.
