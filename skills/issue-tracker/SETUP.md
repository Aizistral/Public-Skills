# Setting up `issue-tracker`

Read once by whoever installs the skill. An agent using the skill does not need this file.

The skill runs the command-line tool of the project's tracker, so the machine needs the one its projects use, signed in to an account that may read and write issues:

- **GitHub:** [`gh`](https://cli.github.com/), signed in with `gh auth login`. `gh auth status` shows the account.
- **GitLab:** [`glab`](https://gitlab.com/gitlab-org/cli), signed in with `glab auth login`, once per host for a self-hosted GitLab. `glab auth status` shows the accounts.
- **Local markdown:** nothing.

What a project adds is its tracker document, `docs/ISSUE_TRACKER.md` relative to the project guide, which the `setup-agent-docs` skill writes.
