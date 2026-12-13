# One-off material

**One-off material** is written once and never maintained: research findings, investigation notes, benchmark results, reference material someone supplied, an artifact made to explain something. What the project keeps current, such as its documentation and decision records, is the opposite case and belongs in version control.

One-off material goes with its ticket or stays on the machine. It gets no branch, commit or worktree of its own, including when an upload fails. Where the project's guide or tracker document sets another place for such material, the project's rule applies.

## Where it goes

- **The local folder** is `~/.agents/research/<project>/`, outside every checkout. Material is written there first, as its **local copy**. A local copy goes once a comment on the ticket holds its content in full; an attached one goes by the rules under Attachments.
- **With a ticket.** Material goes on the ticket it answers. Material with no ticket of its own that arose while working one goes on that one, even when a different task will use it. What a comment can hold is a comment. What it cannot hold, being over the tracker's limit, binary, or in a format the tracker does not render, is a comment that summarises it and links an **attachment**, made as the reference for the tracker describes.
- **Without a ticket.** Answer in the conversation. A file that is needed stays in the local folder, and you report its path. File no ticket to hold it.

## Attachments

- **Verify before removing the local copy.** Fetch the attachment back through its link and compare hashes with the local copy. Only a match lets the local copy go. On the local markdown tracker it always stays, because the attached file there is deleted with its checkout.
- **When a file cannot be attached or verified,** the local copy stays. Post what a comment can hold, say there that the rest is kept by whoever ran the work, and give the user the gap and the path. The path itself stays out of the comment.
- **Visibility.** Post only what everyone who can read the ticket may see, and ask the user where that is unclear. Material more private than the tracker stays in the local folder, beside a comment that carries what can be shared.

## What is kept

The conclusions and the evidence they rest on, a chart made to explain them included. Raw logs, generated binaries and throwaway harnesses are kept only where a conclusion cannot be checked without them.
