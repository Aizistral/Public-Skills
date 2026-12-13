---
name: checkouts
description: When work on a repository needs a checkout of its own, who provides it and when it can go. Use before creating or removing a worktree, before deleting a branch that held finished work, before agents write to one repository in parallel, and when a task would switch branches over someone else's uncommitted edits.
---

# Checkouts

A **checkout** is one working tree of a repository: either the **main checkout**, which is the clone itself, or a worktree of it. A branch is not a checkout. Work that needs a branch of its own, such as an integration branch, creates that branch in the checkout it has, unless that checkout itself needs isolating.

## Work where you were started

The environment, the user or your dispatcher chose your checkout before you began: the one you were started in, unless your brief names a worktree made for you. Work there. A checkout prepared for your task is already **isolated**: a child given its own checkout works in it, and so does a coordinator started in a fresh worktree. Start the task's branch from the base the task names, and from the checked-out revision when it names none.

Work that writes nothing into the repository needs no checkout of its own: research and review read the code where it is. An artifact that stands apart from the project is written outside the working tree.

## When work needs isolation

Another checkout is needed in exactly these cases:

- **Parallel writers.** Agents that write at the same time, or whose branches must stay checked out between their turns, each get their own checkout, so that none overwrites another. Writers that take turns on one branch share a checkout.
- **Edits that are not yours.** The checkout holds uncommitted changes from the user or another agent that are no part of your task, and the task would switch its branch or change the same files.
- **Another revision.** You must build, run or test a revision other than the checked-out one while this one stays as it is.

Edits that are not yours stay exactly as you found them. Isolation is what replaces stashing, resetting or committing them.

## Getting an isolated checkout

The agent that sees the need gets the checkout: for itself, or for a child before dispatching it. A child the environment places works where it starts; a worktree you made for a child is named by path in its brief. For each checkout needed, take the first of these that is open:

1. **Ask the environment.** Use what it offers for this checkout: a delegation mechanism that starts a child in a separate checkout, or a way to move your own work into a new worktree. Name the base revision and confirm that the checkout starts from it; an environment that creates checkouts from the remote needs the base pushed, which is open only where the task may push. The environment's setup should have prepared the checkout. Where the first build or test there fails on a missing prerequisite, supply it as in step 2.
2. **Make a worktree yourself** when the environment offers nothing for this checkout, as in a plain terminal, and neither the project nor the user rules it out. Run `git worktree add -b <branch> <path> <base>`, or `git worktree add --detach <path> <revision>` to only run a revision. Put it in the folder the project names or ignores for worktrees, and otherwise in a sibling folder outside the main checkout. Nothing prepares this worktree for you, so give it what the work needs:
   - what the project guide says a fresh checkout lacks;
   - dependencies and submodules;
   - the untracked files the work reads from the main checkout, such as local configuration and local agent instructions;
   - any setup the project documents for a new worktree.

   Build or test once there to prove the worktree is usable. A worktree that cannot be made usable is a constraint under step 3.
3. **Do without.** Run the writers one after another in a single checkout. Where edits that are not yours are in the way, stop before touching them. Report the constraint either way.

## Who owns a checkout

A checkout belongs to whoever made it. One the environment, the user or your dispatcher made is theirs: leave it in place when your work ends, and report the branch you leave it on.

A worktree you made is yours to account for. Report its path, its branch and anything that exists only there, so that you, the environment or a later maintainer can retire it.

## Retiring a worktree and its branches

Work is **preserved** when it is committed and reachable from something that stays: a branch that outlives the worktree, pushed wherever the task pushes, or an archive that was restored once to prove it. The worktree, its local branch and its remote branch are three resources, and each goes by its own test:

- **Worktree**: nothing in it is the only copy. `git worktree remove` deletes ignored files without warning, so read `git status --ignored` first and copy out what exists nowhere else.
- **Local branch**: its tip is preserved.
- **Remote branch**: it is merged or preserved elsewhere, no open pull or merge request carries it, and an agent pushed it for this work.

All three stay while any of these holds: the work is **active**, which includes a result waiting for review or feedback; it is **shared**, holding someone else's commits or carrying something built on it; a **person** made it; or it holds **unique** work that could not be preserved. When publishing or restoring fails, the originals stay and you report it.
