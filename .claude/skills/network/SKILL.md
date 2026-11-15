---
name: network
description: Draw or refresh the repo's issue network - the roadmap as a transit map, where a station is an issue and a track is a dependency. Use when the user asks for the issue network, the network map, the plan map, the roadmap map or docs/network.html, or asks what to build next.
---

# Issue network

`docs/network.html` is this repo's roadmap drawn as a transit map: one station
per issue, one track per dependency, swimlanes for the concerns the work falls
into. `.claude/skills/network/network.html` is the template. Everything in it
below the data block is generic and stays untouched — only `REPO`, `META`,
`LANES`, `NODES`, `EDGES` and `STEPS` are this repo's.

If `docs/network.html` does not exist, copy the template and fill it. If it
does, edit its data block in place: the lanes and the per-station prose are the
expensive part and are not re-derivable from the tracker.

## What the map asserts

Hold these, or the map stops being trustworthy:

- **A station is a real issue.** `id` is its number and the inspector links to
  it. Never draw a station for work with no issue, and never leave an open
  issue off the map without saying why in the footer (an umbrella issue with
  no work of its own, one that shipped inside another's PR).
- **Left to right is dependency, not time.** `c` is how deep a station sits in
  the dependency chain, not a date. No quarters, no calendar. This is what
  keeps the map true for months.
- **Tracks are derived.** A track is solid only when both ends shipped; the
  script decides that, not the author. Same for "Built on" and "Unlocks",
  which are read out of `EDGES` both ways — add an edge once and both panels
  update.
- **Exactly one station is `next`.** It pulses and the inspector opens on it.
- **A station is built on at most two others.** Six tracks into one dot is
  noise; the map reads because most stations have one or two. The cap is on
  what a station needs, not on what it unlocks.
- **The prose carries the decision, not the task.** A station's `text` says
  what was decided and why it was awkward — the thing the issue title does not
  tell you. A line that restates the title is wasted. Past tense once shipped.

## Where the data comes from

1. `gh repo view --json nameWithOwner` → `REPO`.
2. `gh issue list --state all --limit 200 --json number,title,state,labels,milestone,body`
   → one candidate station per issue. `type:plan` issues are `planned`;
   anything `closed` with a merged PR is `shipped`; an open PR against it is
   `review`.
3. `gh pr list --state merged --limit 100 --json number,title,body,mergedAt`
   → what each shipped station actually decided, and the merged-PR stat.
4. **Edges** come from the `#N` mentions in the issue bodies — the `## Related`
   lines an issue carries, and mentions in its prose. The `Depends on` and
   `Blocks` fields `docs/repo_rules.md` allows are better evidence where they
   are filled in, but most issues do not fill them, and mentions are written
   anyway. Three steps:
   - **Harvest.** `#\d+` over every body, both directions. Expect three or
     four times as many mentions as the map can hold.
   - **Direct.** A mention is undirected; a dependency is not. The shipped, or
     else lower-numbered, issue is the parent, because an issue mentions what
     already exists. Where both are open and the order is a judgement call,
     make it and say so when you report back.
   - **Prune.** Keep a mention only if you could not have started B before A
     merged. "Related to", "informs", "should be consistent with" are not
     edges — they are why the two share a lane. **At most two edges into a
     station**: if more survive, keep the two that blocked it hardest and drop
     the rest to prose in its `text`. Edges *out* are uncapped — a station
     several things are built on is a hub, and reads as one.

   If a repo has no useful mentions at all, draw each lane's stations as one
   chain in build order, mark those edges `chain: true` so they render as
   hairlines, draw no cross-lane edges, and say so in `META.footer`. Honest
   sparse edges beat invented ones.
5. **Lanes** are this repo's concerns, 3–5 of them, named as a reader would
   name them (PaperTrails used Core, Surface, Experience, Route safety,
   Policy). Propose them once and keep them — they are a judgement call, not a
   query. If the repo uses the `area:*` label family from `docs/repo_rules.md`,
   start from those labels. A lane's `row` is where its label parks; its
   stations may sit a row above or below to keep tracks from crossing.

Never invent a station, a dependency or a status. If the tracker does not say,
leave it off and name the gap in your reply.

## Laying it out

- `c` and `r` are grid cells, so collisions are yours to avoid: no two
  stations in one cell, and keep a lane's stations near its label row.
- Tracks run at 90° and 45° only. `octi()` draws one straight leg and one
  diagonal; set `sf: true` when the diagonal reads better last.
- Long chains go rightwards, not downwards. The map scrolls sideways.
- `STEPS` is at most four, ordered by what each unblocks rather than by size,
  each with a one-line reason a stranger would accept.
- `META.footer` dates the statuses and admits the exceptions.

## Refreshing it

Refresh when a wave closes, not on a schedule — a stale dependency map is
worse than none. Re-read the merged PRs since `META.footer`'s date, move those
stations to `shipped`, write their text in the past tense, pick the new `next`,
and re-cut `STEPS`. Leave the lanes and the layout alone unless a new station
has nowhere to sit.

Open it with the built-in browser (`preview_start` with the `file://` path) and
click two stations before reporting it done. To hand the user a link, publish
`docs/network.html` with the Artifact tool and keep using the same `url` on
later refreshes.
