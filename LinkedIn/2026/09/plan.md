#

I've been asked to write an article for the "Agentic Engineering in Action" newsletter:

https://www.linkedin.com/newsletters/agentic-engineering-in-action-6864516245006376960/

We want to focus it around our own journey with AI and the types of problems we had to tackle.
Our GitHub Organization; Cratis holds a lot of different repositories, making up the fabric of
what is the Cratis ecosystem. We needed consistency throughout the codebases when switching to
being agentic. Our starting point for this was using GitHub CoPilot and we built out an AI
Corpus that was purpose built for it - early on we didn't use anything but GitHub CoPilot.
This included instructions (rules), skills, agents and more - expanded as GitHub CoPilot got
more and more features. At this point in time we were keeping them in sync manually, copied across
the different repositories. Obviously very painful. We were constantly improving the AI corpus,
since whenever we stumbled upon something that didn't work - we asked the LLM to improve it,
understand what the problem was and update the corpus to avoid problems in the future.

Maintaining this became very painful. The first thing we built was a set of GitHub Actions workflows
that kept this in sync between the different repositories. Whenever there was a change to the
any of agent related folders in the ".github" of a repository, it would kick off a synchronization.
This synchronization would go across to all the repositories we have, and also the central one
that we used as the primary source, our AI repository.

This all worked fine. Then we started experimenting with different agent harnesses, and we
expanded on our way of working with having symlinks within the repo, as things were for the
most part the same - just different structures. Made sure to keep our workflows in sync.

At one point we realized we were dragging with us so much AI corpus, that every little thing
we did had so much in the context that we were wasting a lot of tokens. This became very evident
when we started supporting multiple different programming languages. Instructions for C# doesn't
apply to Elixir or Kotlin. Obviously, we could leverage the headers for filtering on file types.
But this wasn't really supported by all the agent harnesses.

Another problem was that it became harder to do project specific instructions and we added support
for this by having it support a `PROJECT.md` file that it used if it was there. Everything started
becoming very convoluted and not user friendly at all. Constrained and hard to maintain.

Mid-journey, all the harnesses started supporting plugins or extensions, and even supported having
marketplaces. But they were, and still are, very inconsistent in what they support. We jumped
on the band wagon and supported this for the consumers of our open source products, so that they
could at least get all the skills for all of our things.

But again, we felt the pain for ourselves and on behalf of our users. It was still too hard to do.
For our environment of multiple languages and also having multiple products and you want to allow
people to mix and match and have the flexibility of choosing the tools they are happy with, be
where the users are, was hard to achieve with the existing ecosystem in the agentic world.

Our conclusion was then to expand on our existing CLI tool; `cratis`. We added `cratis ai install`
which gives you a wizard of questions where you can select the different things you need.
We introduced a profile system in our AI corpus where you can select different types of profiles,
depending on what you are working on; pure event sourcing, application development, cratis engineering.
And then added the dimension of programming language, and lastly which harnesses you needed to support.

---

I want you write an article in this folder that fits for that LinkedIn newsletter.
Research how we've done things:
https://cratis.io/ai

More specifically, you can also find all the code in the repo here:
/Volumes/Code/Cratis/AI

Its all hooked up in the CLI
/Volumes/Code/Cratis/cli
https://cratis.io/cli

Go indepth on the things, and create illustrations - not diagrams, but as actual images,
find the right tools for the job and create great illustrations for showing how our sync
worked. You can research how it worked in any of our repositories, and the source was
/Volumes/Code/Cratis/Workflows

They're gone now, but you'll find them in the history.

On the illustration side, also an illustration for the solution - how it all works.
