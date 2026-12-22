# Prototypes

## Visual studies and interaction flows

Agents may select either skill from the request while some tools cannot resolve explicit mentions of manual-only skills. A prototype lets the user judge an appearance or interaction in context. A separate flowchart traces concrete calls and values against the source. Abstract simulations made readers learn a new representation before they could reason about the underlying logic, so the prototype skill no longer builds them.

The same history and retirement rules apply to substantial interactive flowcharts. A short call sequence in a reply needs no repository.

## A standalone prototype has a repository of its own

A prototype that runs without the project's code lives in a local Git repository at `~/.agents/prototypes/<project>/<experiment>/`, one repository per experiment, and is never pushed.

A throwaway branch in the project was rejected: it stays in the list of branches long after the question is answered, and deleting it erases the prototype. A plain folder without Git was rejected because the next revision overwrites the one the user was shown. One repository per project, with experiments as folders, was rejected because archiving or removing one experiment would carry the others along.

## Presented revisions are commits, and their history only grows

Every state the user was shown is committed before it is presented, and a new direction is a branch from the revision it departs from. Feedback such as "go back to the second one, but keep this" can then always be followed without losing either.

A required ledger or tag scheme was rejected: commit messages and branch names already carry the record, and a second one drifts from them.

## An integrated prototype is an ordinary branch

A prototype that needs the codebase lives on a normal development branch, pushed like any other. When it is adopted, the implementation continues on that branch, so the presented revisions are part of the feature's history wherever the project's merge keeps it.

## Archives are made at retirement

While a prototype is in use, its repository is the record. The ZIP with its `history.bundle`, or the incremental bundle of an integrated prototype, is built once, when the prototype is retired, and is restored in a fresh place before anything is removed. Bundling at every revision was rejected: it produces copies that are stale by the next revision and that nobody verifies.

An archive is delivered as one-off material, but its local copy stays in `~/.agents/prototypes/<project>/` rather than in the folder for other one-off material, so that whatever a project's retired prototypes leave on the machine is in one place: a standalone prototype's archive sits where the prototype lived, and an integrated prototype's bundle sits beside it.

## Retirement does not depend on the author's last turn

A prototype waiting for feedback is active, and its author's turn usually ends before the feedback arrives. So the author reports where the prototype is, and retiring it is a separate job: for the author when asked, for the environment, or for a later maintainer.

Requiring every author to clean up at the end of its task was rejected: it either destroys a prototype that is still being judged or never runs. Nothing expires by itself, so a user without automated maintenance retires a prototype by asking an agent to.

## Retiring an integrated prototype removes nothing

Retirement of an integrated prototype ends once what is worth keeping is preserved and verified. Its branch and any worktree are left to whoever maintains the repository, as any other branch is: nothing about removing them is particular to a prototype. A standalone prototype differs because its repository exists only for the prototype, so the same job removes that folder after the archive is verified.
