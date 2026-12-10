# Validation

The PowerShell harness test uses a temporary Codex home, test skills root and isolated staging paths. It never uses real credentials or a project checkout.

```powershell
.\tests\Test-Harness.ps1
```

Before first global install, inventory active user overrides and independently verify that there is no other registered skill or role with the same name. Use a fresh Codex session rooted in an isolated folder after installation. Check that the harness global block is recognized, the personal skill is listed, and a read-only role can be selected. Do not run automated smoke prompts against existing projects. Record actual desktop and CLI versions independently, and distinguish discovery from schema or syntax checks.

When comparing or migrating files, preserve the original byte prefix of user settings. A configuration parser result does not prove GUI behavior. If the CLI accepts legacy keys but does not expose the expected capability, inspect the installed version's official source/reference instead of reconfiguring approvals or installing an update automatically.
