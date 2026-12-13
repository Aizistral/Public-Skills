# Retiring a prototype

**Retiring** a prototype preserves what is worth keeping, so that the prototype itself is no longer needed. Anyone can do it from the location the author reported: the author when asked, the environment, or a later maintainer.

## When a prototype may be retired

All three must hold. Where one is in doubt, keep the prototype and report why.

- **Answered.** The verdict is recorded and no revision is waiting for feedback.
- **Free of dependants.** No open pull or merge request carries it, and no other branch or worktree builds on it.
- **Yours to retire.** An agent made it for this question. A branch a person created, or one that holds someone else's commits, stays, and you report it.

## Standalone

1. **Commit what Git does not hold yet**: a presented state still uncommitted, and every file the prototype needs to run, ignored ones included.
2. **Build the archive** from the revision that answered the question, in the prototype's repository:

   ```sh
   git bundle create history.bundle --all
   git archive --format=zip --add-file=history.bundle -o ../<experiment>.zip <revision>
   rm history.bundle
   ```

   The ZIP opens and runs as it is, and `history.bundle` inside it carries every branch and tag with no other repository needed.
3. **Verify a fresh restore.** Unzip into a new folder. `git bundle list-heads history.bundle` must list every branch and tag that `git show-ref` lists in the repository, with the same hashes. `git clone history.bundle restored` must succeed. Then open the unzipped prototype and run it, assets included.
4. **Deliver it.** Attach the ZIP to the prototype's ticket as one-off material, the way the `issue-tracker` skill describes, and say on the ticket that the attachment replaces the location reported there. The ZIP at `~/.agents/prototypes/<project>/<experiment>.zip` is its local copy, in place of the folder that skill names. Without a ticket it stays there for the user, and you report the path.
5. **Remove the repository folder**, once the delivered copy is verified. A step that fails leaves the repository in place: report what failed.

## Integrated

How much is preserved depends on what became of the prototype:

- **Adopted.** The implementation continues on the prototype's branch. Temporary scaffolding and losing variants are removed in new commits, so the presented revisions stay in its history. Where the project's merge keeps that history, it is the record and nothing more is needed. Where it would be lost, as with a squash merge, bundle the branch first as below, if the losing designs are substantive.
- **Superseded, and substantive.** Record the conclusions on the ticket, then preserve the branch as an incremental bundle against a durable base:

  ```sh
  git bundle create <experiment>.bundle <base>..<branch>
  ```

  `<base>` is a commit that the project's default branch holds on the remote. Verify in a fresh clone of the remote: `git fetch <path>/<experiment>.bundle <branch>:<branch>` must succeed, and `git rev-parse <branch>` must give the original tip. Deliver the bundle the way a standalone archive is delivered, with the base's hash and that fetch command as the restore instructions. A bundle holds commits only. Commit uncommitted inputs first, and name in the instructions whatever the prototype needs from outside Git, such as external services and large assets, or pack it beside the bundle.
- **Disposable.** An attempt that was never presented, or that holds nothing a later reader would want, needs no archive.

Retiring an integrated prototype ends here. Its branch, and any worktree it has, stay for whoever maintains the repository.
