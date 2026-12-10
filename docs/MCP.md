# Optional MCP servers

No entries here are active. Inspect installed servers with `codex mcp list`, without printing their authentication configuration. Obtain separate approval before installing server software, connecting accounts, or authorizing new access. Do not send repository content or private data to a new provider without explicit approval.

| Need | Recommendation | Least-privilege start |
| --- | --- | --- |
| Documentation | [OpenAI Docs MCP](https://developers.openai.com/api/docs/docs-mcp) for Codex and OpenAI. For other stacks, use official upstream docs without another connector first. | Docs-only endpoint; do not send code or secrets in queries. |
| Browser | [Microsoft Playwright MCP](https://github.com/microsoft/playwright-mcp) for exploratory local UI debugging; retain existing Playwright CLI tests for CI. | Pin a reviewed version. Use an isolated browser profile, local test targets, and no saved credentials. Do not treat origin allowlists as isolation. |
| GitHub | [Official GitHub MCP](https://github.com/github/github-mcp-server) for issue, PR, and CI context if built-in tools or the existing CLI are insufficient. | Prefer read-only mode and a restricted repository scope; no pushes, PR creation or admin actions without separate approval. |
| Database | Start with existing `psql` against a local fixture DB. Evaluate an MCP server only if schema introspection warrants it. | Use a separate read-only DB role on synthetic/dev data, short timeouts and scoped schemas. No production DSNs. Enforce privileges in PostgreSQL, not in prompts. |

Suggested order: documentation first if repeatedly needed, then browser debugging, then GitHub. Defer Database MCP until a concrete use case needs it.
