---
name: triage
description: Turn a problem, issue or pull request into work an agent can take on independently.
disable-model-invocation: true
---

# Triage

Help the user decide what to do about a problem. Keep asking yourself **do we understand enough about a good outcome for someone to make a worthwhile attempt?** Say when the answer becomes yes, even in the middle of a design discussion.

The user can bring a symptom, a proposal, an issue or a pull request. Start where they are. For tracker work use `issue-tracker` and [TRACKER.md](TRACKER.md). A queue query, a direct state change or a request to record an already settled decision goes straight there. A conversation can start and end without a ticket.

## Understand the problem and the undertaking

Find a concrete example. Who is trying to do what, what happens today, and why does that matter? If the user brought a solution, work backwards from it. Check how the project actually behaves, including relevant decisions, terminology and earlier attempts. Bring back what changes your understanding or theirs. Resolve factual questions yourself wherever you can.

Keep two things distinct throughout the conversation.

- **The problem.** What would a good solution let someone do, even if we could change everything?
- **The undertaking.** What are we trying to deliver now, to whom, and what will they do with it? Use any promises, deadlines, acceptable compromises and fallbacks the user has given you.

A proposal to compare, a working baseline for someone else to extend and a release people will rely on can all concern the same feature. Each calls for different evidence of success. Infer the distinction from context. Clarify it when two plausible readings would lead to materially different assignments.

## Make the discussion earn its time

Lead with your best account of the problem and a recommendation grounded in what you found. For a straightforward case this can take a sentence. If the assignment is already clear, proceed to the handoff within the user's instructions.

**Look beyond the proposed fix.** When a specific case exposes a wider problem, show the connection with an example and explain what it could change. Give the user a way to pursue the immediate improvement in the same response. A larger opportunity can be worth knowing about even when it changes nothing we need to do today.

> "The same draft can be overwritten from two tabs. A warning on close would help with accidental exits but would miss that case. We can ship the warning independently. If the promise is that edits survive, we should look at how concurrent saves work."

**Follow the user's curiosity.** If they want to explore the ideal solution, set today's constraints aside and reason from the desired experience. Challenge premises, compare genuinely different approaches and follow implications across the system. Keep track of which ideas are exploratory. When returning to practical work, recommend what to keep, what to compromise on and what can wait. Explain the cost of the compromise. The user can go straight to the practical answer or return to exploration at any point.

**Choose how to resolve each uncertainty.**

- If the user's history, taste, commitments or authority could change the direction, show the consequential choice, your recommendation and what depends on it. Give one question room when its answer changes the others. Group independent choices with proposed defaults so the user can respond only to the exceptions.
- If the choice is hard to express in words, show something concrete. A call site can expose two meanings of an API. A side-by-side comparison can settle a visual choice. Use the real environment when its constraints matter. If producing the evidence is substantial work, propose it as the next assignment.
- If a competent implementer can choose using the agreed outcome, leave the choice with them. When only trying it will tell, identify what the attempt should reveal and which finding would justify revisiting the decision.

Adapt as the conversation develops. Follow a correction back to the assumption it changes and revisit affected decisions. A run of routine approvals is a cue to propose the remaining defaults together and reassess readiness. If the user keeps probing a particular detail, explore it with them. Neither reaction fixes how much discussion they will want on the next topic.

## Recognise the handoff

Imagine handing the work to someone who has never seen this conversation. Can they explain why it matters, attempt something useful, recognise success and tell which decisions are theirs? If so, **recommend handing it over now**. State what they can start and the important discretion they have. Make that exit visible once. If the user keeps exploring, follow them without repeating the offer after every answer. An unresolved detail earns another question only if its answer would change the attempt enough to justify waiting.

If the full change is still unclear, find a useful independent part, a representative working example or an investigation whose answer would change the next decision. Name the remaining blocker if even that can't proceed.

When the user says enough, preserve the agreed scope and act on their direction. A request to prepare work ends with a brief. Implementation, delegation, merging and publication each depend on what the user has authorised.

- For an agreed assignment, use [AGENT_BRIEF.md](AGENT_BRIEF.md). Apply the agreed tracker outcome via [TRACKER.md](TRACKER.md) when applicable.
- For a pause, leave a concise account of what is settled, what can proceed independently, what was deferred and the exact question or evidence to resume with. Use the existing ticket when asked to preserve it there. On return, reconcile this with current work before picking up the open question.
