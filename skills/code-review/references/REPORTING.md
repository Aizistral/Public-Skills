# Review reports

## Archive and rounds

Use `~/.agents/review-reports/<project>/<YYYY-MM-DD>_<ticket-or-task>_<unique-suffix>/`. Expand `~` to the actual user's home. Use filesystem-safe names and a unique suffix so concurrent tasks do not collide. Create the directory only when there is a report to save; choose its location before dispatch so all reviewers and stages share it. Reports stay outside repositories and are retained until the user cleans them up.

Each reviewer writes `round-<n>-standards.md`, `round-<n>-spec.md` or `round-<n>-complexity.md` if it has findings. Advance the round for a correction pass or the later Standards stage. Keep prior round reports unchanged. A clean reviewer returns its result to the caller without creating an empty file. Never overwrite a completed round on a resumed task; inspect existing files and advance the round.

## Reviewer report

Record project/source checkout, task or spec source, round, axis, reviewed design or code scope, comparison base and HEAD where applicable, and coverage limitations. For uncommitted work, identify the live working-tree target and review time; source locations are historical pointers, not a preserved code snapshot.

Assign task-scoped identifiers `STD-001`, `SPEC-001` or `CPX-001`, etc. Retain the identifier when revisiting the same finding; new findings use the next unused number for that axis. Read earlier reports to avoid collisions. The axis prefixes let reviewers write independently.

For each finding include:

- Identifier, title, and whether it is a requirement breach, preference, or advisory design concern.
- Relevant design passage or source file, symbol and lines at the reviewed revision.
- The standard or spec requirement supporting the finding, with its source; for Complexity, the requirement or design choice causing the evidenced maintenance burden and the benefit it serves.
- What is problematic and the concrete consequence or risk.
- The conceptual change recommended by the reviewer, with enough rationale to understand it later. Complexity reports include investigated alternatives and their consequences, the recommendation, and any limitation preventing an established remedy or recommendation.

There is no fixed word limit. Preserve useful evidence and explanation without padding. Worked implementation plans and solution snippets are optional, not required. Reports are the reviewers' written assessments, not a record of private internal reasoning.

## Unresolved findings summary

The implementing agent writes `unresolved.md` for remaining Spec and Standards findings, including disputed or deferred recommendations. Remove an obsolete summary once these are resolved. A requested Complexity assessment stands on its own.

Record task, final reviewed revision or working-tree target, and validation or coverage limitations. Group findings by axis and retain their identifiers. For each include the following.

- Relevant code pointers, including the reviewed revision and current location if it moved.
- The concern and why the reviewer considered it problematic.
- The reviewer's conceptual recommendation, or the stated limitation when none was established.
- Why the concern remains, distinguishing the implementer’s judgment from any user decision.
- A link to the original report and later relevant round reports.

Briefly summarize unresolved findings and link the summary and supporting reports using absolute paths. If all findings were addressed, say so and link any reports without creating an empty summary.
