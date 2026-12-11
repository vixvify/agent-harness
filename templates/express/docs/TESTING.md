# Testing

*Template for project adoption.* Extract commands from the actual test configuration, package scripts or CI. Give the working directory, runtime, fixture dependencies and the behavior each command exercises. Distinguish a command found in configuration from one run successfully.

## Testing the mounted app

Find the exported app or app factory and the separate listener, if present. Record the HTTP test helper and where middleware and routers are registered. Include store setup and teardown for the selected suite.

For session behavior, keep the same local test client across requests. Use a separate client to verify the guest case. Compare this wiring with the path used by the actual listener.

## Check record to keep

Use unit coverage for middleware-independent decisions, integration coverage for the complete middleware chain and a local end-to-end test through an actual listener when cookies, proxy behavior or streamed responses depend on transport. State whether the test uses real session storage or a substitute.

Replace this guidance with a project entry using `command | working directory | prerequisites | assertion | observed result or reason skipped`. Cite a file and symbol or an observed local check for each material claim. Describe which dependencies are real, simulated or unavailable and how fixtures are reset. Record the narrow check for a changed path and the broader suite used when a shared boundary changes.
