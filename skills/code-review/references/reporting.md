# Review reports

## Archive and rounds

Use `~/.agents/review-reports/<project>/<YYYY-MM-DD>_<ticket-or-task>_<unique-suffix>/`. Expand `~` to the actual user's home. Use filesystem-safe names and a unique suffix so concurrent tasks do not collide. Create the directory only when there is a report to save; choose its location before dispatch so all reviewers and stages share it. Reports stay outside repositories and are retained until the user cleans them up.

Each reviewer writes `round-<n>-standards.md`, `round-<n>-spec.md` or `round-<n>-complexity.md` if it has findings. Spec and Complexity share a round when dispatched together; advance the round for a correction pass or the later Standards stage. Keep prior round reports unchanged. A clean reviewer returns its result to the caller without creating an empty file. Never overwrite a completed round on a resumed task; inspect existing files and advance the round.

## Reviewer report

Record project/source checkout, task or spec source, round, axis, fixed comparison base, reviewed HEAD, and coverage limitations. For uncommitted work, identify the live working-tree target and review time; source locations are historical pointers, not a preserved code snapshot.

Assign task-scoped identifiers `STD-001`, `SPEC-001` or `CPX-001`, etc. Retain the identifier when revisiting the same finding; new findings use the next unused number for that axis. Read earlier reports to avoid collisions. The axis prefixes let reviewers write independently.

For each finding include:

- Identifier, title, and whether it is a requirement breach, preference, or advisory design concern.
- Source file, relevant symbol and lines at the reviewed revision.
- The standard or spec requirement supporting the finding, with its source; for Complexity, the requirement or design choice causing the evidenced maintenance burden and the benefit it serves.
- What is problematic and the concrete consequence or risk.
- The conceptual change recommended by the reviewer, with enough rationale to understand it later. Complexity reports include investigated alternatives and their consequences, the user decision sought, and any limitation preventing an established remedy or recommendation.

There is no fixed word limit. Preserve useful evidence and explanation without padding. Worked implementation plans and solution snippets are optional, not required. Reports are the reviewers' written assessments, not a record of private internal reasoning.

## Unresolved findings summary

The primary agent owns `unresolved.md`. Create it if findings remain after corrections, including disputed findings, ordinary recommendations declined due to scope or perceived lack of benefit, and user-accepted Complexity tradeoffs. Reconcile all original and subsequent findings before writing it; do not silently drop advisory findings. Remove an obsolete summary only when neither unresolved findings nor accepted tradeoffs remain, retaining original round reports.

Record task, final reviewed revision or working-tree target, and validation/coverage limitations. Group findings by axis, preserving their identifiers. Within Complexity, distinguish user-accepted tradeoffs from concerns still awaiting user disposition. The latter indicate pending work, not a completed review. For each include:

- Relevant code pointers, including the reviewed revision and current location if it moved.
- The concern and why the reviewer considered it problematic.
- The reviewer's conceptual recommendation, or the stated limitation when none was established.
- Why the concern remains; distinguish the implementer's judgment, reviewer's assessment and user's decision. For an accepted Complexity tradeoff, record the user's choice and stated reason, preserving the original finding as historical evidence. If no reason was stated, say so rather than inventing one.
- A link to the original report and later relevant round reports.

Summarize all unresolved recommendations and user-accepted tradeoffs after completing the task. Ordinary Spec/Standards recommendations may be deferred with a reason without pausing solely for approval; Complexity concerns require user disposition under [completion.md](completion.md). A final response lists the concerns briefly, labels accepted tradeoffs explicitly, and links the full summary and supporting reports using absolute file paths. When all findings were addressed, say so without creating a resolution ledger or empty summary. These are historical review artifacts; no additional decision record or lasting project decision-documentation format is required by this workflow.
