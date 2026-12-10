# Security

*Template for project adoption.* Name the data being protected, which identities can access it and the code that makes the decision. Cite the enforcement point and a benign test of allowed and expected-denied behavior. Record sensitive configuration by key name and source only.

## Mounted protections

Map each protected router to the middleware registered before it and locate the per-record access check. Inspect session configuration, proxy assumptions and which credential-bearing fields are excluded from logs.

Check ordinary guest, permitted and out-of-scope fixture users through the mounted app. Record both response status and whether a denied write left the fixture intact.

## Control record to keep

Replace this guidance with a project entry using `asset or action | permitted actor | enforcing component | test evidence | unverified dependency`. Cite a file and symbol or an observed local check for each material claim. Describe retention or data transfer only when supported by code or policy. Keep secrets and real user records out of examples, logs and fixtures. If enforcement belongs to another service, identify the assumption and its owner.
