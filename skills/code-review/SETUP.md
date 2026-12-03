# Setting up `code-review`

Read once by whoever installs the skill. An agent using the skill does not need this file.

With the skill folder installed and nothing else done, the skill runs when it is invoked: by a request to review a change, or by the `implement` and `wastelayer` skills.

## Review every code change

To have your agents review every code change before they hand it back, add this to your global instructions (`~/.claude/CLAUDE.md` for Claude Code, `~/.codex/AGENTS.md` for Codex):

```markdown
For every code change, read and follow `references/completion.md` of the `code-review` skill. Prototyping jobs and tasks that are limited to non-code changes are exempt from review, unless review is explicitly invoked by the user.
```

The line belongs to your machine and not to a project guide. A project guide is read by every contributor's agent, and this workflow is yours: a contributor without the skill would read an instruction that means nothing in their setup.

## What a project adds

A project states facts, without naming this skill:

- **Coding standards** in `docs/CODING_STANDARDS.md`, relative to the project guide. The Standards reviewer finds the file there; the guide needs no link to it.
- **Exceptions** in the same file: for example a credential that is checked in on purpose, so that the reviewer does not report it.
- **Checkpoints** in the project guide: a workflow to read at task start, or a decision the user makes before review. The completion workflow performs each where the guide places it.

## Reports

Reviewers write their reports to `~/.agents/review-reports/`, outside any repository. They stay there until you remove them.
