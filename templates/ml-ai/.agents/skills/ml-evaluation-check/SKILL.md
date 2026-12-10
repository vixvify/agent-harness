---
name: ml-evaluation-check
description: "Assess comparability of ML results, split isolation and parity between evaluation and inference from recorded artifacts."
---

# ML evaluation check

Use this read-only audit when existing results support a comparison or deployment claim. For planning or running a new candidate, use [ML experiment workflow](../ml-experiment-workflow/SKILL.md).

Identify the experiment revision, data and split manifests, grouping unit, model artifact, preprocessing and metric implementation. Record the denominator, aggregation, decision threshold and where checkpoint or threshold selection occurred.

Compare baseline and candidate on those dimensions before interpreting a score delta. A changed split or a switch from per-example to per-subject averaging can change the reported metric even with identical predictions. Describe which comparison is supported and which would require a matched evaluation.

Check split assignment at the grouping unit and fit-time transforms against the training split. Trace a permitted synthetic example through offline preprocessing and the serving loader, including label order, shape and threshold. Record what was inspected and what was actually executed.

Report evidence, confounders and the smallest missing artifact or check. Stay within approved local data and compute. Keep downloads, external inference and training outside the review, and avoid clinical fitness claims from an exploratory benchmark.
