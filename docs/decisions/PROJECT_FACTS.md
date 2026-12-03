# Project facts and skill mechanics

What is true of one project is written in that project. What is true of every project using the same tool stays in the skills. A project's documents therefore name no skill and no tool, and read the same to a person, to an agent with these skills and to an agent without them.

## The issue tracker

A project keeps one tracker document, `docs/ISSUE_TRACKER.md`: where issues live, whether outside pull requests are triaged as requests, what each label means and the project's own conventions. The commands for GitHub, GitLab and local markdown belong to the `issue-tracker` skill, which finds the project's document at that path.

Upstream writes the commands into every project, under `docs/agents/`. That was rejected: the copies drift from the skill that reads them, and a contributor who does not use these skills reads instructions that mean nothing in their setup. The price is that the mechanics reach an agent only through a skill it can invoke, which is why `issue-tracker` is open to model invocation.

## One standard layout

Each project document has one path, relative to the project guide wherever that guide is kept: `docs/ISSUE_TRACKER.md`, `docs/CODING_STANDARDS.md`, `docs/GLOSSARY.md` and `docs/decisions/<SUBJECT>.md`. Documents have upper-case names with underscores, and folders lower-case ones. The skills name these paths and no others.

Reading older layouts and alternative paths in every skill was rejected. Each skill carried the same list of fallbacks, and the lists had to change together. An agent working in a project reads its guide first and follows the links there, so a project with another layout still works without the skills knowing about it.

Stating paths relative to the guide keeps one arrangement working: a source checkout whose guide only points to a guide kept elsewhere, with the project's documents beside that guide.

## The instruction to review code changes

The instruction that every code change goes through the completion workflow is one person's way of working, so it lives in that person's global instructions. [`SETUP.md`](../../skills/code-review/SETUP.md) of `code-review` gives the line. A project guide carries no such instruction, and the setup skill writes none; a guide that already has it keeps working. What a project contributes is facts: its coding standards and their exceptions, and checkpoints its guide places in the workflow.

## The setup skill writes, then reports

`setup-agent-docs` settles what the repository and the user's standing preferences settle, asks only what they leave open, and reports what it wrote. That includes the guide itself: a project without one gets an `AGENTS.md` stating its structure, build commands and conventions, taken from the repository. Showing drafts for confirmation was dropped: the answers were the same in nearly every project, so the questions were the cost.

The skill was `setup-matt-pocock-skills` upstream. That name suggests it serves only those skills, while what it sets up is a project's agent documents. The copies of other skills that tell the user to run it were changed to the new name.

## A documentation policy outranks the standard layout

A project or team may have its own policy for agent documents. `setup-agent-docs` reads such a policy when it is given or linked, lets it win over the standard layout, writes what it adds and reports each point where it differed. It stops only when the policy forbids a document the skills cannot work without.

The skills know that a policy may exist and nothing about any particular one. Building a known policy into the skills was rejected: this repository is public, and a policy belongs to the team that agreed on it and changes on their schedule.

## Migration is proposed, not prescribed

When a project already holds agent documents that the target layout places elsewhere, shapes differently or has no place for, the setup skill lists them, says what the target makes of each and waits for the user before moving, rewriting or deleting anything. This is the one place it asks first, because the documents are someone's existing work.

The skill names no earlier layout. It derives the route from the documents it finds and from the target, so it serves a project whatever tools wrote its documents.
