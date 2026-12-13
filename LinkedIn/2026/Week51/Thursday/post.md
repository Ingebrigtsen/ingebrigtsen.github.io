---
date: "2026-12-17"
title: "Internationalization across the platform"
image: infographic.png
tags:
  - localization
  - internationalization
  - cratis
  - arc
published: false
---

Internationalization is one of those things everyone postpones, and then pays for with interest.

We didn't want to bolt it on once per framework. So we wrote a contract first and made every stack follow it. Arc has a language selection spec with conformance cases that both the .NET and TypeScript implementations are tested against. Same tag in, same language out.

A few things I like about it:

**It's strict where it matters.** Accept-Language is parsed per RFC 9110, with limits so a hostile header can't hurt you. `fr-CA` can select `fr`, but never `fr-FR`. There is no quiet `no` to `nb` guess, because you can't guess your way into correct Norwegian.

**Fallback is per message, not per page.** Each message ID walks from the requested language to its parent, then your default, then built-in English. Partial translations are fine. The gaps fill themselves.

**Formatting follows the catalog that supplied the text.** A German template falling back to English uses English plural rules. No half-German, half-English numbers.

And it reaches further than the backend. Components ship a catalog bridge and a language selector that shows languages by their own names. Screenplay models can point at companion strings files, with the compiler validating catalogs across locales. Stage honors the host locale at runtime.

I would argue that a spec with test vectors beats a good intention every time.

What's the language your product quietly doesn't support yet?

#Internationalization #Localization #SoftwareArchitecture #OpenSource #Cratis
