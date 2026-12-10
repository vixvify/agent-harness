---
name: ml-experiment-workflow
description: "Plan or run a scoped ML experiment with a matched baseline, controlled selection criteria, reproducible configuration and an inference check."
---

# ML experiment workflow

Use for a new hypothesis, candidate model, hyperparameter choice or optimization. For read-only assessment of an existing performance claim, use [ML evaluation check](../ml-evaluation-check/SKILL.md). Follow the user's requested mode. Planning can finish with a run plan, while execution requires the assigned data, runtime and compute scope.

## Workflow

1. Define the decision and acceptance rule before changing the model. Choose a baseline, metric and unit of aggregation tied to that decision. Identify dataset and split versions, grouping, inclusion criteria and any latency, memory or cost bound.
2. Specify what changes and what stays fixed between runs. Choose the validation selection rule, hyperparameter search space and stopping budget, including how ties or failed trials are handled. Keep final holdout access after selection.
3. For an authorized run, begin with a small local smoke input. Capture command, revision, resolved config, seed, runtime, split and artifact/checkpoint IDs. Select the candidate on the designated validation data and account for early stopping and threshold selection. Record failed trials and changes of plan.
4. Compare metrics over matched samples. Inspect error slices and sample counts, including where the candidate regresses. For a stochastic result, record variance when available and distinguish measured differences from uncertainty.
5. Load the selected artifact through the project's inference path with its label map, transforms and threshold. Compare shapes and decisions against offline behavior on a permitted fixture.

## Verification and output

Deliver the hypothesis, baseline/candidate configuration, selection rule and comparison, error analysis, reproducibility manifest and inference evidence. Identify the conditions under which the choice would change. Label planned experiments, completed runs and unavailable evidence individually. A successful smoke run establishes executable wiring only. Reuse the project's experiment record when an artifact is requested.
