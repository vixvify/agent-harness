# Testing

*Template for project adoption.* Extract commands from the actual test configuration, package scripts or CI. Give the working directory, runtime, fixture dependencies and the behavior each command exercises. Distinguish a command found in configuration from one run successfully.

## Selecting the first local check

Read the CI job in execution order, including setup, working-directory changes and test discovery filters. Locate an assertion for the primary user flow. Record whether it verifies the public entry point or calls an internal helper.

When a CI command succeeds with zero matching tests, look for collection output or an explicit case name before documenting the behavior as covered.

## Check record to keep

For a changed flow, identify which assertion belongs at each available layer. A unit test can isolate a domain decision, an integration test can exercise the real adapter, and an end-to-end smoke can invoke the user's command or route. If only one layer exists, state which failure it can detect and what remains uncovered.

Replace this guidance with a project entry using `command | working directory | prerequisites | assertion | observed result or reason skipped`. Cite a file and symbol or an observed local check for each material claim. Describe which dependencies are real, simulated or unavailable and how fixtures are reset. Record the narrow check for a changed path and the broader suite used when a shared boundary changes.
