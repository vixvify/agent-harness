# Security

*Template for project adoption.* Name the data being protected, which identities can access it and the code that makes the decision. Cite the enforcement point and a benign test of allowed and expected-denied behavior. Record sensitive configuration by key name and source only.

## Tracking data and artifact access

Trace a representative data class through ingestion, preprocessing, artifacts, logs and any provider boundary. Cite the source for permitted use, retention and export scope. Use synthetic records for examples.

For external inference, record the allowed fields and who authorizes transfer. For local weights, identify provenance and approved storage. Leave consent or licensing unresolved if no supporting record exists.

## Control record to keep

Replace this guidance with a project entry using `asset or action | permitted actor | enforcing component | test evidence | unverified dependency`. Cite a file and symbol or an observed local check for each material claim. Describe retention or data transfer only when supported by code or policy. Keep secrets and real user records out of examples, logs and fixtures. If enforcement belongs to another service, identify the assumption and its owner.
