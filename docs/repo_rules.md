This file is maintained by hand. Agents read it and may not change it.

# Issue Types
Every issue title has the form `<Type>: <Title>`.
- Feat: A complete feature description with no open questions. Headings:
  - Required:
    - Description 
    - Acceptance criteria
  - Optional:
    - Context
    - Pointer (points to related files)
    - Blocks
    - Depends on (Requires `Blocks` in referred issue)
- Chore: A Chore reworks or extends a feature that already exists, and may mention the issue it relates to. Chores have the same heading structure as Feats.
- Bug: A Bug fixes a defect in the codebase. Headings:
  - Required:
    - Description
    - Replication Steps
    - Expected Behavior
  - Optional:
    - Environment
    - Evidence
    - Cause
    - Pointer (points to related files)
    - Blocks
    - Depends on (Requires `Blocks` in referred issue)
- Plan: A Plan is a placeholder for a future feature, usually just a title and a short description.

An issue that still has open questions is always a Plan. Open questions are numbered Q1, Q2, ... per issue; IDs are never reused or renumbered, and an answered question stays with its answer noted.
A chore changes how something the user can already do works. Anything that adds a capability, a stored field or setting, or a migration is a feat.

## Hotfixes
Sometimes fixes and changes are small or very urgent. Those are called hotfixes. They need no issue or branch attached to them and can be pushed directly to their destination branch. Before choosing to declare something a hotfix, there should be some consideration if this can't be deferred to a Bug, Chore or Feat issue. Hotfixes are committed with type "hotfix".

## Sub-issues
A Feat whose scope is large or broad is split into sub-issues. Sub-issues carry a type prefix like any other issue, and are exempt from wave limits. Each sub-issue except the first lists the earlier sibling(s) it builds on under Depends on; siblings that can be built in parallel depend on the same earlier sibling.

# Issue Labels
The repo's labels are exactly the ones listed here, plus those of any adopted family.
The base labels are:
- `needs migration`
- `accessibility`
- `security`
- `bug`
- `blocked`, on an issue whose body names what blocks it

A label family is adopted all at once: its labels are chosen up front and created together. A family grows only with the maintainer's agreement.
The available label families are:
- `area:*`, project specific areas
- `ui:*`, for complex, multi-facet front-end work
- `bl:*`, for complex, multi-facet back-end business logic work
- `pipeline:*`, for data work

# Waves
A wave is a work package named `Wave W`. The tracker records membership however it can (milestone, iteration, label), as long as `wave-load` can list a wave's issues and the lowest open wave can be found. A wave holds at most five Feats, and at most one of them is labelled `needs migration`.

# Branching
Every branch starts from the default branch (`main`, `master` or whatever the repo uses) and belongs to exactly one issue. A branch is named `feat/`, `fix/` or `chore/` after its issue's type, followed by the issue number and title, e.g. `feat/12-user-login`.
## Parent Issues
A parent Feat's branch is the base for its sub-issues. Their branches start from it and merge back into it.

# Commits
Every commit message follows Conventional Commits and has the form `<type>(<scope>): <description> (#<issue>)`, e.g. `fix(pipeline): free the dbt pool slot of a killed run (#170)`.

The type follows the type of the issue the branch belongs to:
- Feat → `feat`
- Bug → `fix`
- Chore → `chore`
A Plan is never committed against; it becomes a Feat first. A sub-issue's commits take the sub-issue's type, not its parent's.
Additional types:
- `hotfix`: defined in `Issue Types` > `Hotfixes`

The scope names the part of the codebase the commit changes. The scopes are the repo's `area:*` labels without their prefix, plus `docs` for a change that touches only documentation. A commit that spans several scopes lists them comma-separated, e.g. `feat(dashboard,pipeline): …`. A repo that has not adopted `area:*` leaves the scope out.

The issue number is required and closes the description. On a sub-issue's branch it is the sub-issue's number. Merge commits that the host writes keep their default message; a merge made locally is a `chore` that names its source and target, e.g. `chore: merge generic-template into main`. Hotfix commits are exempt from the issue number requirement, as they might not have an issue attached.

# PRs/MRs
Only the maintainer merges PRs. A PR is opened only at the maintainer's request (an agent may suggest one), and its link is reported back.

# Tracker
Skills and instructions refer to the issue tracker through the operations below, using whatever access the harness has (CLI, MCP server, API) to carry them out. 

> Tracker operations are strictly limited to the repos registered in `git remote`.

Required functions for the host tracker are issues, labels and a way to group issues into waves. If there is no parent/child relationship available, soft-linking through `Part of #P` at the top of the issue body is required.

- default-branch: the branch new work starts from.
- view-issue I: title, body, labels, wave and all comments. A later maintainer comment overrides the body.
- issue-family P: the parent and sub-issues of P. If the tracker has no such links, `Part of #P.` in the body is the parent link.
- list-issues: every issue, open and closed, with number, title, state, labels, wave and body.
- wave-load W: the issues in wave W.
- edit-issue I: change title, body, labels and wave.

The required tracker features can be ignored if `IGNORE_TRACKER_REQUIREMENTS` in `.agents/FLAGS` is set to `TRUE`.
