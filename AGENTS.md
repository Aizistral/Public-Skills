# Repository guidelines

Public Skills publishes agent skills for Claude Code and Codex: an engineering workflow from idea to reviewed code, and tooling for running agents on your own machines.

## Project structure

- `skills/<name>/` is one skill: its `SKILL.md`, any reference files and scripts it points to, `SETUP.md` when a machine needs more than the folder, and `agents/openai.yaml` with the short description Codex shows and whether Codex may invoke the skill by itself. It sets no `display_name`, so every tool shows the skill under its `name`.
- `docs/decisions/` holds the decision records about how the skills work together.
- [README.md](README.md) is the catalogue of skills, where each skill came from and the rules for maintaining them.

## Changing a skill

Every change to a skill, an issue or a decision record follows [Maintaining](README.md#maintaining) in the README.

This repository is public. Skills, issues, comments and decision records name nothing private: no machine, account, private repository or internal project of the maintainer, and no skill outside this repository. An issue or comment may cite private background only by an anonymous identifier, such as T3 Code thread ID, as Maintaining describes; a decision record cites none at all. A change to a copied or forked skill also keeps [Where the skills come from](README.md#where-the-skills-come-from) true.

The repository has no build and no tests.

## Commits and pull requests

Commit subjects state the change as a sentence without a type prefix, such as "Ignore the .worktrees folder" or "Name skills by their bare names, without upstream's leading slash". Most changes are committed straight to `master`; a larger one can arrive as a pull request from a topic branch, merged with a merge commit.

## Documentation

[Issue tracker](docs/ISSUE_TRACKER.md): where issues live, what the labels mean and how tickets are filed and linked.

[Decisions](docs/decisions/): one record per subject, stating what is decided now and why. Read the records for the area you change. A change to decided behaviour updates its record in the same change; say so when a change contradicts one.
