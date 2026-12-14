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

Keep each standalone walkthrough in its own local Git repository at `~/.agents/prototypes/<project>/<experiment>/`. Use a project branch for an integrated walkthrough. Commit before each presentation, explaining what changed and why. Branch from the relevant commit to explore a different direction and retain earlier branches. Report the path or branch, commit and launch instructions to the user and on any relevant ticket using `issue-tracker`. Keep the history available while feedback is pending.

When asked to retire the walkthrough, read `RETIREMENT.md` in the installed `prototype` folder for the archive and restore procedure. Keep the work if its question is still open.
