---
name: implement
description: "Implement a piece of work based on a spec or set of tickets."
disable-model-invocation: true
---

# Implement

Implement the user's spec or tickets, including subsequent clarifications. Follow project instruction pointers to issue-tracker and domain documents, resolving paths from their containing document even when it lives outside the source checkout.

If the user passes a ticket reference, fetch it from the issue tracker and state its title before starting. If the reference is ambiguous, ask.

Record the pre-task HEAD and existing edits before starting. Use TDD where appropriate at agreed seams and follow the project's validation policy. Implementation constraints still apply; the independent Standards reviewer discovers and reads review standards.

Follow [Completing code changes](../code-review/references/completion.md): commit the implementation unless instructed otherwise and, when review applies, run Spec + Complexity, resolve user decisions and correction rounds, then run Standards before pushing. Present unresolved findings and user-accepted tradeoffs afterward. Follow the referenced workflow's review exemptions for prototyping jobs and tasks limited to non-code changes unless the user explicitly invokes review. Provide reviewers the recorded task base and complete agreed requirements. Explicitly uncommitted work stays uncommitted and, when review applies, is reviewed from the live working tree.

Complete any push and issue updates authorized by the task or applicable instructions. The review requirement alone does not grant push or tracker-mutation authority.
