---
name: workspace-impact-map
description: "Map a monorepo diff to affected packages, consumers and contract checks before choosing a test scope."
---

# Workspace impact map

Resolve the diff and map each changed path to its package using workspace declarations. Inspect package exports, dependency manifests, project references and CI path filters. A root lockfile, generator or shared compiler setting may affect packages beyond its directory.

Walk from the changed producer to direct and transitive consumers. Include runtime-only seams such as a generated API client, a worker reading events or services sharing a migration. Cite the import, schema, generation task or contract test that establishes each edge.

Produce a compact map with changed path, owning package, consumer, compatibility risk and check command with working directory. Add one check at each materially changed seam. If no such test exists, record the gap and what observable behavior it would cover. Distinguish proposed checks from executed results.

Flag deployment ordering where mixed versions matter. Keep release actions and contract rewrites outside mapping work.
