---
name: ml-evaluation-check
description: "Check whether an ML result is comparable and whether evaluation matches inference. Not for training, deployment, or clinical validation."
---

# ML evaluation check

1. Pin source revision, checkpoint, data/split version and metric definition from explicit evidence. Record thresholds, grouping unit and preprocessing.
2. Check that evaluation subjects are held out, and threshold and checkpoint selection used validation only. Identify any artifacts, data access, runtime, or compute assumptions.
3. Trace the serving loader and preprocessing. Distinguish offline scores from serving behavior. Do not download data/weights or use external inference without approval.
4. Report verified comparisons, test limits, and clearly labeled unknowns. For exploratory or educational work, do not extrapolate to clinical fitness.
