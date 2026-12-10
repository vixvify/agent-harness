# Security

*Template for project adoption.* Name the data being protected, which identities can access it and the code that makes the decision. Cite the enforcement point and a benign test of allowed and expected-denied behavior. Record sensitive configuration by key name and source only.

## Checking identity between services

Trace identity from browser or job through gateway, API and downstream service. Record who verifies each identity, where tenant scope is enforced and how internal service credentials differ from user context.

Inspect shared DTOs and logging utilities for fields crossing into client bundles or telemetry. Tie each expected-denial check to the service that owns the access decision.

## Control record to keep

Replace this guidance with a project entry using `asset or action | permitted actor | enforcing component | test evidence | unverified dependency`. Cite a file and symbol or an observed local check for each material claim. Describe retention or data transfer only when supported by code or policy. Keep secrets and real user records out of examples, logs and fixtures. If enforcement belongs to another service, identify the assumption and its owner.
