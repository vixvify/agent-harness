---
name: architecture-design
description: "Design a system boundary or substantial change and compare implementation options before coding."
---

# Architecture Design

Establish the decision to make, who consumes the result, which constraints are binding and what can change later. Trace one existing request or job from entry point to data owner. Cite the modules, contracts and deployment units that constrain the design.

Compare the smallest viable change with a credible alternative on the dimensions that affect this decision. For example, moving a write into a worker changes when the user sees completion, who retries it and how duplicate processing is handled. Explain those effects using the project's existing failure and recovery mechanisms.

Describe the proposed flow, ownership of state, contract changes and behavior during partial failure. For a migration, identify which reader and writer versions may coexist, how to recognize success and the last point where rollback is safe. Label unverified traffic or capacity assumptions explicitly.

Deliver a decision the maintainer can implement: preferred option, tradeoff accepted, first independently verifiable step and the evidence that would change the choice. Keep design-only work in the requested artifact.
