---
name: start-work
description: Start implementing a refined GitHub issue - branch, plan against its acceptance criteria, build, check it running. Use when the user says to start or pick up work on an issue number.
argument-hint: <issue number>
disable-model-invocation: false
---

# Start work on #$ARGUMENTS

1. **Read it, fresh, even if it was read earlier in the session.**
   `gh issue view $ARGUMENTS --json title,body,labels,milestone,comments`
   (not `--comments`, which without a terminal prints the comments and
   drops the body). Comments can change the scope: treat a later comment
   from the maintainer as overriding the body. Then its parent and
   sub-issues (`gh api graphql -F owner="{owner}" -F name="{repo}" -f query='query($owner:String!,$name:String!){repository(owner:$owner,name:$name){issue(number:$ARGUMENTS){parent{number title} subIssues(first:50){nodes{number title state}}}}}'`),
   everything it links, the `docs/*.md` pages it touches, and the rules in
   `docs/repo_rules.md` ("Issue Types", "Waves") the gate below checks
   against.

2. **Gate.** Stop and tell the user, rather than start, if:
   - it's a `Plan:`, or has no Acceptance criteria → suggest `/refine $ARGUMENTS`;
   - it has open questions that block code;
   - something under "Depends on" is still open;
   - it isn't in the current Wave (lowest open `Wave N`): ask before going ahead.

3. **Branch.** From the up-to-date default branch (ask first if the working
   tree is dirty), per "Branching" in `docs/repo_rules.md`. The default branch
   is what GitHub reports — `gh repo view --json defaultBranchRef -q
   .defaultBranchRef.name` — unless `CLAUDE.md` names a different working
   branch, which wins. A sub-issue branches from its parent's branch instead.

4. **Plan briefly.** Map each acceptance criterion to the files it touches
   and say how each will be checked. Note if the work needs a migration and
   the issue isn't labelled `needs migration` — that breaks Wave placement,
   so raise it. Then build.

5. **Check it.** Every criterion, not just the happy path. Run the tests
   in `CLAUDE.md` that cover the change, run the app as `CLAUDE.md`
   describes, and check the change against it. Tick off criteria as they're
   verified; say plainly which ones weren't.

6. **Finish.** Summarise what was done against the criteria. Commit only when
   asked, in the repo's style: `feat(area): what changed (#$ARGUMENTS)`. If the
   change alters how something described in `docs/*.md` works, update that
   description in place.
