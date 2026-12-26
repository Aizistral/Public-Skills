# Tracker operations

Use `issue-tracker` for project conventions, role mappings and operations. Resolve a bare number against the project's tracker. Where the tracker accepts external pull requests as requests, treat a PR as an issue with code attached.

## Direct requests

- **Show what needs attention.** Group unlabelled items, `needs-triage` items and `needs-info` items with reporter activity since the last triage notes. Give counts and one line per item, oldest first within each group. When PRs are in scope, tag each line `[issue]` or `[PR]`. Discover only external PRs as defined by the project. Honour explicitly named PRs regardless of author. Let the user pick.
- **Show a queue.** For a named role such as `ready-for-agent`, list that role directly.
- **Change a state.** Apply an explicit override directly. Flag unusual transitions and ask before making those. A label-only request needs no new brief.

## Evaluate a request

Read the body, comments, labels, author, dates and any PR diff. Reconcile previous decisions with new evidence, reporter replies and the current code. Report what changed. Reuse settled answers.

Search by domain concept for existing behaviour and say where you checked. Consult [OUT_OF_SCOPE.md](OUT_OF_SCOPE.md) and check `.out-of-scope/*.md` for similar rejected proposals. Surface any match with the reason so the maintainer can reconsider it.

For a bug, try the reporter's reproduction. For a PR, check the actual diff against the claim and run relevant checks. Report what you confirmed, what failed and what you couldn't establish. If evidence is missing, distinguish a question only the reporter can answer from an investigation an agent can undertake.

Use the discussion in [SKILL.md](SKILL.md) to recommend a category and disposition with reasons. Apply decisions the maintainer has authorised. If they only asked for advice, leave the tracker alone.

## Record the outcome

Use one category (`bug` or `enhancement`) and one state per triaged item. Resolve conflicting state labels with the maintainer before changing them. Unlabelled items normally start at `needs-triage`. Move to the agreed outcome as soon as it is known.

- `ready-for-agent` — Post an [agent brief](AGENT_BRIEF.md) for the agreed step. For a PR, describe what remains on the existing diff.
- `ready-for-human` — State what requires human action and why, using the same brief structure where useful. For a PR this means ready for a human to merge.
- `needs-info` — Record what's established and the specific missing facts the reporter can supply. Revisit when they reply.
- `needs-triage` — A maintainer decision remains open. Preserve material progress and the point to resume. A deferred idea can stay here.
- `wontfix` — Close with the reason. For existing functionality point to the implementation. For a rejected enhancement, including one submitted as a PR, record the rejection per [OUT_OF_SCOPE.md](OUT_OF_SCOPE.md). Only rejected enhancements belong there. Bugs, existing features and deferrals stay out.

When work is ready on only part of a larger issue, make the assignment explicit. Keep the parent’s outstanding commitments visible. Where separate tickets are warranted and authorised, link them and put readiness on the actionable work.

Verify the resulting state and link the user to the decision or brief.
