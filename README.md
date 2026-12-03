# Public Skills

Agent skills for Claude Code and Codex: an engineering workflow from idea to reviewed code, and tooling for running agents on your own machines.

## Installing

A skill is a folder under `skills/` that holds a `SKILL.md`. It is installed once its folder is in `~/.agents/skills` (read by Codex) and `~/.claude/skills` (read by Claude Code), as a copy or as a link. Two ways to get there:

- **Copy** the folders you want into both places. Nothing else is needed; updating means copying again.
- **Sync, recommended:** clone this repository into a folder named `Skill-Sources` and let the `skill-sources` skill link every skill and keep the clone up to date. Its [setup guide](skills/skill-sources/SETUP.md) covers Linux and Windows.

Some skills bring scripts beside their `SKILL.md` and expect them to stay in the skill's folder. Skills refer to each other by name, so install the ones a skill names along with it.

## What is here

| Skills | What they are |
| --- | --- |
| `ask-matt`, `codebase-design`, `diagnosing-bugs`, `grill-me`, `grill-with-docs`, `grilling`, `pr`, `research`, `retro`, `tdd`, `teach`, `to-questionnaire`, `to-spec`, `to-tickets`, `triage`, `wait-what`, `wizard` | Copies from [mattpocock/skills](https://github.com/mattpocock/skills), last refreshed on 2026-12-02 from revision `d1478fcb140db0b93c0c8df17bcfd311844749d0` (v1.3.2) |
| `code-review`, `handoff`, `implement`, `prototype`, `setup-matt-pocock-skills`, `wastelayer`, `writing-for-agents` | Forks of skills from the same repository, taken at revision `3cca18b368ae95cdbdebbff572ccafa662551015` and compared with the refresh revision since; `wastelayer` began as its `implement-spec` at revision `4588b32ecab9ecc9fc8cc6b6c5e7d675b6004b0d` |
| `domain-modeling`, `improve-codebase-architecture`, `wayfinder` | Forks of skills from the same repository, taken at revision `d1478fcb140db0b93c0c8df17bcfd311844749d0` (v1.3.2): decisions are kept as one living record per subject under `docs/decisions/`, where upstream keeps numbered ADRs |
| `copilot`, `issue-tracker`, `note-taker`, `skeleton` | Written here: ways of working on code with an agent |
| `skill-sources`, `display-slots`, `windows-desktop`, `minecraft-testing` | Written here: running agents on a machine, with its screen and its games |
| `t3-code-source`, `t3-attachment-recovery`, `t3-release-review` | Written here: for [T3 Code](https://github.com/pingdotgg/t3code) |

The forks came from the private repositories they were developed in, without their history.

## Maintaining

- **A skill here names nothing private:** no machine, account or internal project of its author, and no skill that is not in this repository. What a project or a machine adds belongs in that project's guide or that machine's instructions.
- **Issues and decision records name nothing private either,** and each stands without private material.
- **An issue may cite private background by an anonymous identifier,** such as a T3 Code thread ID: an opaque ID that tells a stranger nothing and that only the maintainer's agents can resolve. Issues are the maintainer's own work, so the background helps there. Give the bare identifier with a neutral description, never its title, a host name or a link that names a project.
- **A decision record cites nothing private at all,** not even by identifier: a reader without access to the maintainer's conversations must be able to follow it in full.
- **Refresh the copies deliberately:** compare the upstream changes before copying them over. A fork is never overwritten by a refresh.

## Licence

[MIT](LICENSE). The copies and forks are the work of Matt Pocock, used under the same licence.
