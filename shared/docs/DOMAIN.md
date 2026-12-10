# Domain behavior

Use this page for rules that determine whether an operation is valid. Name the actors and entities in the project's own vocabulary. Cite the authoritative implementation, test, or confirmed product decision. Mark a disagreement between them as an open decision.

| Entity or value | Identity and lifecycle | Who can change it | Evidence |
| --- | --- | --- | --- |
| | | | |

## Transition to document

Pick a change a user or job can make. Record the starting state, command, permitted actor, guard, resulting state, durable side effects and what happens on repetition. State the outcome of an invalid transition, including whether any write occurs.

| From | Event | Required condition | To | Rejection or retry outcome | Source/test |
| --- | --- | --- | --- | --- | --- |
| | | | | | |

Identify which component enforces each cross-record invariant under concurrency. A rule such as “at most one active reservation” would need evidence from the actual write path and storage constraint before becoming a project fact. Keep routing, dependency diagrams and transport field definitions in their existing topic pages.
