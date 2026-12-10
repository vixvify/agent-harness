---
name: security-review
description: "Review authorization, data handling and other security controls in authorized source and configuration using defensive static analysis."
---

# Security Review

Start from a specific asset and expected rule, such as a tenant being allowed to read its own records. Locate the entry point, identity source, place where access is enforced and data returned or logged. Trace the same rule through background and alternate callers when present.

Follow control ownership. Authentication may identify an actor while a repository query enforces record scope. Look for both and inspect ordinary allow/deny tests before describing a missing check. For configuration, cite keys and the code that consumes them without reading or printing credential values.

Use static evidence and existing benign tests that assert protection on synthetic fixtures. Keep live probing, exploit development, vulnerability reproduction and external submission outside this workflow.

For each supported issue, record the source location, expected protection, evidence of the gap, affected data or action, confidence and a practical fix with a defensive verification criterion. Mark an external control as unverified when its implementation is unavailable.
