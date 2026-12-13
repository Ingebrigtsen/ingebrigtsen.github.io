---
date: "2026-12-14"
title: "Availability: is it there, and may you?"
image: infographic.png
tags:
  - availability
  - authorization
  - cratis
  - arc
published: false
---

Authorization answers the wrong question about half the time.

"May this user do this?" is a good question. But there's an earlier one we kept skipping: is this part of the application even *there* for this caller?

A package the customer didn't buy. A feature rolled out to three tenants first. A capability switched off because something is on fire. None of those are about who you are. They're about what exists for you.

We've now built that into the platform and called it availability. You declare audiences, say which parts of the model are available for them, and the runtime does the rest. In Arc it's a gate on a command or a query, checked **before** authorization. An operator can also suspend a part, and that is checked even before the gates.

Here's the part I'm happiest with: the refusal is different. A client can tell "not available" from "forbidden", so the UI can hide the button or say "this isn't part of your plan", instead of a vague access denied.

Two details I care about:

**Unknown never means yes.** If the decision can't be made, the gate stays closed. And if the lookup itself fails, you get a retryable error, not a fake denial.

**The model declares gates, never members.** It says what is gated, but never who is in an audience, so nothing can ship as an accidental entitlement.

IMO "can I do this" and "is this even on for me" should never share an error message. Do you separate them in your systems?

#Authorization #SoftwareArchitecture #FeatureFlags #CQRS #Cratis
