# Project facts and skill mechanics

What is true of one project is written in that project. What is true of every project using the same tool stays in the skills. A project's documents therefore name no skill and no tool, and read the same to a person, to an agent with these skills and to an agent without them.

## The issue tracker

A project keeps one tracker document, `docs/issue-tracker.md`: where issues live, whether outside pull requests are triaged as requests, what each label means and the project's own conventions. The commands for GitHub, GitLab and local markdown belong to the `issue-tracker` skill, which finds the project's document at that fixed path or through the guide.

Upstream writes the commands into every project, under `docs/agents/`. That was rejected: the copies drift from the skill that reads them, and a contributor who does not use these skills reads instructions that mean nothing in their setup. The price is that the mechanics reach an agent only through a skill it can invoke, which is why `issue-tracker` is open to model invocation.

The older layout is still read where a project has it. Moving such a project to the new document is done by hand.

## The instruction to review code changes

The instruction that every code change goes through the completion workflow is one person's way of working, so it lives in that person's global instructions. [`SETUP.md`](../../skills/code-review/SETUP.md) of `code-review` gives the line. A project guide carries no such instruction, and the setup skill writes none; a guide that already has it keeps working. What a project contributes is facts: its coding standards and their exceptions, and checkpoints its guide places in the workflow.

## The setup skill writes, then reports

`setup-matt-pocock-skills` settles what the repository and the user's standing preferences settle, asks only what they leave open, and reports what it wrote. Showing drafts for confirmation was dropped: the answers were the same in nearly every project, so the questions were the cost.

The skill keeps its upstream name because copies of other skills tell the user to run it by that name.
