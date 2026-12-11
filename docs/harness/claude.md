Claude Code (v2.1.277 or later) reads `AGENTS.md` directly when there is no `CLAUDE.md`, and skills from `.claude/skills/`. If a session can't read `AGENTS.md`, or you have an older version, add a `CLAUDE.md` containing `@AGENTS.md`. `.claude/settings.json` holds the Claude-only plugin, permission and hook configuration; its CodeGraph hook runs only when `CODEGRAPH_PERMIT=TRUE` in `.agents/FLAGS`. Personal overrides, such as disabling the default plugins, go in the git-ignored `.claude/settings.local.json`.

Register CodeGraph if `claude mcp list` doesn't show it:
`claude mcp add codegraph --scope local -- codegraph serve --mcp`.
On native Windows use `-- cmd /c codegraph serve --mcp`, because a spawned npm shim needs a shell. From Git Bash, prefix the command with `MSYS_NO_PATHCONV=1`, or `/c` is rewritten to `C:/`. Restart Claude Code afterwards.
