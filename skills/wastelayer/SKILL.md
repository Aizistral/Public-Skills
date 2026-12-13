---
name: wastelayer
description: "Implement an existing spec and its tickets as one implementation unit, through authorized delivery."
disable-model-invocation: true
---

# Wastelayer

Coordinate end-to-end implementation of a well-defined spec and its tickets on an integration branch. Dispatch ready tickets concurrently, each implementer isolated from the others; integrate serially and unlock dependents after prerequisites are integrated. Planning and ticket creation precede this workflow.

## Establish the implementation unit

Read the spec, tickets, subsequent clarifications, and supplied prototypes or prewritten interfaces. Follow project instruction pointers to tracker and domain documents, resolving paths from the containing document. Reconcile requirements, contracts, dependencies, and the authorized delivery endpoint sufficiently to assign coherent work. Raise discovered contradictions; a fresh exhaustive specification audit is not an entry requirement.

Record the original branch, pre-task HEAD, and existing edits. Keep that task base fixed through final review. Settle where the work happens under [checkouts](../checkouts/SKILL.md) before creating anything: first your own checkout, where the integration branch is then created, and then an isolated checkout for each concurrent implementer, starting from a committed integration revision. Where implementers cannot be isolated, dispatch tickets one at a time.

Before parallel implementation, dispatch a compatibility aligner to assess ticket boundaries, shared interfaces, dependencies, and likely overlap. Establish ownership of shared work and communicate it to implementers.

## Brief and dispatch

Start every agent with a fresh context window. Give each agent its task, applicable project instructions, requirements and decisions, working revision, authority, and expected result. Use context pointers for supporting material. Supply only the relevant instructions:

- **Implementers:** assign code changes, validation, commits, ticket reviews and corrections. Supply the branch each works on, the path of a worktree you made for it, [Wastelayer ticket completion](../code-review/references/WASTELAYER_TICKET_COMPLETION.md), a distinct review archive and ticket finding namespace, and the required delivery actions. Request the committed revision, validation evidence, review reports, choices, and remaining concerns.
- **Aligners:** supply the candidate revision, integration revision, concurrent work, remaining tickets, and the compatibility checks and integration authority below. Request necessary corrections and their evidence; repository edits belong to implementers.
- **Reviewers:** use the axis-specific briefs and references in [code-review](../code-review/SKILL.md), supplying the review scope, requirements, decisions, and finding dispositions. Specify that you resolve judgment calls within agreed requirements; user-reserved decisions remain pending until the user decides.

In each brief, require prompt reporting of suspected requirement conflicts, consequential gaps, and unproductive loops, with evidence and recommendations where available. Concerns must arrive as they emerge, before ticket completion. You own user communication and feedback; agents report to you. Tell implementers arranging their own reviewers to carry these instructions and decision authority into those briefs.

Keep original implementers resumable for corrections, or give replacements their branch, context, and review obligations. Track ready, integrated, and decision-blocked work distinctly.

## Oversee and decide

You own escalation decisions. Actively reassess accumulated effort, recurring failures, fixes undoing earlier fixes, growing machinery for narrow guarantees, and lack of meaningful progress across implementation, alignment, and review corrections. Time and effort are evidence, not numerical thresholds. Reassess diagnosis and requirement cost; status collection and subagent reports do not replace this oversight.

Resolve implementation judgment and review findings, including Complexity concerns, within agreed requirements and validation procedures. Use established project conventions for low-impact gaps and record consequential assumptions.

Obtain user input for changes to agreed requirements, protected interfaces, validation or acceptance guarantees, and explicitly user-reserved decisions. Escalate material ambiguity or omissions affecting user-visible behavior, public contracts, data integrity, or the meaning of acceptance, even when no specification sentence would be overturned.

Challenge requirements whenever evidence warrants it, including before implementation. Present the requirement or gap, evidence and cost, alternatives with observable product consequences, and a recommendation where available. Distinguish simplification benefits from whether an alternative removes the current blocker. Failed attempts and a completed alternative are not prerequisites.

When a subagent disputes whether escalation is necessary, resolve its specific objection against the requirements and record your reasoning. Disagreement alone triggers neither user escalation nor another independent assessment. Continue when you substantiate an ordinary choice as already authorized; material ambiguity requires user input regardless of convenience.

### Pending decisions and feedback

