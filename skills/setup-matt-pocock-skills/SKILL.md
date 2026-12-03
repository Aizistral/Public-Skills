---
name: setup-matt-pocock-skills
description: "Configure a project for the engineering skills: its issue tracker document, labels, project standards, and independent completion review."
disable-model-invocation: true
---

# Setup Matt Pocock's Skills

Record what the engineering skills need to know about a project:

- **Issue tracker**: `docs/issue-tracker.md`, the facts of this project's tracker. The operations for each kind of tracker belong to the `issue-tracker` skill and are not copied into the project.
- **Guide lines**: one line in the project guide for each of the tracker document, the glossary and the decision records.
- **Code review**: project-specific standards and the independent review required before completion.

Write, then report. Explore, settle what the repository and the user's standing preferences settle, ask only what they leave open, write, and tell the user what was written. The user edits the files afterwards when something is off.

## Process

### 1. Explore

Look at the current repo to understand its starting state. Read whatever exists; don't assume:

- `git remote -v` and `.git/config`: is this a GitHub or GitLab repo? Which one?
- `AGENTS.md` and `CLAUDE.md` at the repo root: does either exist?
- `docs/issue-tracker.md`: does this skill's output already exist?
- `docs/agents/` and an `## Agent skills` section in the guide: the older layout, see step 4.
- `.scratch/`: a sign that a local-markdown issue tracker convention is already in use
- The labels the tracker already has (`gh label list` / `glab label list`).
- Is the `triage` skill installed? (a `triage` skill folder alongside this one, or `triage` in your available skills.)
- `GLOSSARY.md` and `GLOSSARY-MAP.md`, and the legacy `CONTEXT.md` / `CONTEXT-MAP.md`. If a legacy file exists, offer to `git mv` it to its `GLOSSARY` name.
- `docs/decisions/`, and `docs/adr/` from an older layout.
- The user's standing preferences for project setup: look in their global instructions, and in a skill those instructions name for the purpose. A preference found there answers its question.

Follow existing instruction pointers before choosing destinations. When a source repository's guide points to a project guide kept elsewhere, maintain the actual configuration there and preserve the local pointer. Resolve links from their containing document. The `docs/` path below is the default for projects without an existing layout; preserve declared external locations and existing filenames. Build and Git commands still target the source checkout.

Inspect project coding conventions and existing standards documents. Keep implementation-critical constraints in project instructions or conditional implementation references. Put detailed style conventions and explicit exceptions in `CODING_STANDARDS.md` beside the authoritative project guide. The independent Standards reviewer discovers this file beside the authoritative guide using the code-review skill; keep standards links out of the guide. Shared general and Java standards are supplied by the code-review skill; do not copy them or require project imports.

### 2. Settle

**The tracker.** A remote on GitHub means GitHub Issues; a remote on GitLab (`gitlab.com` or a self-hosted host) means GitLab Issues; `.scratch/` with no such remote means local markdown. Ask only when none of these holds or two of them conflict, offering:

- **GitHub**: issues live in the repo's GitHub Issues (uses the `gh` CLI)
- **GitLab**: issues live in the repo's GitLab Issues (uses the [`glab`](https://gitlab.com/gitlab-org/cli) CLI)
- **Local markdown**: issues live as files under `.scratch/<feature>/` in this repo (good for solo projects or repos without a remote)
- **Other** (Jira, Linear, etc.): ask the user to describe the workflow in one paragraph

A GitHub or GitLab tracker needs a reachable repo. When the user picks one and no `git remote` points at that host, get the repo URL from them and wire it up (`git init` if needed, `git remote add origin <url>`) before going further. Done when `gh repo view` / `glab repo view` prints the project from inside this directory; if it can't, stop and tell the user what's missing.

**Outside pull requests.** Record that they are not triaged as requests, and don't raise it: a user who wants them in the triage queue changes the sentence later.

**Labels.** The table lists the labels the tracker has, each with its meaning. When `triage` is installed it also holds the five triage roles: `needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human`, `wontfix`. Where the tracker already has a label that plainly serves a role under another name (e.g. `bug:triage` for `needs-triage`), keep that label and name the role in a third column, "Role"; ask when the match is unclear. Every other role gets a label of its own name.

### 3. Write

**Pick the guide:**

- When an existing source-repository guide delegates to an external project guide, edit that authoritative target. Preserve the source pointer; the root-file preferences below do not override delegation.
- Otherwise, if `CLAUDE.md` exists, edit it.
- Else if `AGENTS.md` exists, edit it.
- If neither exists and no external destination is established, ask the user which one to create; don't pick for them.

When updating an established guide, preserve its filename rather than creating an alternative `AGENTS.md` or `CLAUDE.md` beside it. Don't overwrite user edits to the surrounding sections.

**The tracker document.** Write `docs/issue-tracker.md` from [issue-tracker.md](./issue-tracker.md). It holds facts of this project only and names no skill and no tool: where issues live, the sentence on outside pull requests, the label table, and the project's own conventions for filing and linking issues. Leave the Conventions heading out when the project has none. For an "other" tracker, add the user's description of the workflow as a section of its own.

On GitHub or GitLab, create each label of the table that the tracker lacks (`gh label create` / `glab label create`).

**The guide lines.** Add this line where the guide lists the project's documents:

```markdown
[Issue tracker](docs/issue-tracker.md): where issues live, what the labels mean and how tickets are filed and linked.
```

When the project has a glossary or decision records and the guide has no line for them, add the lines given under "Tell the project guide" in the `domain-modeling` skill. Resolve every link from the guide's location.

**Completion review.** Add this section to the guide, or update it in place when it exists:

```markdown
## Code completion and review

For every code change, read and follow `references/completion.md` of the `code-review` skill. Prototyping jobs and tasks that are limited to non-code changes are exempt from review, unless review is explicitly invoked by the user.
```

The completion workflow is named by its skill, so the guide holds no path into a skills folder. Keep completion policy in the referenced workflow rather than repeating it in project guides. Global instructions are outside this setup's scope.

**Standards.** Write the project `CODING_STANDARDS.md` settled in step 1.

### 4. Move an older layout

A project set up earlier has `docs/agents/issue-tracker.md`, `docs/agents/triage-labels.md` and `docs/agents/domain.md`, and an `## Agent skills` section in its guide. Offer once to move it:

- Write `docs/issue-tracker.md` from the facts in the old files: where issues live, the pull request sentence, the label mapping, and anything the project added to them. The commands in the old tracker file are dropped.
- Delete the three old files, and `docs/agents/` when nothing else is in it.
- Replace the `## Agent skills` section with the guide lines of step 3, keeping the completion section.

If the user declines, leave the older layout as it is: the `issue-tracker` skill reads it.

### 5. Report

Tell the user what was written and where, which answers came from the repository and which from their standing preferences, and that the files can be edited directly. Re-running this skill is only necessary to switch issue trackers.
