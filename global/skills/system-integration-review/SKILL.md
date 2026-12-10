---
name: system-integration-review
description: "Review one cross-service request, event or background job for contract compatibility, delivery semantics and user-visible consistency."
---

# System integration review

Use for an existing interaction that spans independently deployed producers, consumers, caches or workers. Trace one user-visible operation. A file or dependency graph alone cannot establish runtime delivery behavior.

## Workflow

1. Follow the operation through caller, transport, consumer, durable state and subsequent read. Record the actual schema/version, identity context, success meaning and system of record at each handoff. Check a previously deployed consumer or stored message shape when the contract changes.
2. Locate commit, enqueue, acknowledgment and invalidation in their actual order. Identify who owns the timeout and retry budget, how attempts are identified, and when a duplicate, stale version or out-of-order delivery becomes observable.
3. Choose failure windows that affect this operation. For a committed write followed by a timeout, follow what a caller retry does to durable records and secondary effects. For cache invalidation, identify the stale read window, its owner and the event or bound that restores freshness.
4. Inspect reconciliation of partial success. Look for existing deduplication, conditional writes, durable handoff, checkpoints or compensation only when required by the agreed invariant. Trace how an operator links a request, job attempt and durable result using non-sensitive telemetry.

## Verification and output

For each material handoff record producer/consumer, expected invariant, concrete evidence, and outcome for normal completion and one applicable failure window. Use existing contract tests, synthetic events or a disposable adapter to check final state and side-effect counts after retry. Mark external delivery guarantees, maximum staleness and convergence as unknown where evidence ends. Deliver prioritized findings with the smallest correction and a verification criterion. Keep a review request read-only.
