# Issue tracker: GitLab

For a project whose issues and specs live as GitLab issues. Use the [`glab`](https://gitlab.com/gitlab-org/cli) CLI for all operations.

## Conventions

- **Create an issue**: `glab issue create --title "..." --description "..."`. Use a heredoc for multi-line descriptions. Pass `--description -` to open an editor.
- **Read an issue**: `glab issue view <number> --comments`. Use `-F json` for machine-readable output.
- **List issues**: `glab issue list -O json` with appropriate `--label` filters.
- **Search for an existing issue**: `glab issue list --search "<terms>" --per-page 100 -O json`. It lists open issues and searches titles and descriptions; comments are not searched.
- **Comment on an issue**: `glab issue note <number> --message "..."`. GitLab calls comments "notes". A note holds about 1 MB of text, unless the instance sets less.
- **Post a long note**: `glab api projects/:id/issues/<number>/notes --method POST --field "body=@<path>"`, which reads the text from the file. A command line holds far less than a note does.
- **Attach a file**: `glab api projects/:id/uploads --method POST --form "file=@<path>"`, then put the `markdown` value of the response into the note; it is a link that renders in any issue or merge request of the project. `--form` sends the file itself as multipart form data. `--field "file=@<path>"` sends the file's text as a string parameter, which the endpoint rejects, so nothing is uploaded. The instance sets the size limit, 100 MB unless changed. To verify, download the upload with `glab api "projects/:id/uploads/<secret>/<filename>" > <copy>`, taking both parts from the `url` of the response, and compare hashes. Redirect in a shell that keeps bytes as they are, such as bash or PowerShell 7.4; Windows PowerShell re-encodes them. The download route exists from GitLab 17.4, and an upload that cannot be compared counts as unverified.
- **Apply / remove labels**: `glab issue update <number> --label "..."` / `--unlabel "..."`. Multiple labels can be comma-separated or by repeating the flag.
- **Create a missing label**: `glab label create --name "<name>" --description "..."`. Applying a label the project lacks creates it silently, with no description. Check one label by name with `glab api "projects/:fullpath/labels/<name>"` (spaces as `%20`), which answers 404 when the label is missing.
- **Close**: `glab issue close <number>`. `glab issue close` does not accept a closing comment, so post the explanation first with `glab issue note <number> --message "..."`, then close.
- **Merge requests**: GitLab calls PRs "merge requests". Use `glab mr create`, `glab mr view`, `glab mr note`, etc., the same shape as `gh pr ...` with `mr` in place of `pr` and `note`/`--message` in place of `comment`/`--body`.

Infer the repo from `git remote -v`; `glab` does this automatically when run inside a clone.

## Merge requests as a triage surface

The project's tracker document says whether merge requests from outside contributors are triaged as requests. Where it is silent, they are not.

When they are, MRs run through the same labels and states as issues, using the `glab mr` equivalents:

- **Read an MR**: `glab mr view <number> --comments` and `glab mr diff <number>` for the diff.
- **List external MRs for triage**: `glab mr list -O json`, then keep only MRs whose author is not a project member/owner (a contributor's MR, not a maintainer's in-flight work).
- **Comment / label / close**: `glab mr note`, `glab mr update --label`/`--unlabel`, `glab mr close`.

Unlike GitHub, GitLab numbers issues and MRs separately, so `#42` is unambiguous once you know which surface the maintainer means.

## When a skill says "publish to the issue tracker"

Create a GitLab issue.

## When a skill says "fetch the relevant ticket"

Run `glab issue view <number> --comments`.

## Wayfinding operations

Used by the `wayfinder` skill. The **map** is a single issue with **child** issues as tickets.

- **Map**: a single issue labelled `wayfinder:map`, holding the Notes / Decisions-so-far / Fog body. `glab issue create --label wayfinder:map`. (On GitLab tiers with native epics, an epic may hold the map instead; a labelled issue works everywhere.)
- **Child ticket**: an issue carrying `Part of #<map>` at the top of its description, linked to the map (`glab issue create --linked-issues <map> --link-type relates_to`), and labels `wayfinder:<type>` (`research`/`prototype`/`grilling`/`task`). Once claimed, the ticket is assigned to the driving dev.
- **Blocking**: GitLab's **native blocking link**, the canonical, UI-visible representation. Add it with the `/blocked_by #<n>` quick action, posted as a note (`glab issue note <child> --message "/blocked_by #<blocker>"`). Native blocking links are a Premium/Ultimate feature; on the free tier (or where unavailable) fall back to a `Blocked by: #<n>, #<n>` line at the top of the description. A ticket is unblocked when every blocker is closed.
- **Frontier query**: list the map's children with `glab api projects/:id/issues/<map>/links`, keeping open issues that carry a `wayfinder:<type>` label; drop any with an open blocker: a native `blocked_by` link to an open issue (`glab api projects/:id/issues/<child-iid>/links`), or an open issue in the `Blocked by` line, or an assignee; first in map order wins.
- **Claim**: `glab issue update <n> --assignee @me`, the session's first write.
- **Resolve**: `glab issue note <n> --message "<answer>"`, then `glab issue close <n>`, then append a context pointer (gist + link) to the map's Decisions-so-far.
