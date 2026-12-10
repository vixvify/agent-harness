# Agent Harness

A personal Codex setup for engineering work on Windows. Install the global instructions and skills once per user. Stage a project overlay separately when you want instructions grounded in a particular codebase. The repository contains the source for both operations.

## Install on Windows

Open PowerShell at the root of this checkout. Use PowerShell 5.1 or later with `Get-FileHash` available and a working Codex CLI that supports `features list`. If the CLI is missing, install it using the Windows option in the [official Codex CLI guide](https://developers.openai.com/codex/cli).

### 1. Select the CLI

```powershell
Get-Command Get-FileHash
Get-Command codex -All | Select-Object Name, Source
$cli = (Get-Command codex -CommandType Application,ExternalScript | Select-Object -First 1).Source
& $cli --version
```

Continue when the last command prints a CLI version and exits successfully. If the first match is an npm shim with no active Node version, select a working executable from the list. For example, if `codex.exe` is listed, use the following in the same shell.

```powershell
$cli = (Get-Command codex.exe -CommandType Application | Select-Object -First 1).Source
& $cli --version
```

### 2. Test and preview

```powershell
.\tests\Test-Harness.ps1 -CodexCommand $cli
.\scripts\Install-Global.ps1 -CodexCommand $cli -WhatIf
```

The test exercises installation under temporary paths. The preview lists planned global destinations and files that need manual reconciliation. Review registered skill and role names as well as filenames. A differently named file or a plugin can expose a conflicting name that the installer cannot detect.

### 3. Apply and verify

```powershell
.\scripts\Install-Global.ps1 -CodexCommand $cli
```

On a fresh install, look for `Applied ... file changes`. On a repeat run, review the preservation notices and `No file changes are needed.` Restart Codex, open a fresh chat in a scratch directory and select `$implement-feature` by name. Check for the `architect` role on a client that supports custom agents. File installation, CLI configuration parsing and discovery in a particular client are separate checks. [Validation and troubleshooting](docs/VALIDATION.md)

| Installed content | Default destination and merge behavior |
| --- | --- |
| [Global instructions](global/AGENTS.md) | A marked block appended to the nonempty `AGENTS.override.md`, otherwise to `AGENTS.md`, under the selected Codex home. |
| [11 personal skills](global/skills) | Missing files copied to `$HOME/.agents/skills/<name>/`. A same-name folder under the selected Codex home's `skills/` skips the whole legacy skill. |
| [8 custom roles](global/agents) | Missing TOML files copied into `agents/` under the selected Codex home. Read-only role instructions rely on session permissions for enforcement. |
| [Agent limits](config/agent-limits.toml.example) | Appends `[agents]` with `max_threads = 4` and `max_depth = 1` only when the config has no standalone word `agents`, including comments. |

The Codex home defaults to `CODEX_HOME` when set, otherwise `$HOME/.codex`. Use `-CodexHome` to select a different configuration root and `-UserSkillsRoot` to select the personal skills destination. Set both for an isolated copy. A custom copy destination is useful for testing and may be outside the client's discovery paths. Use `-SkipConfig` on both preview and apply to omit the agent-limits edit. The installer checks CLI config parsing before and after applying a nonempty plan.

## Use a skill

Invoke a skill in a Codex chat with its dollar-prefixed name and a concrete target. For example, “$fix-bug เมื่อบันทึกแล้วเปิดหน้าเดิม ข้อมูลกลับเป็นค่าเก่า ช่วยไล่จากหน้าแก้ไขถึงจุดอ่านข้อมูลและเพิ่ม regression test” gives the agent both a visible failure and a path to verify.

| Task | Global skills |
| --- | --- |
| Adopt instructions or decide a design | [project-bootstrap](global/skills/project-bootstrap/SKILL.md), [architecture-design](global/skills/architecture-design/SKILL.md) |
| Change behavior or structure | [implement-feature](global/skills/implement-feature/SKILL.md), [fix-bug](global/skills/fix-bug/SKILL.md), [refactor-code](global/skills/refactor-code/SKILL.md) |
| Verify behavior or review a diff | [write-tests](global/skills/write-tests/SKILL.md), [code-review](global/skills/code-review/SKILL.md) |
| Review a specific concern | [database-review](global/skills/database-review/SKILL.md), [performance-review](global/skills/performance-review/SKILL.md), [security-review](global/skills/security-review/SKILL.md) |
| Prepare a review handoff | [create-pr](global/skills/create-pr/SKILL.md) |

## Where coding rules belong

| Scope | Where to maintain it | Example |
| --- | --- | --- |
| A personal convention across repositories | [Global instructions](global/AGENTS.md) | Preserve public contracts and verify through an affected entry point. |
| A rule for everyone working in one project | Project `AGENTS.md` with details in `docs/CODING_STANDARDS.md` | In TypeScript code, disallow new explicit `any` and validate external inputs before use. |
| A rule for one package | The nearest package `AGENTS.md` and its package configuration | Browser packages must keep server-only imports out of the client bundle. |
| A check that can run automatically | The project's existing compiler, linter, formatter, tests and CI | Enable the explicit-any lint rule at error level and run lint in CI for the affected files. |
| A procedure used for one kind of task | The relevant `SKILL.md` | A review traces a changed contract into its callers and reports a concrete consequence. |

Every overlay carries its own coding standards so the staged directory is usable on its own. Start with the stack's defaults, preserve existing team decisions, and record the exact checks available in the target project. For TypeScript, `noImplicitAny` diagnoses implicit types and `@typescript-eslint/no-explicit-any` catches written uses such as `as any`. Verify the effective settings for the files in question. [TypeScript compiler option](https://www.typescriptlang.org/tsconfig/noImplicitAny.html) · [typescript-eslint rule](https://typescript-eslint.io/rules/no-explicit-any/)

## Adopt a project overlay

Choose the stack containing the primary application boundary. Each overlay is self-contained. The staging script also copies any project-local `.agents/skills` and `.codex/agents` supplied by that template.

| Stack | Primary evidence to capture |
| --- | --- |
| [base](templates/base/AGENTS.md) | Entry point, command scope, domain rule and test |
| [nextjs](templates/nextjs/AGENTS.md) | Router, rendering boundary and freshness after a mutation |
| [nestjs](templates/nestjs/AGENTS.md) | Bootstrap, provider ownership and request lifecycle |
| [express](templates/express/AGENTS.md) | Router mounts, middleware order and session behavior |
| [go](templates/go/AGENTS.md) | Package, context, transaction and shutdown ownership |
| [python](templates/python/AGENTS.md) | Interpreter, package entry point and installed-artifact checks |
| [ml-ai](templates/ml-ai/AGENTS.md) | Split isolation, comparable evaluation and inference parity |
| [fullstack-monorepo](templates/fullstack-monorepo/AGENTS.md) | Package graph, generated contracts and release compatibility |

From the harness checkout, stage the selected overlay in a fresh directory.

```powershell
$stage = Join-Path $env:TEMP ('nextjs-overlay-' + [guid]::NewGuid().ToString('N'))
.\scripts\Stage-Project.ps1 -Stack nextjs -Destination $stage -WhatIf
.\scripts\Stage-Project.ps1 -Stack nextjs -Destination $stage
$stage
```

Open the target project in Codex and give it the printed path. Example request to paste into chat (replace the bracketed path):

> $project-bootstrap ใช้ overlay ที่ [staging path] กับโปรเจกต์นี้ อ่าน AGENTS.md เดิม, lockfile, scripts และ CI ก่อน แล้วรวมเฉพาะคำสั่งและข้อกำหนดที่ยืนยันได้ลงในเอกสาร ตรวจลิงก์และรายงานว่ารันคำสั่งไหนผ่านแล้ว

For an existing checkout, reconcile overlapping files individually and inspect the diff. For a new project, keep confirmed plans distinct from implemented behavior. The template pages describe which evidence to collect. An install command for the target application belongs there only after its dependency manager and working directory have been established.

## Update or recover

Rerun the preview after updating this checkout. The installer preserves an existing complete instruction block and differing skill or role files. Compare those files with their sources above and merge intended changes manually. Back up the current installed versions before a manual merge. Project overlays are updated by staging a new copy and comparing it with the project's adapted docs.

The installer saves originals of existing files it changes under `<CodexHome>/harness-backups/<run>/`. A normal apply failure triggers rollback. For manual recovery, inspect the warning and backup, compare against any edits made since installation, then restore the affected originals. New files have no backup entry. Use the preview or apply output to identify newly installed files before removing any. Keep backups private because they may contain prior configuration.

For external integrations, see [optional MCP setup](docs/MCP.md). For Codex discovery rules, see the [skill guide](https://developers.openai.com/codex/skills) and [instruction guide](https://developers.openai.com/codex/guides/agents-md).
