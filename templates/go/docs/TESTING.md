# Testing

*Template for project adoption.* Extract commands from the actual test configuration, package scripts or CI. Give the working directory, runtime, fixture dependencies and the behavior each command exercises. Distinguish a command found in configuration from one run successfully.

## Finding the correct package scope

Read go.mod, go.work when present, CI flags and relevant build tags. Identify short-mode skips, external services and platform-specific files. Record which package owns the test and whether race detection is supported in that environment.

For a cancellation change, identify the signal the test awaits, how resources are released and the bound that prevents hanging. Preserve the package selector and flags in the documented command.

## Check record to keep

Replace this guidance with a project entry using `command | working directory | prerequisites | assertion | observed result or reason skipped`. Cite a file and symbol or an observed local check for each material claim. Describe which dependencies are real, simulated or unavailable and how fixtures are reset. Record the narrow check for a changed path and the broader suite used when a shared boundary changes.
