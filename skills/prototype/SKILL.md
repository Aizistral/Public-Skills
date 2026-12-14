---
name: prototype
description: Explore UI or other visual alternatives and preserve or retire revisions.
disable-model-invocation: true
---

# Prototype

Identify the visual question and the context in which the user will judge it. For UI variants follow [UI.md](UI.md). For other visual studies show the subject in its intended surroundings, holding the viewpoint and unrelated details steady across comparisons. For retirement alone follow [RETIREMENT.md](RETIREMENT.md).

## Where it lives

- **Standalone**: the prototype runs without the project's code. It gets a local Git repository of its own at `~/.agents/prototypes/<project>/<experiment>/`, where `<project>` is the name of the project's repository and `<experiment>` names the question. Each experiment has its own repository, and it stays local.
- **Integrated**: the prototype needs the codebase around it, as variants on a real route do. It lives on an ordinary branch of the project, named so that it reads as a prototype, such as `prototype/<experiment>`. Push it as you would any development branch, where the task may push.

## Revisions

A **revision** is a state of the prototype the user was shown.

- **Commit every revision before presenting it.** The message says what the revision shows, what changed since the last one and why.
- **Presented history only grows.** Changes arrive as new commits on top.
- **A new direction starts a branch**: `git switch -c <direction> <revision>` from the revision it departs from, earlier ones included. The variant you leave stays on its own branch. Branch names and commit messages are all the bookkeeping there is.
- **Report where it is** at every presentation, and on the ticket when there is one: the path or branch, the revision, and how to run it. Where more than one direction is live, say how to show each, such as `git switch <direction>`.
- **Waiting for feedback is active.** Everything stays in place until the question is answered.

## Rules that apply to both

1. **Throwaway from day one, and clearly marked as such.** Locate integrated prototype code close to where it will actually be used (next to the module or page it's prototyping for) so context is obvious, but name it so a casual reader can see it's a prototype, not production. For throwaway UI routes, obey whatever routing convention the project already uses; don't invent a new top-level structure.
2. **Trivial to run.** A UI prototype starts from one command in the project's task runner: `pnpm <name>`, `python <path>`, `bun <path>`, etc. A self-contained file can open directly.
3. **No persistence by default.** State lives in memory. Persistence is the thing the prototype is _checking_, not something it should depend on. If the question explicitly involves a database, hit a scratch DB or a local file with a clear "PROTOTYPE, wipe me" name.
4. **Skip production polish.** No tests, no error handling beyond what makes the prototype _runnable_, no abstractions. Still inspect the prototype against the question it must answer; visual design questions require the relevant appearance and states to be judgeable.
5. **Surface the state.** Keep the active variant and relevant state visible as the user switches between alternatives.
6. **Capture the answer when done.** Fold any validated decision into the real code, and record the verdict and the question it settled on the ticket, or in your reply when there is none. The prototype itself stays where it is, as the **primary source**, until it is retired under [RETIREMENT.md](RETIREMENT.md). Retiring is a separate job: you do it when asked, and otherwise the environment or a later maintainer does, from the location you reported.
