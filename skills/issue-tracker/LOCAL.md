# Issue tracker: Local Markdown

For a project whose issues and specs live as markdown files in `.scratch/`.

## Conventions

- One feature per directory: `.scratch/<feature-slug>/`
- The spec is `.scratch/<feature-slug>/spec.md`
- Implementation issues are one file per ticket at `.scratch/<feature-slug>/issues/<NN>-<slug>.md`, numbered from `01`, never a single combined tickets file
- Triage state is recorded as a `Status:` line near the top of each issue file (the label strings come from the project's label table). Labels are free text, so a missing label needs no creation step. The format records no category, so a local ticket is filed without one.
- Comments and conversation history append to the bottom of the file under a `## Comments` heading
- A comment that delivers one-off material holds up to about a screen of text. A ticket file is committed, so longer material is an attachment.
- An attachment is a file at `.scratch/<feature-slug>/attachments/<name>`, linked from the ticket by a relative path such as `../attachments/<name>`. It stays untracked while the ticket file is committed the way the project commits its tickets: where Git offers the file for commit, add `.scratch/*/attachments/` to the file that `git rev-parse --git-path info/exclude` names. This file is a copy for the link to reach. The original stays in the local folder of [One-off material](ONE_OFF_MATERIAL.md) under the same name, and the comment says that whoever ran the work keeps it.
- To search for an existing issue, grep every Markdown file under `.scratch/` (specs, maps and issue files) for the subject's terms and pass over files whose `Status:` shows them closed, such as `resolved` or `wontfix`.

## When a skill says "publish to the issue tracker"

Create a new file under `.scratch/<feature-slug>/` (creating the directory if needed).

## When a skill says "fetch the relevant ticket"

Read the file at the referenced path. The user will normally pass the path or the issue number directly.

## Wayfinding operations

Used by the `wayfinder` skill. The **map** is a file with one **child** file per ticket.

- **Map**: `.scratch/<effort>/map.md` (the Notes / Decisions-so-far / Fog body).
- **Child ticket**: `.scratch/<effort>/issues/NN-<slug>.md`, numbered from `01`, with the question in the body. A `Type:` line records the ticket type (`research`/`prototype`/`grilling`/`task`); a `Status:` line records `claimed`/`resolved`.
- **Blocking**: a `Blocked by: NN, NN` line near the top. A ticket is unblocked when every file it lists is `resolved`.
- **Frontier**: scan `.scratch/<effort>/issues/` for files that are open, unblocked, and unclaimed; first by number wins.
- **Claim**: set `Status: claimed` and save before any work.
- **Resolve**: append the answer under an `## Answer` heading, set `Status: resolved`, then append a context pointer (gist + link) to the map's Decisions-so-far in `map.md`.
