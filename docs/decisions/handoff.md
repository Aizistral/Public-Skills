# `handoff`

## A fork, so that the model can invoke it

Upstream `handoff` can only be invoked by the user, which keeps it out of the list of skills the model sees. This repository keeps a fork whose only difference is that model invocation is allowed: `disable-model-invocation: false` in `SKILL.md` and `allow_implicit_invocation: true` in `agents/openai.yaml`.

A skill reference typed into a message that steers a running turn can reach the model as plain text, without the skill's instructions. This was reproduced with T3 Code 0.1.13 and Codex CLI 0.172.0: a skill hidden from the model held a code word, and an agent told not to look for it returned the word when the reference opened a turn and nothing when the same message steered a running one. T3 Code sends the reference to Codex as plain text in both cases, so it is Codex that expands a reference at the start of a turn and not on a steer. With the skill hidden from the model, the agent then has neither the instructions nor a catalogue entry, and either calls the skill missing or invents a handoff procedure of its own. Leaving the skill discoverable lets the agent find the installed workflow in that case.

The fork costs a merge at every upstream refresh. Drop it when explicit references are known to arrive reliably in every environment the skill is used in. The test above is the check to repeat: one run with one model, sent through thread tools and not typed.
