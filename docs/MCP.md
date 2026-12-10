# Optional MCP integrations

The harness installer configures local instructions, skills and roles. External tools are optional. For a new connection, identify the project task, data that would leave the machine, destination and permissions the user approved. Check existing tools first. Review `codex mcp list` locally and keep authentication configuration out of reports.

| Task | Integration | First check |
| --- | --- | --- |
| Look up OpenAI product or API behavior | The hosted documentation server provides read-only documentation search and retrieval. [OpenAI Docs MCP](https://developers.openai.com/learn/docs-mcp) | Look up one public page using a query free of private project details. |
| Debug a local UI interactively | Use a reviewed version and an isolated test profile with a local fixture. Keep CI coverage in the project's browser test runner. [Playwright MCP](https://github.com/microsoft/playwright-mcp) | Open a fixture page and inspect a visible element. Browser profile and process permissions define what else the tool can access. |
| Inspect an issue, PR or CI result | Choose the intended repository and a read-only toolset and credential scope for review work. [GitHub MCP](https://github.com/github/github-mcp-server) | Read the named repository or PR and confirm its identity. Create or publish only with explicit authorization. |
| Inspect database schemas | Start with the project's existing local client and disposable database. Introduce an MCP server only for a concrete introspection need. | Verify the selected database and schema on synthetic data. Enforce read-only privileges in the database role and set a short query timeout. |

## Example setup for documentation search

Use this example when the documentation server is desired and its registration is authorized. In a shell with the intended Codex CLI selected, check existing names, add the official endpoint if absent, and list the registrations again. If you selected a full executable path in the installation guide, replace `codex` with `& $cli`.

```powershell
codex mcp list
codex mcp add openaiDeveloperDocs --url https://developers.openai.com/mcp
codex mcp list
```

In a fresh session, ask for a public Codex guide and verify the returned page. Listing confirms registration. A successful documentation lookup confirms the server is reachable and usable. For a local process-based server, use its maintainer's installation guide and check the installed command, version and required environment **key names** before registration. [Codex MCP guide](https://developers.openai.com/codex/mcp)

If an integration fails, record the server name, transport, CLI version and a redacted error. Check whether failure occurred during discovery, process startup, authentication or the first tool call. When retiring a connection you own, remove its registration and revoke separately issued credentials at their issuer as applicable.
