# Working on <PROJECT>

## Issues and branches

Before filing an issue or moving one between waves, read the rules in
`docs/repo_rules.md` ("Issue Types", "Waves", "Branching"). Never edit that
file. It also defines the branch names and the only labels that may exist.

Branches start from the repo's default branch (`default-branch` in "Tracker"
in `docs/repo_rules.md`).
<!-- FILL: if work happens on a branch other than the default branch, name it
here; it overrides that lookup. Otherwise delete this comment. -->

"Tracker" in `docs/repo_rules.md` defines the tracker operations
(`view-issue`, `list-issues`, ...) that skills and instructions name. Carry
them out with the access `TRACKER_ACCESS` in `.agents/FLAGS` names.

A typical issue body is just its required headings. Treat these as the norm
and the optional headings as exceptions. A Feat (a Chore looks the same):

```markdown
## Description
Users can export their order history as CSV from the orders page.

## Acceptance criteria
- An "Export CSV" button on the orders page downloads all of the user's orders.
- The file has one row per order: date, order number, total, status.
- Users with no orders get a file with only the header row.
```

A Bug:

```markdown
## Description
The CSV export from the orders page is empty for users with more than 1000 orders.

## Replication Steps
1. Log in as a user with more than 1000 orders.
2. Open the orders page and click "Export CSV".

## Expected Behavior
The file contains every order, as it does for users with fewer orders.
```

## Running the app to check a change

<!-- FILL: the one command that deploys/starts the real thing, how to tell it
came up, and the trap that silently breaks it. If a change is only ever
checked with tests, delete this section. -->

## Tests

<!-- FILL: the commands, one per line, with a word on what each covers and
anything they need (env file, a running database, a built container). -->

## Conventions

- Comments explain only the non-obvious why — a decision or a trap — at the
  density of the surrounding file. Nothing that restates the line beneath it.
- Every `docs/*.md` is one or two paragraphs of how the system stands now. 
  `repo_rules.md` and `decisions.log` are exempt for this.  No history, 
  rationale or status tables; decisions go in `docs/decisions.log`. Update a 
  doc's description in place rather than appending sections.
- `docs/decisions.log` records decisions that shape the project and that the
  code and docs don't explain on their own, such as a chosen approach, a
  rejected alternative or a deliberate trade-off. One row per line:
  `[dd-mm-yyyy | hh:mm | D-<incremental ID>] <decision made>`, local time, 24-hour clock. A turn
  writes at most one row, which may hold several decisions separated by `;`.
  Rows are only appended, never edited or removed. Write one rarely: most
  turns make no decision worth logging.

<!-- CODEGRAPH_START -->
## CodeGraph

In repositories indexed by CodeGraph (a `.codegraph/` directory exists at the repo root), reach for it BEFORE grep/find or reading files when you need to understand or locate code:

- **MCP tool** (when available): `codegraph_explore` answers most code questions in one call — the relevant symbols' verbatim source plus the call paths between them, including dynamic-dispatch hops grep can't follow. Name a file or symbol in the query to read its current line-numbered source. If it's listed but deferred, load it by name via tool search.
- **Shell** (always works): `codegraph explore "<symbol names or question>"` prints the same output.

If there is no `.codegraph/` directory, skip CodeGraph entirely — indexing is the user's decision.
<!-- CODEGRAPH_END -->

## Flags

`.agents/FLAGS` holds the user's answers for this repo on this machine, one
`KEY=value` per line. It is git-ignored, so every clone decides
for itself. Values are `TRUE`/`FALSE` unless a flag below says otherwise.
Read it at the start of a session. If it doesn't exist, copy
`.agents/FLAGS.example` to it first. A flag that is missing or blank has not
been answered yet: ask the question below when it first matters, write the
answer, and never ask again.

- **`CODEGRAPH_PERMIT`:** whether to use CodeGraph in this repo; see
  "CodeGraph setup".
- **`USE_DEFAULT_PLUGINS`:** on the first session in a clone, ask whether to
  use the plugins this repo enables in its committed harness configuration
  (for example `ponytail` in `.claude/settings.json`). `TRUE`: use them.
  `FALSE`: disable each of them in the harness's local, git-ignored
  configuration — for Claude Code, `.claude/settings.local.json` with
  `"enabledPlugins": { "ponytail@ponytail": false }`, merged into what is
  already there — and don't rely on or mention them again.
- **`HARNESS`:** the agent harness in use, e.g. `claude-code`.
- **`TRACKER`:** the issue tracker: `github`, `gitlab` or `azure`.
- **`TRACKER_ACCESS`:** how to reach it: a CLI (`gh`, `glab`, `az`), `api`,
  or the name of an MCP server.
- **`IGNORE_TRACKER_REQUIREMENTS`:** "Tracker" in `docs/repo_rules.md`
  lists the features the tracker must have. When the repo's tracker lacks
  one, say which one and ask whether to proceed anyway. Yes: `TRUE`, and
  carry on with the closest workaround (say which) without asking again.
  No: `FALSE`, and stop the work that needs the feature.

## CodeGraph setup

Act on `CODEGRAPH_PERMIT` in `.agents/FLAGS`:

- **Missing or blank:** check whether `codegraph` is on PATH
  (`command -v codegraph`, or `Get-Command codegraph` in PowerShell), then ask
  the user whether to index this repo with it, saying whether that also means
  installing it. Record their answer.
- **`FALSE`:** leave CodeGraph alone and don't ask again.
- **`TRUE`:** do whichever of these steps are still missing:
  1. Install, if `codegraph` is not on PATH:
     `npm install -g @colbymchenry/codegraph`.
  2. Register the MCP server (`codegraph serve --mcp`) with your harness, if
     it isn't registered yet. The exact command is in `docs/harness/`, one
     file per harness; if yours has none, use its own MCP configuration.
  3. Index, if there is no `.codegraph/`: `codegraph init -i`. If it waits for
     input, have the user run it themselves.
  4. Tell the user to restart the harness so the MCP server loads.

## Skills

Skills live in `.agents/skills/<name>/SKILL.md`, the single source; edit only
those. Claude Code reads only `.claude/skills/`, so each skill has a stub
there with the same frontmatter that points to the `.agents` file. A new
skill needs its stub too; a changed `name` or `description` must be copied to
it.

## Multi-agent workloads

When the user asks to parallelize work across several issues and your harness
supports parallel agents, give each agent one issue. Each agent works in its
own worktree on its own branch, following the repo rules as for any issue.
Once every agent has reported back, create an integration branch from the
default branch named `<N1>-<N2>-...-<title>`, with the title asked from the
user, and merge each agent's branch into it locally; each merge is a `chore`
commit per "Commits". This branch is the one exception to "a branch belongs
to exactly one issue". Open a PR for it only when the maintainer asks; that
PR closes every issue in the branch name.

## Development tools

Whenever you start a development server, a tunnel or any other resource that
would keep running after your response ends, close it yourself before you
finish. List for the user which resources you started and that you closed
them. Otherwise assume that any running development resources are the user's
own.

Dev servers always listen on `localhost` with a port from 3000-3009; take
the first free one. `scripts/tailnet-serve.sh on` (run by the user, never by
you) serves that band on the tailnet, and the serve persists across reboots.
Don't bind `0.0.0.0`: it can clash with Tailscale holding the same port on
the tailnet address.
