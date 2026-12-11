# Testing

*Template for project adoption.* Extract commands from the actual test configuration, package scripts or CI. Give the working directory, runtime, fixture dependencies and the behavior each command exercises. Distinguish a command found in configuration from one run successfully.

## Understanding what gets imported

Read the test runner configuration, dependency groups, markers and CI invocation. Record whether the suite imports from the checkout, an editable install or a built artifact. Mark network, service and optional-extension dependencies.

For packaging changes, locate an installed-artifact smoke test. For command changes, assert the documented exit status and output at the module or console-script boundary.

## Check record to keep

Choose a unit test for the rule, an integration test for the real persistence or serialization adapter, and a subprocess end-to-end check for a supported CLI or packaged entry point. Direct function calls cannot establish exit status, import resolution or installed resources.

Replace this guidance with a project entry using `command | working directory | prerequisites | assertion | observed result or reason skipped`. Cite a file and symbol or an observed local check for each material claim. Describe which dependencies are real, simulated or unavailable and how fixtures are reset. Record the narrow check for a changed path and the broader suite used when a shared boundary changes.
