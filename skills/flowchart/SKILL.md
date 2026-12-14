---
name: flowchart
description: Trace calls and data through a system using an interaction diagram.
disable-model-invocation: true
---

# Interaction flow

Start with the question the user needs to answer. For an ordinary explanation, a short sequence of named method calls may suffice. When asked for a diagram, draw it.

1. Trace one concrete case from entry to outcome. Name the actual callers, services, queues and stores. Put each operation on the participant that performs it. Label arrows with calls, arguments, returns and writes. Show who produces each important value and exactly who receives it. A successful write does not imply the caller received the written value.
2. Separate threads or machines into lanes. Mark the call, wait or message that establishes each ordering guarantee. Label an illustrative interleaving as one possible sequence. Show a different ordering if it changes the outcome.
3. Add repeat visits, failures or retries where they change the answer. Show the store contents and operation counts when they explain a difference.
4. Check every arrow against the source, including return types, callbacks, early exits and failure paths. Cite the relevant methods. Mark proposed behaviour and unverified assumptions explicitly.

For an interactive walkthrough, keep the full diagram visible. Highlight the current path with a brief caption per step. Let the reader step back and restart. Walk every scenario and check that displayed values, highlights and counters agree with the trace, including after reset.

## Keeping substantial interactive work

For substantial interactive walkthroughs, follow **Where it lives** and **Revisions** in the installed `prototype/SKILL.md`. Use `issue-tracker` for ticket updates. When asked to retire a walkthrough, follow `prototype/RETIREMENT.md`. Read these references directly without starting a visual exploration.
