# Experiment ledger

Keep one record per attempted comparison, including unsuccessful or stopped runs. Distinguish a proposed run from a completed measurement. Link the [dataset record](DATASET.md) and the produced [model artifact](MODEL.md) by version when applicable.

| Run and baseline IDs | Hypothesis and changed factor | Code/config, split, seed and budget | Metric, threshold and denominator | Observed result and evidence | Selection or next test |
| --- | --- | --- | --- | --- | --- |
| | | | | | |

Before execution, establish the comparison unit, validation partition, how hyperparameters or prompts may be selected, and how often the final holdout may be observed. Record execution environment, failures and stopping criteria. After execution compare matched examples, inspect representative error categories and identify confounders such as different exclusions or label mappings. Report uncertainty when sample size or stochastic variance changes the interpretation.

State the selection decision and the matching inference fixture to run against the chosen artifact. Missing measurements remain open. Keep aggregate test commands in [testing](TESTING.md).
