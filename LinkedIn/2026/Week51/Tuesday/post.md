---
date: "2026-12-15"
title: "Rehearsals: a stage inside production, not another environment"
image: infographic.png
tags:
  - rehearsals
  - environments
  - cratis
  - platform
published: false
---

We stopped building staging environments. On purpose.

Every team I've worked with has the same story. Staging starts as a copy of production. Then the config drifts. Then the data is stale, or fake, or both. Then someone says "works in staging" and everyone sighs.

The thing is, most of what you need from a staging environment isn't a second deployment. It's a place to try things: a partner's test API with a different secret, data that must not mix with real data, a handful of features switched on together.

So we built that, and we call it a **rehearsal**. The word "environment" is deliberately not used, because an environment is a deployment target and a rehearsal is exactly what that isn't.

A rehearsal lives inside the production deployment. The application declares it, an authorized caller selects it per request, and a request that selects nothing runs in production. It has its own configuration (production values apply when there's none), an availability preset on top of production, and its own data in Chronicle, with read models overlaying production's.

And selecting one is gated like a command: available for you first, then authorized. A rehearsal can't make itself available.

We rolled this through Screenplay, Arc, AuthProxy, Chronicle, Stage, Lens and Direct, across the languages we support, in one go.

One deployment. As many stages as you need.

How many of your environments exist because nobody asked what you actually needed from them?

#SoftwareArchitecture #DevOps #PlatformEngineering #EventSourcing #Cratis
