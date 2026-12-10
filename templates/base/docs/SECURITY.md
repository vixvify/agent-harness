# Security

*Template for project adoption.* Name the data being protected, which identities can access it and the code that makes the decision. Cite the enforcement point and a benign test of allowed and expected-denied behavior. Record sensitive configuration by key name and source only.

## Tracing authority

Choose one operation involving protected data. Trace the identity from its verified source to the component that reads or writes the record, including scope restrictions. Inspect error and audit output for data that crosses that boundary.

For a background task, record which identity is used after the original request ends and how the job restricts its data access.

## Control record to keep

Replace this guidance with a project entry using `asset or action | permitted actor | enforcing component | test evidence | unverified dependency`. Cite a file and symbol or an observed local check for each material claim. Describe retention or data transfer only when supported by code or policy. Keep secrets and real user records out of examples, logs and fixtures. If enforcement belongs to another service, identify the assumption and its owner.
