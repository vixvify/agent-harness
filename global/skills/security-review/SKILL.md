---
name: security-review
description: "Perform defensive source or configuration review of authorized code. No exploits, attack execution, or vulnerability reproduction."
---

# Security Review

1. Identify the specified scope and map trust boundaries from code. Review authentication, authorization, tenant isolation, input handling, secrets, dependency posture, and sensitive logging where relevant.
2. Use static evidence and benign checks that assert protections only. Never produce exploitation steps, payloads, intrusion instructions, or offensive automation. Do not access credentials or send data to external tools.
3. Report affected location, violated security invariant, confidence, impact, and a practical mitigation. Distinguish missing evidence from an actual finding.
