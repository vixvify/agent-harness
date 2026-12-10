# Security

*Template for project adoption.* Name the data being protected, which identities can access it and the code that makes the decision. Cite the enforcement point and a benign test of allowed and expected-denied behavior. Record sensitive configuration by key name and source only.

## Locating policy in the request lifecycle

Map guards and metadata at application, controller and method level. Find where the actor and tenant reach the service and how record ownership is checked. Include any queue or scheduled caller that shares the service.

Inspect a test module's provider overrides. A guard replaced by an allow-all stub gives evidence about the handler only. Identify a separate check exercising the real policy.

## Control record to keep

Replace this guidance with a project entry using `asset or action | permitted actor | enforcing component | test evidence | unverified dependency`. Cite a file and symbol or an observed local check for each material claim. Describe retention or data transfer only when supported by code or policy. Keep secrets and real user records out of examples, logs and fixtures. If enforcement belongs to another service, identify the assumption and its owner.
