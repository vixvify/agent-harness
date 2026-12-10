---
name: refactor-code
description: "Restructure existing code while preserving behavior that callers, stored data and integrations depend on."
---

# Refactor Code

Identify the seam to simplify and the reason it matters, such as the same rule diverging across callers. Inventory its importers, public exports, configuration keys and serialized forms. Capture the relevant baseline with existing checks. If those miss a relied-on behavior, characterize it at the public entry point.

Move one responsibility at a time. When consolidating similar branches, compare their defaults, ordering, error mapping and side effects before sharing the implementation. For an async path, preserve when work is awaited and when failures become visible.

Check old call sites and any import path used by external consumers. Compare the same inputs and outputs before and after, including a failure case. If the refactor uncovers a behavior change the user has not requested, record it separately.

Summarize what now owns the logic and what evidence covers compatibility. Identify any external consumer that could only be checked by inspecting its contract.
