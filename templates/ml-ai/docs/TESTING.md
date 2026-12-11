# Testing

*Template for project adoption.* Extract commands from the actual test configuration, package scripts or CI. Give the working directory, runtime, fixture dependencies and the behavior each command exercises. Distinguish a command found in configuration from one run successfully.

## Making an evaluation comparable

Record split version, grouping unit, preprocessing, checkpoint, threshold selection, metric definition and sample count for each result. Identify which transforms were fit on training data and which split informed model selection.

Use a permitted fixture to check parity between evaluation and the serving loader. Document GPU, weights and data prerequisites separately from fast CPU tests. Label unrun benchmarks and avoid extrapolating to clinical reliability.

## Check record to keep

Test a transformation on a small deterministic input, run an integration test across loader/preprocessor and artifact, then exercise the full evaluation or serving entry point end-to-end using approved fixtures. Offline quality, runtime contract and provider availability need separate evidence.

Replace this guidance with a project entry using `command | working directory | prerequisites | assertion | observed result or reason skipped`. Cite a file and symbol or an observed local check for each material claim. Describe which dependencies are real, simulated or unavailable and how fixtures are reset. Record the narrow check for a changed path and the broader suite used when a shared boundary changes.
