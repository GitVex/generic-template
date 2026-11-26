Claude should not edit this!

# Issue Types
Issue Titles always start with their issue type, so every issue is of form: "<Type>: <Title>"
- Feat: A complete feature description, which must have a description and Acceptance Criteria. A Feat should have no leftover Open Questions. Optional fields in the feat issue are:
  - Context
  - Depends on
  - Blocks
  - Pointer (points to related files)
- Chore: A chore issue is a task that pertains to reworking or extending already implemented features, can optionally be linked by mention to the issue it relates to.
- Bug: A bug issue is a task that pertains to fixing a bug in the codebase.
- Plan: A placeholder issue for a feature to be implemented, likely only holding a title and a short description.

A chore changes how something the user can already do works. Anything that adds a capability, a stored field or setting, or a migration is a feat.

## Sub-issues
Feat Issues with an especially large or broad scope can have sub-issues attached to them to better organize work. Sub-issues are also exempt from wave limits, though still require their Type in the Title.

# Waves
A wave is a work package, tracked with GitHub Milestones. It contains at most 5 Feature issues, At most 1 of these feature issues may be labeled with `needs migration`.
Chore issues and Bug issues are not counted towards the wave limit. Sub-issues, of any kind, are not counted towards the wave limit.

# Branching
Branches should always be created from `master`/`main` (or any other default branch name) and should be related to an issue. The branch name should then be `feat/<slug>`, `fix/<slug>` or `chore/<slug>` by title prefix. The `<slug>` should lead with the issue number and the issue title.
## Parent Issues
For sub-issue branching, the creation of the parent Issue Feature branch becomes the new default branch for changes and issues scope to the parent issue. So then new Feature branches are branched from the parent issue and merged back into the parent issue feature branch.

# Issue Labels
Do not create any labels that are not defined below.
Required Issue Labels:
- `needs migration`
- `accessibility`
- `security`
- `blocked`, which requires a mention in the issue what blocks it

If you add a Label family, think beforehand what specific labels to add from that family and add them to the repo once.
You can extend these later through asking the user.
Optional Label families to choose from:
- `area:*`, project specific areas
- `ui:*`, for complex, multi-facet front-end work
- `bl:*`, for complex ,multi-facet back-end business logic work
- `pipeline:*`, for data work

# PRs/MRs
Only the maintainer merges PRs. Provide a link to the PR. Only open a PR when the maintainer asks for it, you may recommend it.
