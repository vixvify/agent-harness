---
name: write-tests
description: "Add or repair tests when test coverage is the deliverable, including regression coverage for an already-applied fix. Use fix-bug when the application still needs repair."
---

# Write Tests

For a tests-only request, keep edits in the test suite, its fixtures and relevant test configuration. If a new assertion reveals a product defect, report the failing case and its evidence for a separate repair. Preserve the expected behavior in the assertion.

Name the failure the test should detect and the observable outcome it should protect. Inspect the nearest comparable test, its runner configuration and how CI selects it. A test passing locally has limited value if CI never collects the file.

- Use a unit test for a pure decision. Supply meaningful boundary inputs such as a missing value and an explicitly empty value when they carry different semantics.
- Use integration coverage for behavior that depends on wiring, serialization, transactions or middleware order. Replace external services at the project’s established boundary and record what the substitute omits.
- Use an end-to-end test for a user journey whose failure spans layers. Drive the same visible control and assert a result the user can observe. Wait on state changes and isolate fixture ownership across parallel runs.

For a regression, verify the assertion detects the old behavior when feasible. Execute the focused test using the correct workspace, then related tests if shared setup changed. Report the command, outcome and any skipped dependency. Keep production edits within the user's scope.
