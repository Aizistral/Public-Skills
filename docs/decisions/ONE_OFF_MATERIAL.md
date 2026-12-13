# One-off material

## It goes with its ticket or stays on the machine

Material that is written once and never maintained, such as research findings, investigation notes and benchmark results, is not put into the repository. It goes on the ticket it was produced for, as a comment or an attachment, and material without a ticket stays in a file on the machine of whoever produced it.

A file checked into the repository creates a duty to keep it current that nobody will meet, and it grows the area every later agent searches while it goes stale. Keeping it on a branch of its own was rejected as well: the list of branches should hold what matters now, and deleting the branch erases the findings. Filing a ticket only to hold ticketless findings was rejected because it turns the tracker into storage.

## What a comment can hold is a comment

Text within the tracker's comment limit is posted as a comment, however long. An attachment is for what a comment cannot hold: text over the limit, binary files, and formats the tracker does not render. Attaching every long report was rejected: an attachment takes an upload, a download and a comparison, and where the tracker attaches files only through a browser it would leave readable findings held locally. The local markdown tracker is the exception, because its comments are text in a committed file: there, anything beyond about a screen is an attachment.

## Ticketless files live outside every checkout

The local file goes under `~/.agents/research/`; a retired prototype's archive is the one exception, kept with the prototypes as [Prototypes](PROTOTYPES.md) records. An ignored folder inside the checkout was rejected: an ignored file is one `git add -f` or one changed ignore rule away from a commit, and it is deleted with a worktree that is removed.

## A failed upload keeps the file local

When the tracker cannot take a file, or the material is more private than the tracker, the file stays local and the ticket says so. A branch, a gist or a paste service as the way round was rejected: each publishes the material somewhere its visibility was never decided, and the first brings back the branch this record removes. A project that wants another host names it in its tracker document.

An original is deleted only after the attachment has been fetched back and compared, because an upload that reports success can still be truncated or refused later.

## One rule, in `issue-tracker`

The rule is stated once, in a reference file of the `issue-tracker` skill, for every kind of one-off material, and `research` and `wayfinder` point to it. Stating it in `research` alone was rejected: the mechanics of attaching differ by tracker and already live in `issue-tracker`, and the next skill that produces such material would restate the rule.

On the local markdown tracker, whose tickets are files in the repository, an attachment is an untracked file beside the ticket. This is the one place where one-off material sits inside a checkout: a relative link from the ticket has to reach it. Because such a file is deleted with its checkout, it is only a copy, and the file outside the checkout stays. The ticket file is tracked like any ticket; the attachment is not, for the reason this record starts with.
