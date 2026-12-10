---
name: architecture-design
description: "Design a system or substantial change and expose the tradeoffs before implementation."
---

# Architecture Design

1. Separate verified requirements, constraints, and open questions. For an existing system trace runtime entry points, data ownership, and deployment boundaries first.
2. Compare a minimal approach with a plausible alternative. Describe components, data flow, failure modes, permissions, and how the design can be verified or migrated.
3. Deliver a concise recommendation and reversible rollout sequence. Do not modify implementation during design-only work.
