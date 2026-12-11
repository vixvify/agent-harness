---
name: implement-feature
description: "Deliver newly requested product behavior or an intentional contract change, including the tests that demonstrate it. Use fix-bug for behavior that already should work."
---

# Implement Feature

Start with a concrete example of what the caller supplies and what the user should see. Identify who can perform it, what happens to existing records, and which parts of the current contract the request changes. Trace a neighboring feature through its route or command, validation, state owner and consumer before choosing where to implement it.

1. Put the rule in the component that owns it. If the UI and API both expose it, verify that the API enforces it and the UI reflects the outcome.
2. Follow the data in both directions. When adding an optional field, for example, check creation, reads of older rows, serialization and the empty UI state. Distinguish omitted, empty and null values where the contract does.
3. For writes that can be retried, locate the transaction or deduplication mechanism and determine the visible state after a partial failure. Reuse established mechanisms.
4. Exercise the real entry point with a representative new case and an existing case that shares the path. Run the affected checks from the project's own scripts.

Report the delivered behavior, any compatibility or migration decision, and the specific boundary exercised by each check.
