# Wastelayer

## The coordinator decides within agreed requirements

Wastelayer treats a specification and its tickets as one unit of work. Tickets divide the execution, not the user's decisions. The coordinator settles what stays inside the agreed requirements, including Complexity concerns that [ordinary review](code-review.md) would bring to the user, and allows provisional choices so that dependent tickets keep moving. Whatever would change the requirements, and whatever project guidance reserves for the user, is collected and presented once the tickets are implemented. A decision that guidance places before the work it gates interrupts earlier, and halts only that work and what depends on it.

Keeping ordinary completion rules for every ticket was rejected: it stops a long run at each ticket for a decision and leaves the user answering questions one at a time without seeing the whole. The accepted price is that a provisional choice may be overturned at the end, with rework, in exchange for runs that finish unattended. A provisional choice is never reported as a trade-off the user accepted.

## Which reviewer sees what

Spec and Standards review each ticket. Complexity reviews the integrated result only, because the cost of an arrangement shows in the whole.
