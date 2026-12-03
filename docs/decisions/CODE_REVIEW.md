# Code review

Review is split between independent reviewers, each with one duty. This record covers who owns the coding standards, the order the reviewers run in, and who decides on their findings.

## Standards belong to the reviewer

Coding standards are found, read and applied by the independent Standards reviewer. The implementing agent does not load them: it meets a rule as a finding, and may read that rule to understand or dispute it. A project guide therefore needs no link to its coding standards; the reviewer finds the file at `docs/CODING_STANDARDS.md`, relative to the guide.

This keeps the implementer's context on the task and makes the review independent of what the implementer already believed it had followed. The price is correction rounds for rules the implementer could have obeyed the first time, which is why purely mechanical rules are better enforced by a formatter or linter than moved back into the implementer's reading.

Guidance the implementer needs in order to choose an approach is a different thing and stays with the implementer: a project guide names it as an implementation constraint, with the condition for reading it.

## Spec and Complexity run before Standards

Where Spec review applies, a Complexity reviewer runs beside it, and Standards runs only after their findings are decided and corrected.

A change can satisfy its specification and every standard and still be something the user is unwilling to maintain. Spec review cannot raise that, because its mandate is to enforce the specification, and the cheaper design often needs a requirement to change. So the challenge has a reviewer of its own, free to question requirements. Giving the question to the existing reviewers was rejected: a reviewer told to enforce a contract and to challenge it has competing duties. Running Complexity only on request was rejected too: its value is in concerns the user did not know to ask about.

Standards runs last because it decides how necessary code should be organised, and polishing a design that is about to be replaced wastes the round. Running all three together was rejected for that reason: Standards findings against an unsettled design are partly speculative. The order rests on the assumption that Standards produces no change needing a decision from the user. That assumption is not proven, and one exception is built in: the decision record check below.

## Standards checks decision records

The Standards reviewer reads the decision records for the area a change touches and reports a change that contradicts a record it did not update. Where the task plainly intended the change, updating the record is a routine correction. Where nothing says the decision changed, the finding goes to the user, who says whether the change or the record is wrong.

The check sits in Standards because every reviewed change passes through it, and because it is neither a question of the specification nor of maintenance cost. Putting the duty in the `implement` skill was rejected: much code work never goes through that skill. Agents working outside review meet the duty through the project guide.

## The user disposes of Complexity concerns

Complexity concerns do not enter the implementer's fix loop. Each goes to the user as a question with a recommendation, and the user accepts the burden, approves the change or chooses another direction. They are trade-offs that only the user can accept. Earlier approval of a requirement does not exempt it: the implementation may show a cost nobody saw when it was agreed.

[Wastelayer](WASTELAYER.md) is the exception: its coordinator settles the concerns that stay inside the agreed requirements.
