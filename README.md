# Agent Harness

Personal, local-first Codex setup. This repository contains instructions and templates, not applications, account settings, credentials, or service connections.

## Checklist

1. Verify the Codex CLI and desktop surface used on this machine, `CODEX_HOME`, and user skill paths. Inventory collisions by filename and agent/skill name. Inspect settings without printing secret-bearing values.
2. Preview the global changes. Back up existing user instructions and configuration locally before editing.
3. Verify Codex can parse the existing and merged configuration. Start a fresh session and check instruction, skill, and custom-agent discovery where supported.
4. Stage every project overlay in an isolated directory. Test refusal to overwrite an existing directory.
5. Review optional connectors separately. Nothing is installed or connected by this repository.
6. Track the portable files in a local Git repository. Do not stage, commit, push, or publish without permission.

## Install on Windows

Use an existing Codex CLI that supports `features list`. No package manager or admin permissions are required. Open PowerShell at the root of this repository. Change `-CodexCommand` if the installed CLI is only available by its full executable path.

```powershell
.\scripts\Install-Global.ps1 -WhatIf
.\scripts\Install-Global.ps1
```

The installer respects `CODEX_HOME` (default `$HOME/.codex`). It appends a marked English block to the effective global instruction file, installs only missing skill and agent files, and preserves existing user files. An existing nonempty override keeps precedence. Current local clients discover personal skills under `$HOME/.agents/skills`; the legacy Codex-home folder is checked for matching folders before installation. Check for semantic name collisions under other filenames, and reconcile them before installing. Model, approval, sandbox, credentials, MCP servers and existing agent settings are not overwritten.

The default agent limits are four parallel children and one delegation level. The installer only adds the table when the existing config does not mention `agents`; if a pre-existing table or ambiguous text is detected, merge manually or use `-SkipConfig`. A CLI parse check is not proof of desktop discovery. Restart Codex and verify the selected workspace can see `$implement-feature` and the named roles before relying on them.

Existing files that change are backed up under `CODEX_HOME/harness-backups` before writes. This backup is private and may contain prior configuration values. Never include it in this repository, an attachment, or a public diagnostics log. On a normal installer error, changed files are rolled back; for manual recovery, restore the indicated originals and remove only harness-added files that you have reviewed. Repeat runs leave installed files alone; intentional updates to an existing managed block or differing skill/agent are reviewed merges, not automatic replacements.

## Project overlays

| Stack | Key focus |
| --- | --- |
| base | Commands, system boundaries, tests and project constraints |
| nextjs | Server/client boundaries, route contracts and rendering |
| nestjs | Modules, dependency injection and request lifecycle |
| express | Middleware order, app/server split and HTTP tests |
| go | Package boundaries, context, error and test conventions |
| python | Environment, entry points and reproducible tests |
| ml-ai | Dataset provenance, split leakage, metrics and serving contract |
| fullstack-monorepo | Package graph, shared contracts, migration and CI order |

```powershell
.\scripts\Stage-Project.ps1 -Stack nextjs -Destination (Join-Path $env:TEMP 'my-nextjs-overlay')
```

Stage in a new or empty directory. For an existing project, do not copy this overlay over the checkout. Invoke `$project-bootstrap` with the staging path. Ask Codex first to map actual entry points, package scripts, CI, schema/migrations, domain invariants and existing nested instructions, then propose only evidence-backed documentation changes. Review the diff before adopting. Replace prompts only with verified facts; leave unverified facts out. For a new project with no code, label decisions as planned rather than implemented.

See [MCP options](docs/MCP.md) and [validation](docs/VALIDATION.md). Official Codex references: [AGENTS.md](https://developers.openai.com/codex/guides/agents-md), [skills](https://developers.openai.com/codex/skills), [subagents](https://developers.openai.com/codex/subagents), [configuration](https://developers.openai.com/codex/config-reference), [MCP](https://developers.openai.com/codex/mcp).

Custom role scopes are instructions, not a new security boundary. Current Codex subagents inherit the primary session's permissions; use a genuinely read-only parent sandbox for enforced read-only work.
