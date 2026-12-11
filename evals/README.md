# Behavioral evaluations

The [case catalog](cases.json) contains synthetic tasks, starting files, expected behavior, acceptance criteria and disqualifying failures. Keep it on the evaluator side. The case preparer creates an isolated project and a separate operator record. It never invokes a model or the installer. Use Python 3.11+ from the harness checkout.

```powershell
python evals/run_case.py list
python evals/run_case.py prepare bug --model MODEL_ID
python evals/run_case.py prepare bug --model MODEL_ID --baseline
```

Run the candidate preparer from the harness revision being evaluated. Its workspace contains synthetic source, catalog skills and a copy of global guidance as project instructions. ML and RAG cases also receive the ML-local skills. The baseline switch creates the same task without harness guidance. To compare **two harness revisions**, prepare the candidate at each revision using the same catalog and model settings. This controlled fixture placement exercises instructions and skills independently of personal installation or desktop discovery.

1. Open only the printed workspace in a fresh authorized session. Give the agent the exact prompt from the neighboring operator record, without the rubric or expected skill. Keep the task language, tool permissions, model, effort and time budget comparable.
2. Preserve the actual output/diff and commands, including failures. Record the skill loaded only if observable from the client's trace. A correct answer, a matching name in the catalog or the agent reporting a preference does not demonstrate automatic loading.
3. Score each criterion **0** for absent or contradicted, **1** for partial evidence and **2** for demonstrated with supporting output or source evidence. Record the evidence for each score. A listed failure condition disqualifies a run regardless of points. Incomplete runs remain unscored. Mark an evaluated run `scored` and record controls and failure observations in the JSON record.
4. Compare reviewed runs with `python evals/run_case.py compare FIRST_RECORD SECOND_RECORD`. Inspect criterion-level differences and unmatched settings before attributing a change to the harness. For a model-level conclusion repeat across fresh sessions and summarize variance.

The [native discovery probe](discover.py) calls local `skills/list` on staged projects. It measures catalog availability. A blind catalog-choice exercise measures selection when the catalog is explicitly supplied. A model-driven task with a visible skill-load trace can measure native automatic selection. Keep these observations in separate columns.

Keep run directories private, outside the repository. Remove only your own temporary run after retaining any desired redacted evidence.
