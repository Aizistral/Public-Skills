---
name: skeleton
description: Sketch an implementation in source so you can inspect its structure and contracts before full implementation.
disable-model-invocation: true
---

# Skeleton

A skeleton is a deliberately incomplete implementation that makes structure and contracts inspectable in source. Its code is intended to evolve into the finished implementation; both structure and behavior remain open to revision.

Enter this workflow only on explicit user invocation. Once active, discussion and revisions within its scope need no repeated invocation.

## Build the sketch

Take scope from the user's request or derive it from the conversation, including pending questions and agreed behavior. The scope may be a small integration or an entire structure. Ask before sketching only when a consequential ambiguity prevents a useful proposal.

Inspect the relevant source and integration points, then materialize a coherent proposal in the project: declarations, ownership, wiring, and representative usage that make the requested structure and flow visible. Supply candidate designs rather than requiring the user to invent them. Build the requested scope before pausing for review, even when it contains several provisional design choices.

- Implement simple constructors, getters, delegation, or other small portions when they help expose design consequences. A working feature is not required.
- Use short placeholders for unfinished behavior. Distinguish agreed behavior awaiting implementation from unresolved contracts or design choices. Incomplete bodies are acceptable; throwing stubs are optional.
- Judge the sketch by its shape, flows, and contracts. Compilation is not a requirement, including at review checkpoints; repairing incompleteness solely to satisfy the compiler is unnecessary.
- Present alternatives when genuine uncertainty or competing reasonable approaches warrant them. One reasonable proposal is sufficient. Compare alternatives through the smallest equally concrete source or caller examples that expose the trade-off.

## Present and revise

Stop when the requested structure and representative flow are inspectable in source. Point the user to the relevant files, explain the purpose of introduced concepts, and surface consequential choices, assumptions, and unresolved questions. Pause for their critical examination and edits before expanding scope.

When continuing, read the context and examine and preserve user edits. Surface discrepancies with earlier decisions instead of automatically restoring the previous design. Add a short continuation note only when needed, using an existing task document or a dedicated local note: scope, unresolved choices, and relevant decision pointers. Let source carry the structure and individual gaps.

Leave independent reviews to the user's request or applicable project requirements. Frame any review around the skeleton's purpose: unfinished behavior and compilation failures are not defects by themselves.

Leave skeleton edits uncommitted unless the user requests a commit or established task policy requires it.

Approval such as "looks good" accepts the sketch. Full implementation requires a direction to proceed, such as "implement this now", and restores the applicable build, testing, and completion workflow. That transition may cover a selected portion while the rest remains a skeleton.
