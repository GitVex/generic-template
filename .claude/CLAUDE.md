# Working on <PROJECT>

## Issues and branches

Before filing an issue or moving one between milestones, read the rules in
`docs/repo_rules.md` ("Issue Types", "Waves", "Branching"). Never edit that
file. It also defines the branch names and the only labels that may exist.

Branches start from the default branch GitHub reports
(`gh repo view --json defaultBranchRef -q .defaultBranchRef.name`).
<!-- FILL: if work happens on a branch other than GitHub's default, name it
here; it overrides that lookup. Otherwise delete this comment. -->

`docs/network.html` is the roadmap as a transit map: one station per issue, one
track per dependency. The `network` skill draws and refreshes it; refresh it
when a wave closes, since a stale dependency map is worse than none.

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
  No history, rationale, status tables or decision logs; git history holds
  those. Update a doc's description in place rather than appending sections.

<!-- CODEGRAPH_START -->
## CodeGraph

In repositories indexed by CodeGraph (a `.codegraph/` directory exists at the repo root), reach for it BEFORE grep/find or reading files when you need to understand or locate code:

- **MCP tool** (when available): `codegraph_explore` answers most code questions in one call — the relevant symbols' verbatim source plus the call paths between them, including dynamic-dispatch hops grep can't follow. Name a file or symbol in the query to read its current line-numbered source. If it's listed but deferred, load it by name via tool search.
- **Shell** (always works): `codegraph explore "<symbol names or question>"` prints the same output.

If there is no `.codegraph/` directory, skip CodeGraph entirely — indexing is the user's decision.
At the start of a new project or if implementing this in an existing one, ask the user first if they want to setup and index for codegraph.. If they decline, record in ./codegraph_permit with a "PERMITTED=TRUE", if declined write FALSE. If the file is empty you may ask the user.
<!-- CODEGRAPH_END -->

## Multi-Agent workloads
When the user asks to paralellize workloads across sub-agents, you may follow the repo rules in a way that makes each agent open a branch and worktree on their own. After every agent reports back, create a new branch from main which merges all the sub-agent-branches locally. The name of that branch is "<issue nr.1>-<issue nr.2>-<etc.>-<ask user for a branch title>". This branch doesnt need an issue to be merged to, though the PR should still close all mentioned issues in the branch title.

## Development tools
Whenever you spin up a development server, a tunnel or other resources that would run after your response has concluded, always close them on you own. Give the user a list of which resources you used and that you have closed them. Otherwise assume that the user has opened development resources of their own.
