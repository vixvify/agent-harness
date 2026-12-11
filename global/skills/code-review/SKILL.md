---
name: code-review
description: "Inspect a specified change and report correctness, compatibility and test gaps. Use for findings-only requests, including reviews of bug fixes or new tests. Keep files unchanged."
---

# Code Review

Resolve the comparison first. A branch comparison should use the intended base and head. A working-tree review may include staged, unstaged and relevant untracked files. Note which were inspected. Read the surrounding implementation, callers and tests for each changed contract.

Prioritize failure cases a maintainer can act on. Trace an input or state through the changed line to its consequence. Check existing data, error paths, concurrency or backwards compatibility where the diff changes those assumptions. Verify that a suspected defect is introduced or materially affected by this change.

For each finding, give the smallest useful file/line reference, triggering conditions, observable impact and a correction direction. Order by impact and likelihood. Keep open questions and test gaps separate from confirmed defects. Example of a useful distinction: an untested fallback is a gap until the implementation shows how it produces an incorrect result.

Keep review-only work read-only. If there are no supported findings, state the comparison and which behaviors or checks remain unverified.
