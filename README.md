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
| [Personal skills](global/skills) | Missing files copied to `$HOME/.agents/skills/<name>/`. A same-name folder under the selected Codex home's `skills/` skips the whole legacy skill. |
| [8 custom roles](global/agents) | Missing TOML files copied into `agents/` under the selected Codex home. Read-only role instructions rely on session permissions for enforcement. |
| [Agent limits](config/agent-limits.toml.example) | Appends `[agents]` with `max_threads = 4` and `max_depth = 1` only when the config has no standalone word `agents`, including comments. |

The Codex home defaults to `CODEX_HOME` when set, otherwise `$HOME/.codex`. Use `-CodexHome` to select a different configuration root and `-UserSkillsRoot` to select the personal skills destination. Set both for an isolated copy. A custom copy destination is useful for testing and may be outside the client's discovery paths. Use `-SkipConfig` on both preview and apply to omit the agent-limits edit. The installer checks CLI config parsing before and after applying a nonempty plan.

## Use a skill

Invoke a skill by its dollar-prefixed name and a concrete target, or describe the desired outcome in ordinary language. Choose the primary workflow by the change the user wants.

| Request | Primary skill | Deliverable |
| --- | --- | --- |
| An expiring coupon stops working a day early. Fix it and cover the boundary. | `fix-bug` | Correct existing behavior and demonstrate the regression. |
| The expiry fix is already in place. Add coverage for the last valid day. | `write-tests` | Change tests and fixtures for the supplied implementation. |
| Support stacking two coupons and add tests for the new rule. | `implement-feature` | Deliver the new contract and its tests together. |
| Review the coupon diff for regressions and missing tests. Report findings only. | `code-review` | Return evidence and test gaps with source locations. |

| Task | Global skills |
| --- | --- |
| Adopt instructions or decide a design | [project-bootstrap](global/skills/project-bootstrap/SKILL.md), [architecture-design](global/skills/architecture-design/SKILL.md) |
| Change behavior or structure | [implement-feature](global/skills/implement-feature/SKILL.md), [fix-bug](global/skills/fix-bug/SKILL.md), [refactor-code](global/skills/refactor-code/SKILL.md) |
| Verify behavior or review a diff | [write-tests](global/skills/write-tests/SKILL.md), [code-review](global/skills/code-review/SKILL.md) |
| Review a specific concern | [database-review](global/skills/database-review/SKILL.md), [performance-review](global/skills/performance-review/SKILL.md), [security-review](global/skills/security-review/SKILL.md) |
| Prepare a review handoff | [create-pr](global/skills/create-pr/SKILL.md) |
| Diagnose a failing build, container, CI job or deployment | [devops-debugging](global/skills/devops-debugging/SKILL.md) |
| Review a multi-service flow, retry or partial failure | [system-integration-review](global/skills/system-integration-review/SKILL.md) |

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

For a new project, consult the optional [folder structure examples](examples/folder-structures/README.md) to compare layouts. They stay in this repository when staging an overlay. Record the chosen paths in the project’s own architecture guide after adoption.

Choose the stack containing the primary application boundary. Stage-Project combines the stack with the [shared project documentation](shared/docs) into a self-contained directory. It stages the [session review skill](shared/web/.agents/skills/auth-session-review/SKILL.md) for Next.js, NestJS, Express, Elysia and full-stack workspaces. Pass `-IncludeWebAuth` for a Go, Python or other service that also owns web sessions.

Use the staged project instruction file to choose the relevant page. Domain rules, developer setup, known failures and ADRs have one shared source. The [ML project guide](templates/ml-ai/AGENTS.md) routes dataset work, training runs, artifact contracts and retrieval quality to their own records. Its engineer implements an assigned change and its auditor independently reviews evaluation evidence. Select a custom role only for authorized delegation. Roles inherit the parent sandbox and approval settings. [Codex subagents](https://developers.openai.com/codex/subagents)

| Stack | Primary evidence to capture |
| --- | --- |
| [base](templates/base/AGENTS.md) | Entry point, command scope, domain rule and test |
| [nextjs](templates/nextjs/AGENTS.md) | Router, rendering boundary and freshness after a mutation |
| [nestjs](templates/nestjs/AGENTS.md) | Bootstrap, provider ownership and request lifecycle |
| [express](templates/express/AGENTS.md) | Router mounts, middleware order and session behavior |
| [elysia](templates/elysia/AGENTS.md) | Plugin composition, hook scope, runtime schemas and the adapter serving real requests |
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

> $project-bootstrap Adapt the overlay at [staging path] to this project. Reconcile existing instructions, lockfiles and CI. Document verified commands, check local links and identify which commands actually ran.

For an existing checkout, reconcile overlapping files individually and inspect the diff. For a new project, keep confirmed plans distinct from implemented behavior. The template pages describe which evidence to collect. An install command for the target application belongs there only after its dependency manager and working directory have been established.

## Update or recover

For globals, preview with `-Update -WhatIf`. The installer compares incoming, installed and last recorded hashes before replacing owned content. Review every conflict and use the receipt to preview a rollback. Project overlays are updated by staging a new copy and merging it with the project's adapted docs. [Update and recovery commands](docs/SYNC.md)

For automated checks, use the [validation guide](docs/VALIDATION.md). For repeatable agent tasks and comparison criteria, see [behavioral evaluation](evals/README.md). To check native skill discovery on a local CLI, run `python evals/discover.py` with Python 3.11+, PowerShell and a Codex executable. It reads the installed CLI catalog in disposable projects using local stdio and never sends a model prompt.

For external integrations, see [optional MCP setup](docs/MCP.md). For Codex discovery rules, see the [skill guide](https://developers.openai.com/codex/skills) and [instruction guide](https://developers.openai.com/codex/guides/agents-md).
