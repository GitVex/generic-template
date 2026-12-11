GitHub Copilot reads `AGENTS.md` and skills from `.agents/skills/`.

Register CodeGraph in the Copilot CLI with `/mcp add`, or add a `codegraph` server to `~/.copilot/mcp-config.json` with command `codegraph` and args `["serve", "--mcp"]` (on native Windows, command `cmd` and args `["/c", "codegraph", "serve", "--mcp"]`). In VS Code, add the same server to `.vscode/mcp.json`. Restart the session afterwards.
