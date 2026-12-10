---
name: code-review
description: "Review a specified change for correctness, compatibility, and missing tests without editing it."
---

# Code Review

1. Confirm the comparison base and inspect actual changed behavior plus affected call sites.
2. Prioritize defects with observable consequences over style. Identify the trigger condition and user impact without giving exploit instructions.
3. Return severity-ordered findings with file and line references, then test gaps. If none are supported, state that and note unreviewed areas.
