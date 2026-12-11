Agent instructions live in `AGENTS.md` (there is no `CLAUDE.md`) and skills in `.agents/skills/`. Each harness reaches them differently:

| Harness | Instructions | Skills | Setup notes |
| --- | --- | --- | --- |
| Claude Code | `AGENTS.md`, read directly (v2.1.277+; older versions: see [claude.md](claude.md)) | `.claude/skills/` (stubs pointing to `.agents/skills/`) | [claude.md](claude.md) |
| GitHub Copilot | `AGENTS.md` | `.agents/skills/` | [copilot.md](copilot.md) |
| Others (Codex, Cursor, ...) | `AGENTS.md` | `.agents/skills/` | Use the harness's own MCP configuration |

`.claude/skills/` is the only skills directory Claude Code reads, so each skill has a stub there with the same frontmatter, pointing to its `.agents/skills/` file. Copilot reads both directories and lists each skill once.

Per-clone choices, such as whether to use the plugins in `.claude/settings.json` or to set up CodeGraph, are answered once and stored in the git-ignored `.agents/FLAGS` (template: `.agents/FLAGS.example`); the questions themselves are in `AGENTS.md`.
