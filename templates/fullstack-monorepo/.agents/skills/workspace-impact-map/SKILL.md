---
name: workspace-impact-map
description: "Map affected packages and contract checks for monorepo changes before running broad checks. Not a release workflow."
---

# Workspace impact map

1. Read workspace manifests, project references, CI filters and the changed files. Map changed packages to direct and transitive consumers.
2. Identify explicit seams: generated code, shared schema, browser/API calls, migrations and deployment order. Check the sources of truth for each.
3. Propose the smallest package-level check set plus at least one check at an affected seam, using only discovered commands. Record any cases the CI filters miss.
4. Report scope, check evidence and assumptions; do not execute releases or rewrite shared contracts.
