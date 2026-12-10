---
name: fix-bug
description: "Diagnose and repair a reported incorrect behavior. Not for feature work or vulnerability reproduction."
---

# Fix Bug

1. Establish expected versus observed behavior and identify the failing boundary using a safe local case or supplied evidence.
2. Trace the first incorrect value or decision; repair the root cause without broad cleanup. Add a regression test that would fail before the change when feasible.
3. Verify the reported case and adjacent behavior. Separate confirmed causes from hypotheses and say what could not be reproduced.
