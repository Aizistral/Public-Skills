# Checkouts

## The environment's checkout comes first

A skill says when work needs isolation and does not assume who provides it. An agent works in the checkout it was started in, asks the environment for another when the work needs one, and makes a worktree itself only where the environment offers none.

An environment that makes checkouts can prepare them, bringing the files Git does not track, and knows when to remove them. A worktree an agent makes by hand has neither, which is why it is the fallback, and why the agent that makes one prepares it and reports it.

Having every coordinator and child create its own worktree was rejected: in an environment that already isolates work it makes a second checkout beside the prepared one and skips the preparation. Forbidding agents to create worktrees at all was rejected too: someone using the skills in a plain terminal has nothing that makes checkouts, and would have to provision one by hand before every parallel run.

## A branch is not a reason for a checkout

A coordinator that needs an integration branch creates it in the checkout it has. Only parallel writers, uncommitted edits that belong to someone else, and the need to run another revision call for a second checkout. A clean checkout the user started the agent in is used as it is, even for a long run that switches its branch: the user chose it, and the agent reports the branch it leaves there. Tying a worktree to every branch was rejected because it creates checkouts that isolate nothing.

## One contract, in one skill

The rules live in the `checkouts` skill, and a workflow that needs isolation names that skill. Restating them in each workflow was rejected: the copies drift, and each would be read as that workflow's own rule. The skill can be invoked by the model, so an agent outside any workflow reaches the same rules before it creates a worktree.
