---
name: issue-tracker
description: "Operate a project's issue tracker: GitHub, GitLab or local markdown. Use before reading, filing, commenting on, attaching files to, labelling, linking or closing issues, tickets, specs or wayfinder maps."
---

# Issue tracker

A project states the facts of its tracker in one document. This skill holds the operations, which are the same in every project that uses the same kind of tracker.

## Find the project's facts

Read the project's tracker document. It says where issues live, whether pull requests from outside contributors are triaged as requests, what each label means, and which conventions the project has for filing and linking issues. Where a convention there differs from a reference below, the project's convention applies.

The document is `docs/ISSUE_TRACKER.md`. The path is relative to the project guide (`AGENTS.md` or `CLAUDE.md`), wherever that guide is kept.

When the project has no such document, take the tracker from `git remote -v`: GitHub or GitLab when a remote points there, local markdown when there is no remote. Tell the user once that the `setup-agent-docs` skill records these facts for the project.

## Operations

Read the reference for the project's tracker:

- [GitHub](GITHUB.md)
- [GitLab](GITLAB.md)
- [Local markdown](LOCAL.md)

For any other tracker, the project's document describes the workflow in prose; follow it.

When the tracker's command is missing or not signed in, tell the user, and point them to [SETUP.md](SETUP.md).

When a skill says "publish to the issue tracker", file an issue there under **Filing and commenting** below. When a skill says "fetch the relevant ticket", read that issue with its comments. When a skill delivers findings or another record of a moment, follow **One-off material** below.

## Labels

Skills speak of five triage roles: `needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human` and `wontfix`, and of two category roles: `bug` and `enhancement`. Where a skill names a role, apply the label the project's label table maps to it; a row with a Role entry is the project's own label standing in for that role. A role with no mapping takes its own name as its label.

## Filing and commenting

These rules hold for every ticket you file and every comment you post, whichever skill or request leads to it. The reference for the tracker gives the operation each rule needs.

- **Search first.** Before filing a ticket that records a request, a report or an idea, search the open tickets for one on the same subject. Search by concept: the terms the project uses for the subject, and its synonyms, beyond the words of the request, one search per set of terms. Where such a ticket exists, comment on it instead of filing a duplicate. Tickets a skill publishes from a plan, spec or map it drafted with the user are filed as planned.
- **State.** A new ticket's triage state is the first of these that applies:
  1. the state the user names;
  2. the labelling rule of the skill doing the filing, including a rule that gives the ticket no triage label at all;
  3. the convention in the project's tracker document;
  4. the `needs-triage` role.

  The state is a role: apply its label as **Labels** above maps it.
- **Category.** When the state did not come from the filing skill's rule (step 2), add the `bug` or `enhancement` role if the ticket plainly is one; otherwise leave the category to triage.
- **Missing label.** When the tracker lacks a label the ticket should carry, create it, then apply it. When the project's label table gives the label a meaning, that meaning is its description.
- **Comments on ready tickets.** When a comment changes the scope of a ticket in the `ready-for-agent` or `ready-for-human` role, the label stays, and your reply to the user says the ticket may need triage again.

## One-off material

**One-off material** is written once and never maintained: research findings, investigation notes, benchmark results, reference material someone supplied, an artifact that explains something. It goes with its ticket or stays on the machine, outside every checkout. What the project keeps current, such as its documentation and decision records, is the opposite case and belongs in version control.

One-off material gets no branch, commit or worktree of its own, including when an upload fails.

- **With a ticket.** Material produced for a ticket, or while working one, goes on that ticket, even when a different task will use it. Brief findings are a comment. Long, formatted or binary material is a comment that summarises it and links an **attachment**, made as the reference for the tracker describes.
- **Without a ticket.** Answer in the conversation. When a file is needed, save it under `~/.agents/research/` and report its path. File no ticket to hold it.
- **Verify before removing.** Fetch the attachment back through its link and compare it with the original; only then delete the original. When the file cannot be attached, or does not come back intact, keep it under `~/.agents/research/`, say in the comment that the full material is held locally, and report the gap and the path to the user.
- **Visibility.** Post only what everyone who can read the ticket may see. Material more private than the tracker stays under `~/.agents/research/`, beside a comment that carries what can be shared. Another host, such as a paste service or a gist, serves only where the project's tracker document names it.
- **What is kept.** The conclusions and the evidence they rest on. Raw logs, generated binaries and throwaway harnesses are kept only where a conclusion cannot be checked without them.
