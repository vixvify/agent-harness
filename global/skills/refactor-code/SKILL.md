---
name: refactor-code
description: "Improve internal structure while preserving observable behavior. Not for new features or unrequested rewrites."
---

# Refactor Code

1. Identify protected contracts and capture a baseline with existing checks or characterization tests.
2. Change one seam at a time. Keep renames and mechanical moves separate from semantic work where practical. Do not alter public shapes or persistence unless explicitly agreed.
3. Compare tests, public surfaces, and relevant behavior with the baseline. Report what was moved and any unverified contract.
