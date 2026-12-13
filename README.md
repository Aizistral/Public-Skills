# Public Skills

Agent skills for Claude Code and Codex: an engineering workflow from idea to reviewed code, and tooling for running agents on your own machines.

## Installing

A skill is a folder under `skills/` that holds a `SKILL.md`. It is installed once its folder is in `~/.agents/skills` (read by Codex) and `~/.claude/skills` (read by Claude Code), as a copy or as a link. Two ways to get there:

- **Copy** the folders you want into both places. Updating means copying again.
- **Sync, recommended:** clone this repository into a folder named `Skill-Sources` and let the `skill-sources` skill link every skill and keep the clone up to date. Its [setup guide](skills/skill-sources/SETUP.md) covers Linux and Windows.

Every skill is optional: install the ones you have read and want. Some skills bring scripts beside their `SKILL.md` and expect them to stay in the skill's folder.

## What is here

The columns say what a partial install has to bring along:

- **Works in** names the agent a skill is limited to. "any" means Claude Code, Codex and whatever else reads skills.
- **Setup** links what a machine needs beyond the skill's folder. "none" means the folder is enough.
- **Uses** lists the skills a skill names. Install them with it; each brings its own setup.

### Planning and deciding

| Skill | What it does | Works in | Setup | Uses |
| --- | --- | --- | --- | --- |
| `grilling` | Interviews you about a plan, one decision at a time | any | none | |
| `grill-me` | Starts that interview on request | any | none | `grilling` |
| `grill-with-docs` | The same interview, writing glossary and decision records as it goes | any | none | `grilling`, `domain-modeling` |
| `wayfinder` | Plans work too large for one session as a map of decision tickets | any | none | `issue-tracker`, `grilling`, `domain-modeling`, `research`, `prototype` |
| `to-spec` | Turns the conversation into a spec on the tracker | any | none | `issue-tracker`, `setup-agent-docs` |
| `to-tickets` | Breaks a plan or spec into tickets with blocking links | any | none | `issue-tracker`, `setup-agent-docs` |
| `to-questionnaire` | Turns a decision you cannot answer into questions for someone else | any | none | |
| `research` | Investigates a question against primary sources and delivers the findings to their ticket or the conversation | any | none | `issue-tracker` |
| `prototype` | Builds a throwaway prototype to answer a design question, keeps every revision it showed and retires it when the question is answered | any | none | `checkouts`, `issue-tracker` |
| `codebase-design` | Vocabulary for designing deep modules | any | none | |
| `improve-codebase-architecture` | Finds deepening opportunities and reports them as HTML | any | none | `codebase-design`, `grilling`, `domain-modeling` |
| `teach` | Teaches you a skill or concept inside a workspace | any | none | |
| `note-taker` | Collects your messages until you say what to do with them | any | none | |
| `wait-what` | Has the agent explain its last message again | any | none | |

### Building and reviewing

| Skill | What it does | Works in | Setup | Uses |
| --- | --- | --- | --- | --- |
| `implement` | Implements a spec or tickets, through review | any | none | `code-review`, `issue-tracker` |
| `wastelayer` | Implements a spec and all its tickets as one unit, with an agent per ticket | any | none | `code-review`, `issue-tracker`, `checkouts` |
| `checkouts` | Says where work on a repository happens, who provides an isolated checkout, and when a worktree and its branches can go | any | none | |
| `tdd` | Test-driven development | any | none | `codebase-design`, `code-review` |
| `skeleton` | Sketches an implementation in source before it is written | any | none | |
| `copilot` | Makes bounded edits beside you, uncommitted and unreviewed | any | none | |
| `diagnosing-bugs` | A diagnosis loop for hard bugs and regressions | any | none | |
| `code-review` | Reviews a change with independent Spec, Complexity and Standards reviewers | any | [optional](skills/code-review/SETUP.md) | |
| `pr` | Writes a pull request body | any | none | |
| `handoff` | Compacts the conversation into a document for the next agent | any | none | |
| `retro` | Runs a retrospective on a coding session | any | none | `writing-for-agents` |
| `wizard` | Generates a script that walks you through steps only you can perform | any | none | |

### Project documents and tracker

| Skill | What it does | Works in | Setup | Uses |
| --- | --- | --- | --- | --- |
| `setup-agent-docs` | Sets up a project's guide, tracker document, labels and coding standards, to a documentation policy when there is one, and proposes a migration of older documents | any | none | `issue-tracker`, `domain-modeling` |
| `issue-tracker` | Operates GitHub, GitLab or local markdown issues | any | [required](skills/issue-tracker/SETUP.md) | `setup-agent-docs` |
| `triage` | Moves issues and outside pull requests through triage | any | none | `issue-tracker`, `setup-agent-docs`, `grilling`, `domain-modeling` |
| `domain-modeling` | Keeps a project's glossary and decision records | any | none | |
| `writing-for-agents` | How to write skills and agent instructions | any | none | |

### Running agents on a machine

