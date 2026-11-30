---
name: refine
description: Refine a GitHub issue into this repo's issue shape (title prefix, template sections, labels, milestone per the Waves rules). Use when the user gives an issue number and asks to refine, flesh out or tidy it.
argument-hint: <issue number>
---

# Refine issue #$ARGUMENTS

Ask the user at least 4 questions about the plan issue

1. **Read the rules and the issue.**
   - `docs/repo_rules.md`, sections "Waves" and "Issue Types", plus any section that already covers this issue's topic (search for `#$ARGUMENTS`).
   - `gh issue view $ARGUMENTS --json title,body,labels,milestone,comments`
     (not `--comments`, which without a terminal drops the body).
   - Parent and sub-issues:
     `gh api graphql -F owner="{owner}" -F name="{repo}" -f query='query($owner:String!,$name:String!){repository(owner:$owner,name:$name){issue(number:$ARGUMENTS){parent{number title milestone{title}} subIssues(first:50){nodes{number title}}}}}'`
   - The code it touches, enough to write real Pointers and to know what
     already exists. Don't propose what is already built.

2. **Decide the type.** `Feat:`, `Bug:`, `Chore:` or `Plan:`, per "Issue
   Types". If its shape isn't settled (open questions block any code), it is
   a `Plan:`, whatever it was filed as.

3. **Draft the refined issue.**
   - Title: `<Type>: <short name>`, sentence case, no trailing period, in the
     style of existing titles (`gh issue list --state all --limit 30`).
   - Body for Feat/Bug/Chore, following the template laid out in `docs/repo_rules.md`: Start Context with `Part of #N.` if it has a parent.
   - Body for a Plan: the one-line idea, and the questions that block it.
   - Keep the author's decisions and wording where they're fine. Mark
     anything you inferred rather than read, and don't invent decisions:
     an unsettled choice goes under Open questions.
   - End with a `## Related` section where the issue touches existing work:
     at most two `#N: why it matters here` lines, each naming what the other
     issue settled or what this one needs from it. Two, not a survey — these
     are what the issue network draws its tracks from, and a station is built
     on at most two others. If more than two look relevant, the extra ones
     belong in Context as prose, not here.
   - Labels: per "Issue Labels" in `docs/repo_rules.md` — the required ones
     plus family labels already on the repo; never create one that isn't
     defined there. `needs migration` if it adds a migration file. `bug` for
     bugs. The name has a space, so quote it: `--add-label "needs migration"`.

4. **Place it** (see Waves). Plan → no milestone; it isn't scheduled work
   until it is refined into a Feat. Bug → current Wave (lowest open
   `Wave N`), or the Wave of the unshipped feature it's in. Feat or Chore → a
   Wave after everything it depends on. A top-level Feat also needs room: the
   Wave holds fewer than five top-level Feats and, if this one is
   `needs migration`, no other `needs migration` Feat; else the next Wave
   with room. Chores, Bugs and sub-issues don't count towards the limit, and
   sub-issues go in their parent's Wave. Check a Wave's load with
   `gh issue list --milestone "Wave N" --json number,title,labels`.

5. **Show the user** the new title, body, labels and milestone as a diff
   against what's there, plus anything placement forced (e.g. "Wave 7 already
   has a migration, so Wave 8"). Then apply:
   `gh issue edit $ARGUMENTS --title ... --body-file <scratch file> --add-label ... --milestone ...`.
