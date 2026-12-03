---
name: code-review
description: "Review code changes with independent Spec and Complexity reviewers followed by Standards for implement workflows, substantive specs or tickets, or explicit Spec requests; otherwise Standards only. Use for branches, commits, PRs, uncommitted work, and project-required completion reviews."
---

# Code review

For Wastelayer ticket implementations, [Wastelayer ticket completion](references/wastelayer-ticket-completion.md) overrides stage selection. For all Wastelayer reviews, apply the decision authority and dispositions supplied in the review brief. The review mechanics and axis-specific briefs below still apply.

Review the complete task change. Use **Spec + Complexity, then Standards** when called by `implement`, when work has a substantive specification such as a ticket, or when Spec review is explicitly requested (including requests using the former Standards + Spec terminology). Complexity accompanies Spec wherever it applies. Otherwise use **Standards only**; a brief ordinary request does not require Spec or Complexity.

Review alone does not authorize code edits, commits, or pushes. Implementing callers follow [completion.md](references/completion.md) for corrections and handoff.

## 1. Establish the review target

- Use the fixed point supplied by the user or the caller's recorded pre-task revision. If neither exists and it cannot be established from task context, ask for it.
- Resolve the fixed point and record its SHA. For branch comparisons, resolve the merge-base once with `git merge-base <fixed-point> HEAD`; keep that base fixed across rounds. Record the reviewed HEAD SHA and `git log <base>..HEAD --oneline`.
- For committed work, review `git diff <base> <reviewed-head>`. Confirm it covers the task and is nonempty.
- For explicitly uncommitted work, review `git diff <base>` plus new files listed by `git ls-files --others --exclude-standard`. This includes staged and unstaged changes. Read new files directly. Record HEAD and that the target is the live working tree; do not archive diffs or file snapshots. Keep the tree stable while reviewers inspect it.
- Identify pre-existing unrelated edits and exclude them from task scope without discarding them. Never omit task files merely because they are untracked.
- For correction rounds, provide both the previous reviewed revision-to-current diff and the full base-to-current diff, previous findings and identifiers, and the implementer's dispositions. For uncommitted work, use the full current task change again.

## 2. Resolve the spec when that axis applies

Use the supplied ticket, spec, or agreed conversation requirements. Follow project `AGENTS.md`/`CLAUDE.md` pointers to issue-tracker configuration, including external project documentation. Resolve paths relative to the containing document; `docs/issue-tracker.md` in the source checkout is the default location, and `docs/agents/issue-tracker.md` an older one. Missing the default file does not require rerunning setup when a project pointer exists.

Fetch referenced tickets using the project's tracker workflow. Include relevant user clarifications and accepted tradeoffs. If a request for Spec review has no discoverable requirements, ask for them; if the user confirms there is no spec, use Standards only and report that Spec and its accompanying Complexity axis were skipped. An inaccessible required source is incomplete coverage, not a passed review.

## 3. Locate project guidance

Resolve the authoritative project `AGENTS.md`/`CLAUDE.md` location, following any delegation from the source checkout to external project documentation. Pass the guide location (or its absence) and source checkout path to the Standards reviewer. Standards discovery and reading belong to that reviewer; the coordinator prepares task context and dispatches it without loading standards documents.

## 4. Dispatch reviewers

Read [reporting.md](references/reporting.md) and assign one task archive location and round number before dispatch. Use a dedicated subagent for each applicable axis, started with a fresh context window. Follow the session's model selection instructions. Reviewers inspect code and produce findings; they do not correct the implementation. The primary agent owns dispatch and preparation of user decisions.

When Spec applies, dispatch Spec and Complexity in parallel against the same stable implementation. Collect both reports before review-driven corrections. For implementation, resolve user decisions and complete the Spec/Complexity correction rounds under [completion.md](references/completion.md) before dispatching Standards; for standalone review, use the return path in step 5 when decisions or corrections remain. For Standards-only review, dispatch Standards directly.

Give each reviewer the target/base SHAs or working-tree target, exact diff commands, task scope, resolved source paths, archive location, round number, and previous findings when present.

**Standards brief:** Give the Standards reviewer the path to [Standards review](references/standards-review.md) and instruct it to read and follow that reference. It owns standards discovery, reading, and application, and returns findings with rule citations and coverage limitations.

**Spec brief:** Identify missing or partial requirements, unrequested behavior, and implementations that appear to satisfy the spec but behave incorrectly. Cite the requirement and code location, explain the consequence, and suggest a conceptual remedy. Preserve all actionable findings without a word cap.

**Complexity brief:** Give the Complexity reviewer the path to [Complexity review](references/complexity-review.md) and instruct it to read and follow that reference. Supply the agreed outcomes, requirements, accepted tradeoffs and relevant integration context. It independently assesses maintenance burdens and prepares evidenced concerns for user judgment.

Give the final Standards reviewer the settled requirements and user decisions. It assesses the chosen implementation within those decisions; ordinary Standards corrections return to Standards alone.

Reviewers write their own immutable per-round reports when they have findings, following reporting.md. For a clean review, return a clear no-findings result and coverage limitations without creating a report file. Return report paths to the caller.

## 5. Return findings

Keep results separate by axis. Return all finding identifiers, report links, and coverage limitations to the caller; do not filter findings by ticket scope or discard recommendations because the caller may decline them. A Spec breach and a Complexity proposal to change the same requirement can both be valid; present their relationship rather than suppressing either.

For a standalone review, summarize findings per axis and link the original reports. If design/specification decisions or corrections remain necessary, return the Spec/Complexity findings with Standards explicitly pending; review alone does not authorize implementing their remedies. Resume the final stage when the settled implementation is available.

For implementation, the primary agent presents user decisions and reconciles findings under [completion.md](references/completion.md). Accepted Complexity tradeoffs remain reportable; concerns awaiting user judgment are pending decisions, not recommendations the implementer may unilaterally defer.
