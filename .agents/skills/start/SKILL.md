---
name: start
description: Start implementing a refined issue - branch, plan against its acceptance criteria, build, check it running. Use when the user says to start or pick up work on an issue number.
---

# Start work on issue #N

`N` is always the number of the issue being started. `W` stands for a wave
number. Tracker operations (`view-issue`, `issue-family`, ...) are defined in
"Tracker" in `docs/repo_rules.md`. "Criteria" below means a Feat's or
Chore's `Acceptance criteria`, or a Bug's `Expected Behavior`.

1. **Read it, fresh, even if it was read earlier in the session.**
   `view-issue N`. Comments can change the scope: treat a later comment from
   the maintainer as overriding the body. A comment answering an open
   question references it by ID (e.g. "Q2: ..."). Then its parent and sub-issues
   (`issue-family N`), everything it links, the `docs/*.md` pages it touches,
   and the sections of `docs/repo_rules.md` the steps below check against
   ("Issue Types", "Waves", "Branching", "Commits", "Tracker").

2. **Gate.** Stop and tell the user, rather than start, if:
   - it's a `Plan:`, or is missing a heading "Issue Types" requires for its
     type → suggest the `refine` skill for issue N;
   - it has open questions that block code (a `Q` ID with no answer);
   - an issue under `Depends on`, sibling sub-issues included, is still open;
   - it isn't in the current wave (the lowest open `Wave W`): ask before
     going ahead.

3. **Branch.** From the up-to-date default branch (ask first if the working
   tree is dirty), per "Branching". The default branch is `default-branch`
   unless `AGENTS.md` names a different working branch, which wins. A
   sub-issue branches from its parent's branch instead.

4. **Plan briefly.** Map each acceptance criterion to the files it touches
   and say how each will be checked. Note if the work needs a migration and
   the issue isn't labelled `needs migration` — that breaks wave placement,
   so raise it. Then build.

5. **Check it.** Every criterion, not just the happy path. Run the tests in
   `AGENTS.md` that cover the change, run the app as `AGENTS.md` describes,
   and check the change against it. Tick off criteria as they're verified;
   say plainly which ones weren't.

6. **Finish.** Summarise what was done against the criteria. Commit only when
   asked, per "Commits": `<type>(<scope>): <description> (#N)`, with the type
   taken from the issue's type and the scope left out if the repo has no
   `area:*` labels. If the change alters how something described in
   `docs/*.md` works, update that description in place.
