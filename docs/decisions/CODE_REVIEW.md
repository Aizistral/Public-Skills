# Code review

Review is split between independent reviewers, each with one duty. This record covers who owns the coding standards, the order the reviewers run in, and who decides on their findings.

## Standards belong to the reviewer

Coding standards are found, read and applied by the independent Standards reviewer. The implementing agent does not load them: it meets a rule as a finding, and may read that rule to understand or dispute it. A project guide therefore needs no link to its coding standards; the reviewer finds the file at `docs/CODING_STANDARDS.md`, relative to the guide.

This keeps the implementer's context on the task and makes the review independent of what the implementer already believed it had followed. The price is correction rounds for rules the implementer could have obeyed the first time, which is why purely mechanical rules are better enforced by a formatter or linter than moved back into the implementer's reading.

Guidance the implementer needs in order to choose an approach is a different thing and stays with the implementer: a project guide names it as an implementation constraint, with the condition for reading it.

## Spec precedes Standards

Spec checks the change against substantive requirements and runs when explicitly requested. Standards checks every non-exempt change. During implementation, correcting behavior first saves reviewing the organization of code about to be replaced.

## Complexity is available on request

A user can ask an independent reviewer to challenge a design, an existing subsystem or a change, including the requirements themselves. This is most useful when the user has room to reconsider the design. Automatically coupling it to Spec review forced a decision on every alternative just when the implementer was trying to deliver an agreed outcome.

Recommendations stand on their evidence. They require no disposition and authorize no extra work. A defect that violates an existing requirement still belongs in ordinary review.

## Standards checks decision records

The Standards reviewer reads the decision records for the area a change touches and reports a change that contradicts a record it did not update. Where the task plainly intended the change, updating the record is a routine correction. Where nothing says the decision changed, the finding goes to the user, who says whether the change or the record is wrong.

The check sits in Standards because every reviewed change passes through it, and because it is neither a question of the specification nor of maintenance cost. Agents working outside review meet the duty through the project guide.
