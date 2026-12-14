---
name: refine
description: Refine an issue into this repo's issue shape (title prefix, template sections, labels, wave per the Waves rules). Use when the user gives an issue number and asks to refine, flesh out or tidy it.
---

# Refine issue #N

`N` is always the number of the issue being refined. `#M` stands for some
other issue, `#P` for its parent, and `W` for a wave number. Tracker
operations (`view-issue`, `issue-family`, ...) are defined in "Tracker" in
`docs/repo_rules.md`.

1. **Read the rules and the issue.**
   - `docs/repo_rules.md`, sections "Issue Types", "Issue Labels", "Waves" and
     "Tracker", plus any section that already covers this issue's topic
     (search for `#N`).
   - `view-issue N`, and its parent and sub-issues with `issue-family N`.
   - The code it touches, enough to write a real Pointer and to know what
     already exists. Don't propose what is already built.

2. **Ask.** Before drafting, ask the user about every point that is
   unsettled, ambiguous or that you would otherwise have to infer. For a
   `Plan:`, ask at least four questions, since settling its shape is the point
   of refining it.

3. **Decide the type.** `Feat:`, `Bug:`, `Chore:` or `Plan:`, per "Issue
   Types". If its shape still isn't settled (open questions block any code),
   it is a `Plan:`, whatever it was filed as.

4. **Draft the refined issue.**
   - Title: `<Type>: <short name>`, sentence case, no trailing period, in the
     style of existing titles (`list-issues`).
   - Body for a Feat or Chore: `## Description` and `## Acceptance criteria`.
     A Chore may name the issue it relates to in its Description.
   - Body for a Bug: `## Description` (what goes wrong, where, who it
     affects), `## Replication Steps` (the shortest numbered path from a clean
     state; if it can't be reproduced, say so and when it occurred) and
     `## Expected Behavior` (what should happen instead; this is what the fix
     is checked against).
   - The required headings are the whole body for most issues (see the
     examples in `AGENTS.md`). Optional headings are the exception: add one
     only when its test holds, and more than one is unusual. Every heading is
     something the maintainer has to read.
     - `## Context` (Feat, Chore): only if the Description can't be
       understood without background the reader doesn't have. Only-related
       issues go here as prose.
     - `## Environment` (Bug): only if the bug depends on version, OS,
       browser, configuration or particular data.
     - `## Evidence` (Bug): only for a trimmed log excerpt, stack trace or
       screenshot that adds something the Description doesn't say. Never a
       full log.
     - `## Cause` (Bug): only if it's known or strongly suspected; mark a
       suspicion as one, and name the commit or PR if it's a regression.
     - `## Pointer`: only if the files to change aren't obvious from the
       Description.
     - `## Depends on`: only for each `#M` that must ship before this one can
       start, never for "related". Every `Depends on #M` needs a matching
       `Blocks #N` in `#M`; add it there with `edit-issue M` if it's missing.
       A sub-issue other than the first in its parent's build order names the
       sibling(s) it builds on here; siblings that can be built in parallel
       depend on the same earlier sibling (or on none, if they come first).
     - `## Blocks`: never write it on your own initiative. It only appears as
       the matching side of another issue's `Depends on`.
     - If a heading would hold *None*, *N/A*, or a restatement of another
       heading, leave it out. No headings beyond those "Issue Types" lists
       for the type.
   - Body for a Plan: a short description, and the open questions that block
     it. Number them `Q1`, `Q2`, ... within the issue. IDs are never reused or
     renumbered; an answered question stays, with its answer noted.
   - Parent: if the tracker links parents and sub-issues, set the link to
     `#P`. If it doesn't, the body starts with `Part of #P.`
   - Keep the author's decisions and wording where they're fine. Mark
     anything you inferred rather than read, and don't invent decisions: an
     unsettled choice is an open question, which makes the issue a Plan.
   - Labels: per "Issue Labels" — the required ones plus family labels
     already on the repo; never create one that isn't defined there.
     `needs migration` if it adds a migration file, `bug` for bugs, `blocked`
     if something under Depends on is still open.

5. **Place it** (see "Waves"). Plan → no wave; it isn't scheduled work until
   it is refined into a Feat. Bug → the current wave (the lowest open
   `Wave W`), or the wave of the unshipped feature it's in. Feat or Chore → a
   wave after everything it depends on. A top-level Feat also needs room: the
   wave holds fewer than five top-level Feats and, if this one is
   `needs migration`, no other `needs migration` Feat; else the next wave
   with room. Chores, Bugs and sub-issues don't count towards the limit, and
   sub-issues go in their parent's wave. Check a wave's load with
   `wave-load W`.

6. **Trim.** For each optional heading in the draft, ask what the reader
   would lose without it. If nothing, delete it. For each one you keep, have
   a one-line reason ready to show the user.

7. **Show the user** the new title, body, labels and wave as a diff against
   what's there, plus anything placement forced (e.g. "Wave 7 already has a
   migration, so Wave 8"), the reason for each optional heading, and any
   `Blocks` lines added to other issues. Then apply with `edit-issue N` (and
   `edit-issue M` for those other issues).
