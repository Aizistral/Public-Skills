# Retiring a prototype

**Retiring** a prototype preserves what is worth keeping, so that the prototype itself is no longer needed. Anyone can do it from the location the author reported: the author when asked, the environment, or a later maintainer.

## When a prototype may be retired

Once its question is **answered**: the verdict is recorded and no revision is waiting for feedback. Where that is in doubt, keep the prototype and report why.

## Standalone

1. **Commit what Git does not hold yet**: a presented state still uncommitted, and every file the prototype needs to run, ignored ones included: `git status --short --ignored` lists both. The commit goes on the branch that answered the question.
2. **Build the archive** in the prototype's repository, with the branch that answered the question checked out, so that a restore opens on it. `<revision>` is that branch's tip, with step 1's commit on it:

   ```sh
   git bundle create history.bundle --all
   git archive --format=zip --add-file=history.bundle -o ~/.agents/prototypes/<project>/<experiment>.zip <revision>
   rm history.bundle
   ```

   The ZIP opens and runs as it is, and `history.bundle` inside it carries every branch and tag with no other repository needed.
3. **Verify a fresh restore.** Unzip into a new temporary folder outside the repository, and remove that folder once this step is over, whether it passed or not. `git bundle list-heads history.bundle` must list every branch and tag that `git show-ref` lists in the repository, with the same hashes. `git clone history.bundle restored` must succeed. Then open the unzipped prototype and run it, assets included.
4. **Deliver it.** Attach the ZIP to the prototype's ticket as one-off material, the way the `issue-tracker` skill describes, and say on the ticket that the attachment replaces the location reported there. The ZIP at `~/.agents/prototypes/<project>/<experiment>.zip` is its local copy, in place of the folder that skill names. Without a ticket it stays there for the user, and you report the path.
5. **Remove the repository folder**, once step 3 has passed and, where there is a ticket, the attachment is verified. Until then the repository stays. Where step 3 fails, delete the ZIP and report what failed. Where attaching or verifying fails, the repository stays, and so does the ZIP as its local copy, as the `issue-tracker` skill says; report both paths and what failed.

## Integrated

How much is preserved depends on what became of the prototype:

- **Adopted.** The implementation continues on the prototype's branch. Temporary scaffolding and losing variants are removed in new commits, so the presented revisions stay in its history. Where the project's merge keeps that history, it is the record and nothing more is needed. Where it would be lost, as with a squash merge, bundle the branch first as below, if the losing designs are substantive.
- **Superseded, and substantive.** Preserve the branch as an incremental bundle against a durable base:

  1. **Commit what Git does not hold yet** on the branch: every input the prototype needs to run, except what the project keeps outside Git, such as external services and large assets; step 5 says how those are named or delivered.
  2. **Record the conclusions** on the ticket.
  3. **Build the bundle** outside the checkout. `<base>` is a commit that the project's default branch holds on the remote:

     ```sh
     mkdir -p ~/.agents/prototypes/<project>
     git bundle create ~/.agents/prototypes/<project>/<experiment>.bundle <base>..<branch>
     ```

  4. **Verify it where the branch is absent.** In a new temporary folder outside the checkout, make the check clone with `git clone --no-local --single-branch <remote> check`, and remove that folder once this step is over, whether it passed or not. `--single-branch` leaves the prototype's branch out. `--no-local` stops a clone from a path copying its commits anyway. Without either, a bundle against the wrong base would pass. In that clone, `git fetch ~/.agents/prototypes/<project>/<experiment>.bundle <branch>:<branch>` must succeed, and `git rev-parse <branch>` must give the original tip. Then switch to the branch and run the prototype.
  5. **Deliver it.** The restore instructions are the base's hash, that fetch command, and whatever the prototype needs from outside Git, such as external services and large assets. Attach the bundle to the ticket as one-off material, the way the `issue-tracker` skill describes, with the restore instructions; a file the prototype needs from outside Git can go as a second attachment. The bundle you created is its local copy, in place of the folder that skill names. Without a ticket it stays there for the user, beside a text file holding the conclusions and the restore instructions, and you report both paths.
- **Disposable.** An attempt that was never presented, or that holds nothing a later reader would want, needs no archive.

Retiring an integrated prototype ends here. Its branch, and any worktree it has, stay for whoever maintains the repository.
