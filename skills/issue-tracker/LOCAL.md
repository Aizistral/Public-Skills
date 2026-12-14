# Issue tracker: Local Markdown

For a project whose issues and specs live as markdown files in `.scratch/`.

## Conventions

- To resolve a ticket, record the outcome in the comments and set `Status: resolved`.
- **Blocking**: a `Blocked by: NN, NN` line near the top. A ticket is unblocked when every listed ticket has a closed status, such as `resolved` or `wontfix`.
- One feature per directory: `.scratch/<feature-slug>/`
- The spec is `.scratch/<feature-slug>/spec.md`
- Implementation issues are one file per ticket at `.scratch/<feature-slug>/issues/<NN>-<slug>.md`, numbered from `01`, never a single combined tickets file
- Triage state is recorded as a `Status:` line near the top of each issue file (the label strings come from the project's label table). Labels are free text, so a missing label needs no creation step. The format records no category, so a local ticket is filed without one.
- Comments and conversation history append to the bottom of the file under a `## Comments` heading
- A comment that delivers one-off material holds up to about a screen of text. A ticket file is committed, so longer material is an attachment.
- An attachment is a file at `.scratch/<feature-slug>/attachments/<name>`, linked from the ticket by a relative path such as `../attachments/<name>`. It stays untracked while the ticket file is committed the way the project commits its tickets: where Git offers the file for commit, add `.scratch/*/attachments/` to the file that `git rev-parse --git-path info/exclude` names. This file is what the link reaches. The local copy that [One-off material](ONE_OFF_MATERIAL.md) describes stays, under the same name, and the comment says that whoever ran the work keeps it.
- To search for an existing issue, grep every Markdown file under `.scratch/` (specs and issue files) for the subject's terms and pass over files whose `Status:` shows them closed, such as `resolved` or `wontfix`.

## When a skill says "publish to the issue tracker"

Create a new file under `.scratch/<feature-slug>/` (creating the directory if needed).

## When a skill says "fetch the relevant ticket"

Read the file at the referenced path. The user will normally pass the path or the issue number directly.
