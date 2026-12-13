---
name: checkouts
description: Where work on a repository happens - the checkout the agent was started in, an isolated one asked of the environment, or a worktree the agent makes itself. Use before creating a worktree or a second clone, before agents write to one repository in parallel, and when a workflow calls for isolation.
---

# Checkouts

A **checkout** is one working copy of a repository: the main clone or a worktree. A branch is not a checkout. Work that needs a branch of its own, such as an integration branch, creates that branch in the checkout it already has.

## Work where you were started

The user or the environment chose your checkout before you began, so work in it. A checkout the environment prepared for this task is already **isolated**: a child started in its own checkout works there, and so does a coordinator started in a fresh worktree. Start the task's branch from the base the task names, and from the checked-out revision when it names none.

Reading needs no checkout of its own: research, review and an artifact that stands apart from the project read the code where it is.

## When work needs isolation

Another checkout is needed in exactly these cases:

- **Parallel writers.** Agents that change the repository at the same time each get their own checkout, so that none overwrites another. Writers that work in turn share one.
- **Edits that are not yours.** The checkout holds uncommitted changes from the user or another agent that are no part of your task, and the task would switch its branch, change the same files, or run while they keep working there.
- **Another revision.** You must build, run or test a revision other than the checked-out one while this one stays as it is.

Edits that are not yours stay exactly as you found them. Isolation is what replaces stashing, resetting or committing them.

## Getting an isolated checkout

Take the first of these that is open to you:

1. **Ask the environment.** Use what it offers: a delegation mechanism that starts a child in a separate checkout, or a way to start work in a new worktree. Name the base revision. A checkout made this way arrives prepared, and the environment owns it.
2. **Make a worktree yourself** when the environment offers none, as in a plain terminal, and neither the project nor the user rules it out: `git worktree add -b <branch> <path> <base>`, in the folder the project names for worktrees, or beside the main checkout when it names none. Nothing prepares this worktree for you, so give it what the work needs:
   - what the project guide says a fresh checkout lacks;
   - dependencies and submodules;
   - the untracked files the work reads from the main checkout, such as local configuration and local agent instructions;
   - any setup the project documents for a new worktree.

   Build or test once there to prove the worktree is usable.
3. **Do without.** Run the writers one after another in a single checkout. Where edits that are not yours are in the way, stop before touching them. Report the constraint either way.

## Who owns a checkout

Whoever made a checkout decides when it goes. One the environment or the user made is theirs: leave it in place when your work ends. A worktree you made has no one else to remove it, so report its path, its branch and anything that exists only there, and remove it once its work is preserved and nothing else uses it.
