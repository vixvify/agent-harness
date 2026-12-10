# Validate an installation

Start at the harness repository root. Select a working CLI as described in the [Windows install guide](../README.md#install-on-windows). The test accepts its full path, so you can check the same executable you intend to use for installation.

```powershell
.\tests\Test-Harness.ps1 -CodexCommand $cli
```

## What a passing harness test establishes

| Step in the temporary fixture | Evidence checked |
| --- | --- |
| Preview | The test skills directory has not been created after `-WhatIf`. |
| First install | Existing config and override text keep their prefix. Eleven personal skill directories and eight global agent files exist. The installer invokes CLI configuration checks. |
| Backup | One backup run exists and the saved configuration matches the fixture content. |
| Repeat install | Config and override hashes match their post-install values. |
| Project staging | All eight overlays produce an `AGENTS.md` in new destinations. Each refuses a second copy over its now-populated destination. |

The fixture supplies a temporary Codex home, skills root and staging directories and cleans them up at exit. The expected final line starts with `PASS: preview, backups, install, idempotence`. The test exercises the installer and staging script. It does not launch a desktop chat, exercise each skill's reasoning or simulate a failed rollback.

## Check discovery after a personal install

1. Note the selected Codex home, skills root and exact CLI version. Record the desktop version separately if testing desktop discovery. Use filenames and role/skill names for troubleshooting.
2. Start a fresh chat in an isolated directory. Inspect active instructions or ask which global working language the instructions specify. Compare the answer with the marked block in the effective global file.
3. Look for `$implement-feature` in the skill selector. Inspect its description to distinguish it from other providers' skills with a similar name.
4. On a surface supporting custom agents, check that `architect` is available. If exercising it, request an explicitly read-only summary of a synthetic fixture and verify the actual session permissions.
5. For a project-local skill, use a scratch project containing the adopted overlay. For example, the Next.js overlay includes `nextjs-rendering-review` under `.agents/skills`. Check from that project in a new session.

## Troubleshooting by symptom

| Observation | Next check |
| --- | --- |
| CLI fails before any planned paths appear | Run the selected executable with `--version` directly. Use `Get-Command codex -All` to distinguish a broken npm shim from a working CLI. Pass the working path to the test and installer. |
| PowerShell cannot resolve `Get-FileHash` | Open a normal PowerShell session and run `Get-Command Get-FileHash`. If the current shell has mismatched module paths, use a working PowerShell 7 session and repeat the fixture. |
| `features list` rejects the selected config | Verify the selected CLI and Codex home. Inspect the TOML locally and compare it with the backup when present. The installer suppresses native diagnostics to protect private config values. |
| The policy block or an existing skill stayed at an older version | Follow the manual merge procedure in the README. A legacy skill directory causes the entire same-name personal skill to be skipped. |
| Agent limits were skipped | Inspect the existing config locally for the word `agents`, including comments. Compare the existing table with the example and merge only the intended keys. |
| Staging refuses the destination | Choose a new or empty directory without symlink or junction components. A hidden file also makes a folder nonempty. |
| Files exist but the client cannot find them | Check the client, directory, effective home, instruction override and discovery roots. Look for name collisions and reopen the session before altering configuration. |

Record results as the check, environment, observed outcome and remaining limit. For example, a successful fixture run verifies file handling and CLI parsing. Record desktop discovery separately once you have observed it.
