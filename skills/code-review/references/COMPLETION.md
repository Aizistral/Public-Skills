# Completing code changes

Used by implementing agents whose instructions require it. Review-only requests use SKILL.md without performing implementation actions.

Prototyping jobs and tasks that are limited to non-code changes are exempt from code review, unless explicitly invoked by the user. For exempt tasks, skip this workflow's code-review stages; perform applicable validation and authorized commit, push, and tracker actions.

A project guide may add checkpoints to this workflow, such as a workflow to read at task start or a decision the user makes before review. Perform each where the guide places it.

1. At task start, record the pre-task HEAD and any pre-existing edits. Implement the authorized change and perform the project's applicable validation.
2. Commit task changes by default unless the user instructs otherwise. Include only task-owned changes; preserve unrelated work. This default does not itself authorize pushing.
3. Invoke [code-review](../SKILL.md) before handoff or any authorized push. Follow its review selection and order. Every non-exempt change receives Standards review.
4. Resolve routine engineering choices within the assignment. If a finding exposes a missed mandatory project checkpoint, an unresolved conflict with a decision record or a change to the agreed outcome that requires user judgment, explain the concrete conflict and seek that decision.
5. Reconcile each Spec and Standards finding against the requirements and cited rules. Correct defects within scope. Explain any disputed or deferred findings. Validate corrections and commit each correction round separately, preserving earlier commits unless the user instructs otherwise.
6. Have the same review axis reassess its corrections until reviewed. Supply the correction diff, full task diff, prior findings and dispositions. Finish Spec corrections before dispatching Standards on the full change. Return ordinary Standards corrections to Standards alone.
7. If the user requires uncommitted work, keep it uncommitted throughout. Review the full live task diff, including new files, in each round. Do not save diff archives or file snapshots. Keep the working tree stable during review.
8. Follow [REPORTING.md](REPORTING.md). Preserve original reports and summarize unresolved findings. Advisory recommendations can remain open without delaying delivery. Report failed required validation and incomplete review. Respect existing authorization boundaries.
9. Finish authorized push and tracker actions. Briefly report unresolved concerns and limitations, linking the summary and original reports when present.