Present required user decisions promptly. Pause affected work and blocked dependents while independent work continues. Direct bounded investigation or work useful under either outcome where worthwhile. Substantial implementation of a challenged but still-approved requirement depends on whether the work remains worthwhile, not merely whether the old spec permits it. Keep unapproved relaxations out of implementation and dependent assumptions. Provisional choices within your authority may support dependent work; integration does not approve pending user decisions.

Retain explicit approval boundaries. Decisions that project guidance reserves for the user stay reserved: obtain one that must precede implementation first, and collect one that the guidance allows after initial implementation before integrated review. Neither permission delays a requirement challenge nor overrides pending-work limits.

Apply user decisions across affected specifications/tickets, assignments, implementers, reviewers, validation, and review coverage. Refresh invalidated coverage before relying on it. Communicate decisions to affected agents rather than retaining them only in your conversation. Reopen settled decisions only with new evidence.

## Align and integrate

For each ready ticket, dispatch an aligner to assess the latest integration revision, other active branches/open MRs, and remaining tickets. Check conflicts, duplicated responsibilities, inconsistent assumptions, and unexpected downstream effects.

Control the integration queue: allow one active alignment-and-merge operation while independent implementation continues. Keep concurrent tickets on their recorded bases, incorporating the current integration tip before finalizing integration; refresh affected validation and review when that state changes.

Return identified code corrections, including conflict resolutions requiring edits, to the responsible implementer for validation, commits, and appropriate independent re-review. Recheck alignment afterward. Mechanical integration does not automatically repeat every review; behavior, interface, and design changes need coverage. Preserve distinct implementation and correction commits.

Authorize aligners to reconcile tracker descriptions, checklists, and implementation ownership against verified work delivered elsewhere, with explanatory links and preserved requirements/dependency accuracy. After compatibility and ticket requirements are satisfied, they integrate the ticket and perform its authorized MR and closure actions. Keep acceptance/publication tickets open until their remaining obligations are fulfilled.

## Complete and deliver

Validate the integrated result against full-unit requirements. Collect ticket reports, choices, dispositions, and pending decisions. Assess the entire change from the original task base, including dependencies introduced by earlier tickets. Resolve remaining user-reserved decisions before integrated review and validate the selected approaches.

Arrange independent **Spec + Complexity**, then **Standards**, using [code-review](../code-review/SKILL.md)'s target preparation, reviewer briefs, and correction rounds. Supply ticket findings and accepted decisions. Resolve judgment calls under your authority above; this replaces the ordinary requirement for user disposition of every Complexity concern. Return code corrections to responsible implementers or replacements; assign new implementers when none naturally fits the scope. Settle and re-review the Spec/Complexity corrections before Standards; ordinary Standards corrections return to Standards alone.

Use [reporting](../code-review/references/REPORTING.md)'s archives and findings accounting. Qualify combined finding identifiers by ticket. Distinguish coordinator-accepted tradeoffs, user-accepted tradeoffs, and pending user decisions, recording the deciding party and reasoning. Coordinator disposition within your authority satisfies the ordinary Complexity decision gate; retained concerns and tradeoffs still belong in the unresolved summary and final report.

Complete the delivery authorized by the user's request and applicable guidance after required decisions, reviews, and validation are settled. Reconcile tracker completion and preserve evidence. Retain recoverable work when blocked. Report the delivered revision and endpoint, validation limitations, remaining concerns, and accepted tradeoffs.

## Delivery defaults

These apply unless the request or the project says otherwise.

Each ticket implementer commits, validates, completes ticket-stage review, and pushes its work, then opens a ready merge request targeting the designated integration branch. Implementers update acceptance checklists but do not merge their MRs or close tickets. The coordinator controls the integration queue; aligners merge ticket MRs and close satisfied tickets under Wastelayer's alignment rules. These intermediate MRs and tracker updates are authorized before unit completion; final delivery remains gated on the unit's decisions, validation, and reviews.

After those gates pass, push the integrated work and open one ready merge request targeting the branch checked out when the task began. Leave this final MR open unless the request authorizes merging. The coordinator owns final delivery and remaining issue closure; keep acceptance/publication tickets open until their obligations are fulfilled.

Additional or overriding delivery instructions may authorize final merging, Maven publication, or another endpoint. Complete that authorized endpoint without routine reconfirmation.

Keep ticket checkouts available for corrections until their MRs are merged and their work is preserved remotely. Once the authorized endpoint is reached and the work is preserved, each checkout is left in place or removed as [checkouts](../checkouts/SKILL.md) says of its owner.
