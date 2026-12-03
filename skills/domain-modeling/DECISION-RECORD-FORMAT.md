# Decision record format

A decision record states what is decided about one subject now, and why. It is the project's standing decision on that subject, not a log of how it was reached: when the decision changes the record is rewritten in place, and when the feature goes the record is deleted. Git keeps the earlier text.

Records live in `docs/decisions/`, one file per subject, named for the subject and without a number: `docs/decisions/order-storage.md`. Create the directory lazily: only when the first record is needed.

## Template

```md
# {The subject}

{What is decided and why, in a paragraph.}
```

That's it. A record can be a single paragraph. A subject with several decided aspects gets a section per aspect, each stating its decision and the reason.

A rejected alternative earns one sentence, with its reason, only when a future reader would otherwise propose it again.

## New record or existing one

A decision about a subject that already has a record is added to that record. Otherwise it gets a new file. Either way the statement must pass the test below: a record that also describes undecided, obvious or easily changed behaviour has become documentation of the feature.

## When to offer a decision record

All three of these must be true:

1. **Hard to reverse**: the cost of changing your mind later is meaningful
2. **Surprising without context**: a future reader will look at the code and wonder "why on earth did they do it this way?"
3. **The result of a real trade-off**: there were genuine alternatives and you picked one for specific reasons

If a decision is easy to reverse, skip it: you'll just reverse it. If it's not surprising, nobody will wonder why. If there was no real alternative, there's nothing to record beyond "we did the obvious thing."

### What qualifies

- **Architectural shape.** "We're using a monorepo." "The write model is event-sourced, the read model is projected into Postgres."
- **Integration patterns between contexts.** "Ordering and Billing communicate via domain events, not synchronous HTTP."
- **Technology choices that carry lock-in.** Database, message bus, auth provider, deployment target. Not every library: just the ones that would take a quarter to swap out.
- **Boundary and scope decisions.** "Customer data is owned by the Customer context; other contexts reference it by ID only." The explicit no-s are as valuable as the yes-s.
- **Deliberate deviations from the obvious path.** "We're using manual SQL instead of an ORM because X." Anything where a reasonable reader would assume the opposite. These stop the next engineer from "fixing" something that was deliberate.
- **Constraints not visible in the code.** "We can't use AWS because of compliance requirements." "Response times must be under 200ms because of the partner API contract."
- **Rejected alternatives when the rejection is non-obvious.** If you considered GraphQL and picked REST for subtle reasons, record it; otherwise someone will suggest GraphQL again in six months.

## What a record holds

A record must stay true while the code beneath it is refactored, so it speaks of behaviour and contract.

| Content | Where it goes |
| --- | --- |
| What is decided now, and why | The record |
| Names of exported API | The record: changing one is already a visible event |
| Internal class and method names, commit hashes, dates, review finding numbers | Left out |
| A reason that only makes sense beside one piece of code | A comment at that code |
| How the decision was reached: the options tried and their order | The ticket where it happened |
| Deferred work and open proposals | A ticket, linked from the record when it explains a gap |

## Projects with `docs/adr/`

A project may hold numbered ADRs from before this format. Read them as decisions in force. When about to write there, offer once to convert the directory: one record per subject under `docs/decisions/`, with superseded text and session history dropped. If the user declines, add a file in the existing numbered naming and follow every other rule here.
