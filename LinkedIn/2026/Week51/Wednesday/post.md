---
date: "2026-12-16"
title: "Chronicle branches: try it, then decide"
image: infographic.png
tags:
  - chronicle
  - event sourcing
  - branches
  - cratis
published: false
---

What if you could fork your event log the way you fork your code?

With event sourcing the history is the truth. Which makes "what would happen if..." a surprisingly hard question to answer safely. You either replay into a scratch database and hope it matches, or you stay away from the question altogether.

Chronicle now supports branches. A branch is a copy of production (or of a rehearsal), started at runtime for work that takes a while: a simulation or a what-if you want to look at before you commit to it.

You give it a name that says what kind of work it holds, an id to get it back by, and a **lease**. The lease is required and has no default, because I think you should have to decide how long something is allowed to live without anyone caring about it.

Then you work in it. Projections and reducers run, so the read models follow. Reactors don't, unless you opt in for that branch name, because a branch is for trying things *without effects*. Nobody wants a simulation emailing customers.

When you're done, you choose:

**Merge.** The events are appended to the origin with a reference to where each came from. The origin's history is never changed.

**Discard.** The branch storage is deleted.

**Walk away.** The lease expires and the branch goes read-only until someone renews it.

Merge is all or nothing. If production changed that event source after the branch last saw it, the merge is rejected as a whole.

That's the behavior I want from anything that touches history.

What would you finally dare to simulate if it couldn't touch production?

#EventSourcing #Chronicle #CQRS #SoftwareArchitecture #Cratis