| Skill | What it does | Works in | Setup | Uses |
| --- | --- | --- | --- | --- |
| `skill-sources` | Syncs skills from Git repositories to every machine | any | [required](skills/skill-sources/SETUP.md) | |
| `display-slots` | Gives each thread a private virtual desktop on Linux | T3 Code | [required](skills/display-slots/SETUP.md) | |
| `windows-desktop` | Drives the desktop of a Windows machine | any | [required](skills/windows-desktop/SETUP.md) | |
| `minecraft-testing` | Runs Minecraft clients and servers to test a mod in the game | any | [required](skills/minecraft-testing/SETUP.md) | |

`skill-sources` also holds two scripts that set up a new worktree in T3 Code; the sync itself needs no particular agent.

### T3 Code

| Skill | What it does | Works in | Setup | Uses |
| --- | --- | --- | --- | --- |
| `t3-code-source` | Answers how T3 Code works from its source | T3 Code | [required](skills/t3-code-source/SETUP.md) | |
| `t3-attachment-recovery` | Recovers a thread's attachments from local storage | T3 Code | [required](skills/t3-attachment-recovery/SETUP.md) | |
| `t3-release-review` | Weighs a T3 Code release against your installed version and history | T3 Code | none | |

## What the skills keep on a machine

- `~/.agents/research/` holds findings and other one-off material that had no ticket to go on or could not be attached to one, and the originals of files attached on a local markdown tracker. Nothing removes them: they are yours to read and delete.
- `~/.agents/prototypes/` holds standalone prototypes, one Git repository per experiment, and the archives of retired ones that had no ticket to go on. Nothing retires a prototype by itself. Where your environment does not, ask an agent to retire it: it archives the prototype, proves the archive restores, and only then removes the original.
- `~/.agents/review-reports/` holds the reports of `code-review`, kept the same way.

## Where the skills come from

| Skills | Origin |
| --- | --- |
| `codebase-design`, `diagnosing-bugs`, `grill-me`, `grill-with-docs`, `grilling`, `pr`, `retro`, `tdd`, `teach`, `to-questionnaire`, `to-spec`, `to-tickets`, `triage`, `wait-what`, `wizard` | Copies from [mattpocock/skills](https://github.com/mattpocock/skills), last refreshed on 2026-12-02 from revision `d1478fcb140db0b93c0c8df17bcfd311844749d0` (v1.3.2). They differ from upstream only in the names of skills, the paths of project documents and how they name other skills |
| `code-review`, `handoff`, `implement`, `prototype`, `setup-agent-docs`, `wastelayer`, `writing-for-agents` | Forks of skills from the same repository, taken at revision `3cca18b368ae95cdbdebbff572ccafa662551015` and compared with the refresh revision since; `setup-agent-docs` is its `setup-matt-pocock-skills`; `wastelayer` began as its `implement-spec` at revision `4588b32ecab9ecc9fc8cc6b6c5e7d675b6004b0d` |
| `domain-modeling`, `improve-codebase-architecture`, `wayfinder` | Forks of skills from the same repository, taken at revision `d1478fcb140db0b93c0c8df17bcfd311844749d0` (v1.3.2): decisions are kept as one living record per subject under `docs/decisions/`, where upstream keeps numbered ADRs. `wayfinder` also delivers research on its ticket, where upstream pushes a branch |
| `research` | A fork of the skill from the same repository, taken at revision `d1478fcb140db0b93c0c8df17bcfd311844749d0` (v1.3.2): findings go on the ticket they serve or stay outside the checkout, where upstream saves them in the repository |
| Every other skill | Written here |

The forks came from the private repositories they were developed in, without their history. Upstream's `ask-matt` is left out on purpose.

## Maintaining

- **A skill here names nothing private:** no machine, account or internal project of its author, and no skill that is not in this repository. What a project or a machine adds belongs in that project's guide or that machine's instructions.
- **Issues and decision records name nothing private either,** and each stands without private material.
- **An issue may cite private background by an anonymous identifier,** such as a T3 Code thread ID: an opaque ID that tells a stranger nothing and that only the maintainer's agents can resolve. Issues are the maintainer's own work, so the background helps there. Give the bare identifier with a neutral description, never its title, a host name or a link that names a project.
- **A decision record cites nothing private at all,** not even by identifier: a reader without access to the maintainer's conversations must be able to follow it in full.
- **Setup lives in `SETUP.md` beside the skill,** never in `SKILL.md`: it is read once by whoever installs the skill, not on every use. Every skill that needs more than its folder has one.
- **A skill limited to one agent says so in its description,** so that it does not load elsewhere.
- **Every skill has a row in the catalogue above.** Update the row in the change that adds a skill, removes one, or changes what it needs or names.
- **Refresh the copies deliberately:** compare the upstream changes before copying them over, and keep this repository's skill names and document paths in them, naming skills without upstream's leading slash. A fork is never overwritten by a refresh.

## Licence

[MIT](LICENSE). The copies and forks are the work of Matt Pocock, used under the same licence.
