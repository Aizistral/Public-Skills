---
name: retro
description: "Conduct a retrospective on a coding session."
disable-model-invocation: true
---

The user has asked for a **retrospective**. You are suggesting improvements to the coding agent's **environment** to improve future runs.

## Steps

1. Read the requested session, defaulting to this one. Inspect tool calls and results as well as messages. Look for wrong turns the user never saw, such as repeated failed commands, missed instructions or a workaround rediscovered several times.
2. Trace each problem to its cause. Check what guidance, tools and automated checks already exist and whether the agent could find and use them. A missing check alone is not a finding.
3. Consider deleting a redundant instruction, simplifying a step or repairing an existing check before adding anything. Prefer a deterministic check for a recurring mechanical error when the benefit justifies the upkeep. Leave judgement calls to reviewers. Consult `writing-for-agents` for changes to guidance.
4. Present candidates in order of impact. For each, cite the observed friction, explain its cost and identify the smallest change likely to prevent a repeat. Say when the evidence supports no change.
