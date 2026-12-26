# Writing an agent brief

Give a fresh agent enough context to act independently. Write for someone opening the ticket weeks later. Consolidate the current agreement, superseding obsolete proposals explicitly where they might mislead. Keep project details appropriate for the ticket's audience.

Use as much of the following as earns its place. A small bug may take one paragraph.

## Agent brief

Identify the category and summarise the assignment in the opening line.

- **Problem.** Who encounters it, what they are trying to do, what happens now and why it matters. Include a concrete example, reproduction or relevant findings. For a PR, describe what the diff already achieves and what remains.
- **Assignment.** Say what to deliver this time and where to stop. Distinguish an investigation, a comparison or a trial with an acceptable partial result from a commitment to ship. For connected work, identify prerequisites and what can proceed independently.
- **Decisions.** Preserve agreed behaviour, constraints, compatibility promises and deliberate compromises with their reasons. Name interfaces when they are part of the agreement. Prefer durable domain terms and observable behaviour to file locations, line numbers or instructions tied to today's implementation.
- **Judgment.** Leave room to choose the implementation. Where a decision was deliberately left open, give the principle or example to decide by. Identify any finding that would invalidate the approach, what to bring back and what can continue meanwhile.
- **Evidence.** Give concrete ways to recognise success at this stage. For an investigation, specify what to learn and what decision it informs. Leave the checks to the agent unless a particular check matters.
- **Later.** Mention a broader ambition only when it explains a choice or prevents a misunderstanding. Keep future ideas and optional improvements out of acceptance criteria.

## Examples

### A bug ready now

> Search loses the active filter when a reader opens a result and returns. Reproduced with the date filter, including on the latest release. Preserve the query, filters and page on return. A fresh search should still start on page one. The implementer can choose how to store that state.

### A large problem with a limited commitment

> Editors need to compare proposed changes before publication. Eventually they may want a complete revision history. For this trial give them a read-only comparison of one draft with its published version, using the existing editor. Let them try a short correction and a long insertion. They should be able to identify what changed without reopening the original. Leave the layout to the implementer. If the editor has no stable published snapshot, report what it actually retains before designing new storage. Publication and history management can wait.

### An investigation ready before the fix

> Imports sometimes leave duplicate records after a timeout. Establish whether the server committed before the client retried. Trace one reproducible case across both sides and identify which component can recognise a repeated request. If reproduction fails, report what the evidence rules out and the smallest observation still missing. Leave retry policy and production changes for the next decision.

### An external PR

> The contributor's JSON option produces valid output for successful searches. Errors still emit prose. Finish the diff so scripts can read failures from the same stream as successes, with a JSON object containing an `error` string. Keep exit codes and ordinary text output unchanged. Cover both outcomes. Other commands are outside this request.
