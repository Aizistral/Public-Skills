# Standards belong to the reviewer

Coding standards are found, read and applied by the independent Standards reviewer. The implementing agent does not load them: it meets a rule as a finding, and may read that rule to understand or dispute it. A project guide therefore carries no link to its `CODING_STANDARDS.md`; the reviewer finds the file beside the guide.

We chose this to keep the implementer's context on the task and to make the review independent of what the implementer already believed it had followed. The price is correction rounds for rules the implementer could have obeyed the first time, which is why purely mechanical rules are better enforced by a formatter or linter than moved back into the implementer's reading.

Guidance the implementer needs in order to choose an approach is a different thing and stays with the implementer: a project guide names it as an implementation constraint, with the condition for reading it.
