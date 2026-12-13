# Retiring a prototype

**Retiring** a prototype preserves what is worth keeping, so that the prototype itself is no longer needed. Anyone can do it from the location the author reported: the author when asked, the environment, or a later maintainer.

## When a prototype may be retired

Once its question is **answered**: the verdict is recorded and no revision is waiting for feedback. Where that is in doubt, keep the prototype and report why.

## Standalone

1. **Commit what Git does not hold yet**: a presented state still uncommitted, and every file the prototype needs to run, ignored ones included: `git status --short --ignored` lists both. The commit goes on the branch that answered the question.
2. **Build the archive** in the prototype's repository, with the branch that answered the question checked out, so that a restore opens on it. `<revision>` is that branch's tip, with step 1's commit on it:

   ```sh
   git bundle create history.bundle --all
   git archive --format=zip --add-file=history.bundle -o ../<experiment>.zip <revision>
   rm history.bundle
   ```

   The ZIP opens and runs as it is, and `history.bundle` inside it carries every branch and tag with no other repository needed.
3. **Verify a fresh restore.** Unzip into a new folder. `git bundle list-heads history.bundle` must list every branch and tag that `git show-ref` lists in the repository, with the same hashes. `git clone history.bundle restored` must succeed. Then open the unzipped prototype and run it, assets included.
4. **Deliver it.** Attach the ZIP to the prototype's ticket as one-off material, the way the `issue-tracker` skill describes, and say on the ticket that the attachment replaces the location reported there. The ZIP at `~/.agents/prototypes/<project>/<experiment>.zip` is its local copy, in place of the folder that skill names. Without a ticket it stays there for the user, and you report the path.
5. **Remove the repository folder**, once step 3 has passed and, where the ZIP was attached, the attachment is verified. A step that fails leaves the repository in place: delete the ZIP that failed and report what failed.

## Integrated

How much is preserved depends on what became of the prototype:

- **Adopted.** The implementation continues on the prototype's branch. Temporary scaffolding and losing variants are removed in new commits, so the presented revisions stay in its history. Where the project's merge keeps that history, it is the record and nothing more is needed. Where it would be lost, as with a squash merge, bundle the branch first as below, if the losing designs are substantive.
- **Superseded, and substantive.** Record the conclusions on the ticket, then preserve the branch as an incremental bundle against a durable base:

  ```sh
  mkdir -p ~/.agents/prototypes/<project>
  git bundle create ~/.agents/prototypes/<project>/<experiment>.bundle <base>..<branch>
  ```

  `<base>` is a commit that the project's default branch holds on the remote. Verify in a clone that holds the default branch alone, made with `git clone --no-local --single-branch <remote> check`: there `git fetch <path>/<experiment>.bundle <branch>:<branch>` must succeed, and `git rev-parse <branch>` must give the original tip. Then switch to the branch and run the prototype. Attach the bundle to the ticket as one-off material, the way the `issue-tracker` skill describes, with the base's hash and that fetch command as the restore instructions. The file you created is its local copy, in place of the folder that skill names. Without a ticket it stays there for the user, beside a text file that holds the conclusions and the restore instructions, and you report the path. A bundle holds commits only. Commit uncommitted inputs first, and name in the instructions whatever the prototype needs from outside Git, such as external services and large assets, or attach it as a second file beside the bundle.
- **Disposable.** An attempt that was never presented, or that holds nothing a later reader would want, needs no archive.

Retiring an integrated prototype ends here. Its branch, and any worktree it has, stay for whoever maintains the repository.
