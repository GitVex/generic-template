Claude should not edit this!

# Issue Types
- Feat: A complete feature description, which must have a description and Acceptance Criteria. A Feat should have no leftover Open Questions. Optional fields in the feat issue are:
  - Context
  - Depends on
  - Blocks
  - Pointer (points to related files)
- Chore: A chore issue is a task that pertains to reworking or extending already implemented features, can optionally be linked by mention to the issue it relates to.
- Bug: A bug issue is a task that pertains to fixing a bug in the codebase.
- Plan: A placeholder issue for a feature to be implemented, likely only holding a title and a short description.

A chore changes how something the user can already do works. Anything that adds a capability, a stored field or setting, or a migration is a feat.

# Waves
A wave is a work package, tracked with GitHub Milestones. It contains at most 5 Feature issues, At most 1 of these feature issues may be labeled with `needs migration`.
Chore issues and Bug issues are not counted towards the wave limit. Sub-issues, of any kind, are not counted towards the wave limit.

# Branching
Branches should always be created from `master`/`main` (or any other default branch name) and should be related to an issue. The branch name should then be `feat/<slug>`, `fix/<slug>` or `chore/<slug>` by title prefix. The `<slug>` should lead with the issue number and the issue title.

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
Only the maintainer merges PRs. Provide a link to the PR
