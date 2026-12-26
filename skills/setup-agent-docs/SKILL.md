---
name: setup-agent-docs
description: "Set up a project's agent documents: its guide, tracker document, labels and coding standards, following the project's documentation policy when it has one."
disable-model-invocation: true
---

# Setup agent docs

Record what the engineering skills need to know about a project, in the **standard layout** or in the layout a **documentation policy** demands.

Setup writes, then reports: explore, settle what the repository, the policy and the user's standing preferences settle, ask only what they leave open, write, and tell the user what was written. **Migration** of documents that already exist is different: propose it and wait.

## The standard layout

Every path is relative to the project guide, wherever that guide is kept.

| Document | Path | Written by |
| --- | --- | --- |
| Project guide | `AGENTS.md` or `CLAUDE.md` | This skill: written when the project has none, otherwise only added to |
| Tracker document | `docs/ISSUE_TRACKER.md` | This skill |
| Coding standards | `docs/CODING_STANDARDS.md` | This skill |
| Glossary | `docs/GLOSSARY.md` | The `domain-modeling` skill, when the first term is resolved |
| Decision records | `docs/decisions/<SUBJECT>.md` | The `domain-modeling` skill, when the first decision is recorded |

Documents have upper-case names with words joined by underscores. Folders have lower-case names. The other engineering skills look for each document at its path here and nowhere else.

## A documentation policy

A project or its team may have a policy for what agent documents look like and where they live. Look for one before settling anything:

- A link or file the user gave with the request.
- A policy the project guide links.
- A policy named in the user's global instructions for this project or its group.

Read the policy in full. Then:

- **The policy wins** wherever it differs from the standard layout or from what this skill would write: paths, names, which file is the guide, what the guide must say or may not say, what Git ignores. Note each such point for the report.
- **Write what the policy adds:** text the guide must carry, ignore rules, anything else it requires of a project and this skill has no default for.
- **Stop and ask** when the policy forbids a document the engineering skills cannot work without, or two of its rules cannot both be met. Say which rule and which skill.

Without a policy, the standard layout is the target.

## Process

### 1. Explore

Read whatever exists; don't assume:

- `git remote -v` and `.git/config`: is this a GitHub or GitLab repo? Which one?
- The project guide. When the guide in the source checkout only points to a guide kept elsewhere, that other guide is the project guide: write there, resolve every path from it and keep the pointer.
- The documents of the standard layout, or of the policy's layout: which exist already?
- `.scratch/`: a sign that a local-markdown issue tracker convention is in use.
- The labels the tracker already has (`gh label list` / `glab label list`).
- Is the `triage` skill installed? (a `triage` skill folder alongside this one, or `triage` in your available skills.)
- The project's coding conventions and any standards documents, such as `CONTRIBUTING.md`.
- When the project has no guide, the facts a guide states: what the project is, where its sources, resources and generated output are, what it exports, how it is built, tested and run, and the conventions its commits and merge requests follow. Take them from the build files, the directory layout, the CI configuration and the Git history.
- The user's standing preferences for project setup: look in their global instructions, and in a skill those instructions name for the purpose. A preference found there answers its question.
- **Agent documents outside the target layout:** every Markdown document written for agents or by them that the target has another place for, another form for, or no place for at all. Instruction files, tracker and label notes, decision files, glossaries, reports and plans are the usual kinds. Search the whole repository, and the external guide's folder when there is one.

### 2. Settle

**The guide.** The policy names it when there is one. Otherwise: an external guide the checkout points to; else `CLAUDE.md` if it exists; else `AGENTS.md` if it exists; else create `AGENTS.md`. Keep an established guide's filename and the user's edits around the lines you add.

**The tracker.** A remote on GitHub means GitHub Issues; a remote on GitLab (`gitlab.com` or a self-hosted host) means GitLab Issues; `.scratch/` with no such remote means local markdown. Ask only when none of these holds or two of them conflict, offering:

