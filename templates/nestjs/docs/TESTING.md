# Testing

*Template for project adoption.* Extract commands from the actual test configuration, package scripts or CI. Give the working directory, runtime, fixture dependencies and the behavior each command exercises. Distinguish a command found in configuration from one run successfully.

## Comparing test and runtime modules

Find which suites instantiate a service, compile a TestingModule or start a full HTTP app. Name overridden tokens and whether the HTTP setup applies the same global pipes, guards and exception filters as production.

For a DTO change, exercise a valid and invalid request through the configured HTTP app. Record what the service unit test covers independently and how the app and database are closed.

## Check record to keep

Replace this guidance with a project entry using `command | working directory | prerequisites | assertion | observed result or reason skipped`. Cite a file and symbol or an observed local check for each material claim. Describe which dependencies are real, simulated or unavailable and how fixtures are reset. Record the narrow check for a changed path and the broader suite used when a shared boundary changes.
