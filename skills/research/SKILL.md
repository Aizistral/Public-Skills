---
name: research
description: Investigate a question against high-trust primary sources and deliver the findings to the ticket they serve, or to the conversation when there is none. Use when the user wants a topic researched, docs or API facts gathered, or reading legwork delegated to a background agent.
---

Research is done by a **background agent** with a fresh context window, so you keep working while it reads. Spin one up and tell it the question and which ticket the research serves, or that there is none. It reads the code where it is. An agent that was itself dispatched to do the research does the job below itself.

The job:

1. Investigate the question against **primary sources** (official docs, source code, specs, first-party APIs), not a secondary write-up of them. Follow every claim back to the source that owns it.
2. Write up the findings, citing each claim's source.
3. Deliver them as **one-off material**, the way the `issue-tracker` skill describes: on the ticket when there is one, and otherwise in its reply.

When a ticketless answer comes back, pass it on to the user with its sources.
