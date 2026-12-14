---
date: "2026-12-18"
title: "Lens: why we built a browser extension for seeing your app as someone else"
image: infographic.png
tags:
  - lens
  - developer experience
  - cratis
  - browser extension
published: false
---

"It works for me" is the most expensive sentence in multi-tenant development.

Your application behaves differently depending on who is asking. Which tenant. Which user. Which claims. Which parts are switched on for them. To see what a customer sees, you have to *be* that customer.

So what do we do? We log out and in again. We dig out a token. We open a REST client and hand-assemble a pile of headers, get one wrong, and lose twenty minutes. Then someone changes the tenant and we start over.

It gets worse now that an application can run in rehearsals and have parts switched on and off per audience. There are even more things you need to be able to change to reproduce what somebody is seeing.

That's why we built Lens. It's a browser extension for Cratis Arc applications, and it does one thing: it lets you choose the context, and then every request from that tab carries it.

What it gives you:

**Tenant and user.** Pick them in the popup. The tenant goes out as `x-cratis-tenant-id` and the user as forwarded identity headers.

**Rehearsals.** Switch the page into one. A watermark says REHEARSAL, so you never forget where you are.

**Availability.** Switch audiences, modules, features and slices on and off for your browser only, as far as the application permits.

**Explorers.** Run a command or a query and read the response, without leaving the page.

And it's honest about its limits. It only shows what the host lets you switch, and says why when something is unavailable. Behind AuthProxy it sends no headers at all, since AuthProxy strips them, and uses AuthProxy's own endpoints. It's a development tool, not a sign-in mechanism.

How do you reproduce what a specific customer is seeing today?

#DeveloperExperience #MultiTenancy #Debugging #OpenSource #Cratis
