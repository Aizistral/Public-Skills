---
name: code-review
description: Review branches, commits, PRs and uncommitted changes for project standards and applicable requirements. Use for completion reviews and explicit requests to assess complexity.
---

# Code review

For ordinary review, run **Spec then Standards** for a substantive specification such as a ticket or an explicit Spec request. Otherwise run **Standards only**. Review the complete task change.

Review alone does not authorize code edits, commits, or pushes. Implementing callers follow [COMPLETION.md](references/COMPLETION.md) for corrections and handoff.

**Complexity is a separate, advisory review.** Run it only when the user asks. A request for Complexity alone goes straight to step 4 with the named design, subsystem or change. For a diff, establish the target in step 1 first. If requested alongside ordinary review, report it separately. Its recommendations neither expand the assignment nor block delivery.

## 1. Establish the review target

- Use the fixed point supplied by the user or the caller's recorded pre-task revision. If neither exists and it cannot be established from task context, ask for it.
- Resolve the fixed point and record its SHA. For branch comparisons, resolve the merge-base once with `git merge-base <fixed-point> HEAD`; keep that base fixed across rounds. Record the reviewed HEAD SHA and `git log <base>..HEAD --oneline`.
- For committed work, review `git diff <base> <reviewed-head>`. Confirm it covers the task and is nonempty.
- For explicitly uncommitted work, review `git diff <base>` plus new files listed by `git ls-files --others --exclude-standard`. This includes staged and unstaged changes. Read new files directly. Record HEAD and that the target is the live working tree; do not archive diffs or file snapshots. Keep the tree stable while reviewers inspect it.
- Identify pre-existing unrelated edits and exclude them from task scope without discarding them. Never omit task files merely because they are untracked.
- For correction rounds, provide both the previous reviewed revision-to-current diff and the full base-to-current diff, previous findings and identifiers, and the implementer's dispositions. For uncommitted work, use the full current task change again.

## 2. Resolve the spec when that axis applies

Use the supplied ticket, spec, or agreed conversation requirements. The project's tracker document is `docs/ISSUE_TRACKER.md`, relative to the project guide wherever that guide is kept.

Fetch referenced tickets using the project tracker workflow. Include relevant clarifications and accepted tradeoffs. If an explicit Spec request has no discoverable requirements, ask for them. If none exist, report the skipped Spec review and continue with Standards. Report inaccessible required sources as incomplete coverage.

## 3. Locate project guidance

Resolve the authoritative project `AGENTS.md`/`CLAUDE.md` location, following any delegation from the source checkout to external project documentation. Pass the guide location (or its absence) and source checkout path to the Standards reviewer. Standards discovery and reading belong to that reviewer; the coordinator prepares task context and dispatches it without loading standards documents.

## 4. Dispatch reviewers

Read [REPORTING.md](references/REPORTING.md) and assign one task archive location and round number before dispatch. Use a dedicated subagent with fresh context for each applicable review. Follow session model selection instructions. Reviewers report findings and leave corrections to the implementer.

When Spec applies, collect its report first. Implementers follow [COMPLETION.md](references/COMPLETION.md) for corrections before Standards. For standalone review, run Standards on the supplied change and include any outstanding Spec findings as context.

Give each reviewer the scope, sources, archive location, round number and any previous findings. For changes include the comparison base, reviewed revision or working tree and exact diff commands.

**Standards brief:** Give the Standards reviewer the path to [Standards review](references/STANDARDS_REVIEW.md) and instruct it to read and follow that reference. It owns standards discovery, reading, and application, and returns findings with rule citations and coverage limitations.

**Spec brief:** Identify missing or partial requirements, unrequested behavior, and implementations that appear to satisfy the spec but behave incorrectly. Cite the requirement and code location, explain the consequence, and suggest a conceptual remedy. Preserve all actionable findings without a word cap.

**Complexity brief:** Only on explicit request, supply the scope, outcomes, constraints and relevant design or code to a reviewer following [Complexity review](references/COMPLEXITY_REVIEW.md).

When Standards applies, give its reviewer the settled requirements and user decisions. It assesses the chosen implementation within those decisions; ordinary Standards corrections return to Standards alone.

Reviewers write their own immutable per-round reports when they have findings, following REPORTING.md. For a clean review, return a clear no-findings result and coverage limitations without creating a report file. Return report paths to the caller.

## 5. Return findings

Return findings by axis with identifiers, report links and coverage limitations. Preserve disagreements and distinguish breaches of agreed requirements from suggestions to change them.

For standalone review, summarize the findings and link the original reports. Leave recommendations available for discussion without requiring a response.

For implementation, reconcile Spec and Standards findings under [COMPLETION.md](references/COMPLETION.md).
