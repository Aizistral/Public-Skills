---
name: issue-tracker
description: "Operate a project's issue tracker: GitHub, GitLab or local markdown. Use before reading, filing, labelling, linking or closing issues, tickets, specs or wayfinder maps."
---

# Issue tracker

A project states the facts of its tracker in one document. This skill holds the operations, which are the same in every project that uses the same kind of tracker.

## Find the project's facts

Read the project's tracker document. It says where issues live, whether pull requests from outside contributors are triaged as requests, what each label means, and which conventions the project has for filing and linking issues. Where a convention there differs from a reference below, the project's convention applies.

Look for it in this order:

1. Where the project guide (`AGENTS.md` or `CLAUDE.md`) points, resolving the path from the guide even when it lives outside the source checkout.
2. `docs/issue-tracker.md` in the source checkout.
3. `docs/agents/issue-tracker.md` with `docs/agents/triage-labels.md`, from an older layout. Read them as the same facts.

When the project has none of these, take the tracker from `git remote -v`: GitHub or GitLab when a remote points there, local markdown when there is no remote. Tell the user once that `/setup-matt-pocock-skills` records these facts for the project.

## Operations

Read the reference for the project's tracker:

- [GitHub](github.md)
- [GitLab](gitlab.md)
- [Local markdown](local.md)

For any other tracker, the project's document describes the workflow in prose; follow it.

When the tracker's command is missing or not signed in, tell the user, and point them to [SETUP.md](SETUP.md).

When a skill says "publish to the issue tracker", create an issue there. When a skill says "fetch the relevant ticket", read that issue with its comments.

## Labels

Skills speak of five triage roles: `needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human` and `wontfix`. The label table in the project's document gives the label string for each. A row with a Role entry is the project's own label standing in for that role: apply that label where a skill names the role. Without a table, each role's name is its label.