- **GitHub**: issues live in the repo's GitHub Issues (uses the `gh` CLI)
- **GitLab**: issues live in the repo's GitLab Issues (uses the [`glab`](https://gitlab.com/gitlab-org/cli) CLI)
- **Local markdown**: issues live as files under `.scratch/<feature>/` in this repo (good for solo projects or repos without a remote)
- **Other** (Jira, Linear, etc.): ask the user to describe the workflow in one paragraph

A GitHub or GitLab tracker needs a reachable repo. When the user picks one and no `git remote` points at that host, get the repo URL from them and wire it up (`git init` if needed, `git remote add origin <url>`) before going further. Done when `gh repo view` / `glab repo view` prints the project from inside this directory; if it can't, stop and tell the user what's missing.

**Outside pull requests.** Record that they are not triaged as requests, and don't raise it: a user who wants them in the triage queue changes the sentence later.

**Labels.** The table lists the labels the tracker has, each with its meaning. When `triage` is installed it also holds the five triage roles: `needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human`, `wontfix`. Where the tracker already has a label that plainly serves a role under another name (e.g. `bug:triage` for `needs-triage`), keep that label and name the role in a third column, "Role"; ask when the match is unclear. Every other role gets a label of its own name.

**Standards.** Detailed style conventions and explicit exceptions go in the coding standards document. Constraints an implementer must know before writing code stay in the guide, or in a reference document the guide names with its condition. The general and Java standards of the `code-review` skill are not copied into the project.

### 3. Write

**The guide, when the project has none.** Write it from [GUIDE_TEMPLATE.md](./GUIDE_TEMPLATE.md). State only what you verified in the repository: run a build or test command before writing it down when that is cheap, and say what a command needs when it cannot run here. Leave out a section the project has nothing for, and say that a project has no tests when it has none. The guide holds facts of the project: no workflow, no advice that holds for any project, no skill and no personal tool.

An existing guide keeps its content. When it lacks facts the template has, name them in the report and leave the writing to the user.

**The tracker document.** Write it from [TRACKER_TEMPLATE.md](./TRACKER_TEMPLATE.md). It holds facts of this project only and names no skill and no tool: where issues live, the sentence on outside pull requests, the label table, and the project's own conventions for filing and linking issues. Leave the Conventions heading out when the project has none. For an "other" tracker, add the user's description of the workflow as a section of its own.

On GitHub or GitLab, create each label of the table that the tracker lacks (`gh label create` / `glab label create`).

**The guide lines.** Add this line where the guide lists the project's documents:

```markdown
[Issue tracker](docs/ISSUE_TRACKER.md): where issues live, what the labels mean and how tickets are filed and linked.
```

When the project has a glossary or decision records and the guide has no line for them, add the lines given under "Tell the project guide" in the `domain-modeling` skill. The coding standards get no line: the Standards reviewer of `code-review` finds the file at its path. A policy that words these lines differently, or wants others, wins.

**The coding standards.** Write the document settled in step 2.

**What the policy adds.** Write it now.

### 4. Propose a migration

Skip this step when step 1 found no agent documents outside the target layout.

Give the user a list of those documents. For each, say what the target makes of it:

- **Moves:** the content fits and only the place or the name differs.
- **Is reshaped:** the content belongs but the form differs, such as several dated decision files that become one record per subject. Name the skill whose format applies.
- **Leaves the repository:** the target has no place for it. Say where the policy sends such content. When there is no policy or it does not say, ask the user: delete it, or keep it outside the repository.

Derive the route from the documents in front of you and from the target. Wait for the user's answer before you move, rewrite or delete any of them.

Then carry out what they approved. Move with `git mv` so that history follows the file, and update every link to a moved document.

### 5. Report

Tell the user:

- What was written and where, and whether the guide is new.
- Which answers came from the repository, which from the policy and which from their standing preferences.
- Each point where the policy overrode the standard layout or this skill's defaults.
- What the migration did, and which documents still wait for their answer.

The files can be edited directly afterwards. Run this skill again to switch issue trackers, or when the policy changes.
