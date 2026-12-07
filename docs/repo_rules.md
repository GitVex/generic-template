This file is maintained by hand. Agents read it and may not change it.

# Issue Types
Every issue title has the form `<Type>: <Title>`.
- Feat: A complete feature description. A Feat carries a description and acceptance criteria, and has no open questions; an issue that still has them is a Plan. A Feat may also carry:
  - Context
  - Depends on
  - Blocks
  - Pointer (points to related files)
- Chore: A Chore reworks or extends a feature that already exists, and may mention the issue it relates to.
- Bug: A Bug fixes a defect in the codebase.
- Plan: A Plan is a placeholder for a future feature, usually just a title and a short description.

A chore changes how something the user can already do works. Anything that adds a capability, a stored field or setting, or a migration is a feat.

## Sub-issues
A Feat whose scope is large or broad is split into sub-issues. Sub-issues carry a type prefix like any other issue, and are exempt from wave limits.

# Waves
A wave is a work package, tracked with GitHub Milestones. A wave holds at most five Feats, and at most one of them is labelled `needs migration`.
Chore issues and Bug issues are not counted towards the wave limit. Sub-issues, of any kind, are not counted towards the wave limit.

# Branching
Every branch starts from the default branch (`main`, `master` or whatever the repo uses) and belongs to exactly one issue. A branch is named `feat/`, `fix/` or `chore/` after its issue's type, followed by the issue number and title, e.g. `feat/12-user-login`.
## Parent Issues
A parent Feat's branch is the base for its sub-issues. Their branches start from it and merge back into it.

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

# PRs/MRs
Only the maintainer merges PRs. A PR is opened only at the maintainer's request (an agent may suggest one), and its link is reported back.

# Hotfixes
Sometimes fixes and changes are small or very urgent. Those are called hotfixes. They need no issue or branch attached to them and can be pushed directly to their destination branch. Before choosing to declare something a hotfix, there should be some consideration if this can't be defered to a Bug, Chore or Feat issue.
Hotfix are committed of in the form of "hotfix/<title>"
