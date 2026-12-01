# Spec and Complexity run before Standards, and the user disposes of Complexity concerns

Where Spec review applies, a Complexity reviewer runs beside it, and Standards runs only after their findings are decided and corrected. Complexity concerns do not enter the implementer's fix loop: each goes to the user as a question with a recommendation, and the user accepts the burden, approves the change or chooses another direction.

A change can satisfy its specification and every standard and still be something the user is unwilling to maintain. Spec review cannot raise that, because its mandate is to enforce the specification, and the cheaper design often needs a requirement to change. So the challenge has a reviewer of its own, free to question requirements, and its findings are trade-offs that only the user can accept. Earlier approval of a requirement does not exempt it: the implementation may show a cost nobody saw when it was agreed.

Standards runs last because it decides how necessary code should be organised, and polishing a design that is about to be replaced wastes the round. The order rests on the assumption that Standards produces no change needing a decision from the user. That assumption is not proven.

## Considered options

- **Give the question to the existing reviewers.** Rejected: a reviewer told to enforce a contract and to challenge it has competing duties.
- **Run all three together.** Rejected: Standards findings against an unsettled design are partly speculative.
- **Run Complexity only on request.** Rejected: its value is in concerns the user did not know to ask about.
