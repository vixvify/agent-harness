# Update or roll back a global installation

Use these commands from the harness checkout with the same Codex home, skills root and CLI you selected for installation. The examples assume the working executable is stored in `$cli`. Add the original `-CodexHome` and `-UserSkillsRoot` arguments to **each** command for a custom installation.

```powershell
.\scripts\Install-Global.ps1 -CodexCommand $cli -Update -WhatIf
.\scripts\Install-Global.ps1 -CodexCommand $cli -Update
```

The preview compares source, installed content and hashes in the selected home's `harness-state.json`. Inspect the planned paths and all conflict messages before applying. A run can apply clean updates while preserving individual conflicts.

| Observed state | Action |
| --- | --- |
| Local and incoming bytes already match | Establish or retain their SHA-256 baseline. |
| Incoming has changed and installed bytes match the recorded baseline | An explicit update can replace the owned file after backup. |
| Installed bytes changed or a tracked file was locally deleted | Preserve local state and report a conflict. Compare with the repository and merge deliberately. |
| A differing file predates the ownership ledger | Preserve it. Review and reconcile before establishing a baseline. |
| A previously managed skill or role disappears upstream | Report the retired path and retain its local copy and baseline for a reviewed decision. |
| Maintainer edited text surrounding the policy markers | Compare and update only the marked block. Preserve surrounding instructions. |
| Config already mentions agents or limits were previously installed | Review the fragment manually. Configuration limits are an initial merge, outside routine payload synchronization. |

An applied transaction creates a private run directory below `<CodexHome>/harness-backups/` containing original changed files and a receipt with before/after hashes. Keep the printed run identifier. A normal transaction failure attempts to restore already-applied changes and reports any path requiring manual recovery.

```powershell
$run = Read-Host 'Run identifier printed by the installer'
.\scripts\Install-Global.ps1 -CodexCommand $cli -RollbackRun $run -WhatIf
.\scripts\Install-Global.ps1 -CodexCommand $cli -RollbackRun $run
```

Rollback verifies receipt roots, backup integrity and the current file hash. If a target no longer matches either recorded state, inspect the later edit before trying recovery. Files introduced by that run can be removed when their hashes match. Older backups without a receipt require a reviewed manual restoration. Never publish receipts, configuration backups or private diagnostics.

To update project instructions, stage a new overlay in an empty temporary directory and compare it with the project's adopted files. See the [installation and staging guide](../README.md#install-on-windows).
