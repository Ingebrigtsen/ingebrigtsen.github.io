---
date: "2026-12-18"
title: "Lens: the camera you watch the rehearsal through"
image: infographic.png
tags:
  - lens
  - developer experience
  - cratis
  - browser extension
published: false
---

One of my favorite developer tools right now is a browser extension that changes who I am.

It's called Lens. You open it on a Cratis Arc application, pick a tenant and a user, and every request from that tab carries them. No REST client. No hand-assembled headers. No "let me log out and in as someone else".

Under the hood it's header injection at the boundary: the tenant under `x-cratis-tenant-id`, the identity as forwarded headers. Commands and queries get explorers, so you can fire one and read the response without leaving the page.

This week it got a lot more interesting, because the platform grew rehearsals and availability, and Lens is how you walk into them.

Pick a rehearsal and the page reloads inside it, with a watermark that reads REHEARSAL so nobody ever forgets where they are. A rehearsal you can't select is listed anyway, with the reason and who to ask. You can also switch audiences, modules, features and slices on and off for **your browser only**, as far as the application permits.

It only shows you what the host lets you switch. And behind AuthProxy it doesn't send any headers at all (AuthProxy strips them), it uses AuthProxy's own endpoints instead. Lens is a development tool, not a sign-in mechanism, and it's honest about that.

The name comes from the family: Chronicle records, Arc shapes the plot, Screenplay is the script, Stage performs it. Lens is the camera.

What do you wish you could switch in your own app without a redeploy?

#DeveloperExperience #BrowserExtension #Testing #OpenSource #Cratis
