---
name: project-bootstrap
description: "Adapt a staged harness overlay to a new or existing repository using verified project commands and boundaries."
---

# Project Bootstrap

Identify the target repository, staged template directory and documentation scope. If staging from the harness checkout, use its Stage-Project.ps1 with a new or empty destination. Choose the primary stack from manifests and runtime entry points. A monorepo may need local rules in package subtrees.

1. Inventory existing root and nested instructions, manifests, lockfiles, CI jobs, entry points, tests and migration ownership. For each candidate command record the working directory, prerequisites and where the command was found.
2. Trace one ordinary user flow to a real module and test. Identify a project-specific invariant, who enforces it and a consequence if it breaks. For an empty project, record confirmed decisions as planned and leave implementation claims open.
3. Compare staged files with the target. Merge useful guidance into existing docs, omit irrelevant topics and check relative links. Review project-local skills and agent definitions individually before adoption. Preserve unrelated instructions and user edits.
4. Verify the documented commands that can run locally in scope. Record which were only found in CI and why. Summarize the paths adopted, source evidence and remaining questions.

When adopting coding standards, compare the overlay with existing contributor guidance, the effective compiler and lint configuration, and a representative source file. Keep the short rule in the applicable AGENTS.md and merge detailed examples into the project's existing standards page when available. If the template requests a stricter rule, identify it as proposed until adopted. Record whether CI enforces it and which paths it covers. Existing violations do not imply permission for a repository-wide rewrite.

A bootstrap changes harness and documentation paths. Keep application changes and live environment setup separate from adoption.
