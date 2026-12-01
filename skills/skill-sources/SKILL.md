---
name: skill-sources
description: How agent skills reach a machine - skill sources, their sync and the links it makes. Use when adding, removing or changing a skill, when a skill is missing or stale on a machine, or when setting up or repairing a machine's skill sync.
---

# Skill sources

One way to install skills, for a user with several machines or several repositories of skills. A skill installed by hand, as a copy in the two folders named below, works beside it.

A **skill source** is a Git repository cloned on every machine that should have what it holds. Its skills are the folders under `skills/` that hold a `SKILL.md`; a source may also hold no skills. A machine keeps all its sources together in one folder named `Skill-Sources`, and every Git clone directly inside that folder is a source.

Each skill folder is linked into `~/.agents/skills` (read by Codex) and `~/.claude/skills` (read by Claude Code). Neither tool can be pointed at another folder, and both follow links. Real folders in those two places are skills that come from no source; the sync leaves them alone. Skill names must be unique across the sources on a machine: with a duplicate, the source synced last wins.

## The sync

One script per system does the whole job, and it runs from its clone of this source, so a machine has no installed copy of it:

| System | Script, relative to this file | Starts by itself |
| --- | --- | --- |
| Linux | `linux/sync-skill-sources`, linked as `~/.local/bin/sync-skill-sources` | At boot, through `linux/skill-sources-sync.service` |
| Windows | `windows/sync-skill-sources.ps1` | At sign-in, through `windows/sync-skill-sources-at-sign-in.ps1` and a scheduled task |

For every source it fetches and **fast-forwards**, then links each skill, or only those the machine [allows](#limiting-a-machines-skills), and removes links whose skill folder is gone. It never discards anything: local commits, edits and ignored files stay. A source that cannot be fast-forwarded is left as it is, the script reports "Could not update" and exits with 1; the other sources are still synced.

Run it by hand after pulling or editing a source, and to see why a skill is missing. On Linux:

```sh
~/.local/bin/sync-skill-sources; echo $?
```

On Windows, from the clone of this source, which works even when the skill's link is missing:

```powershell
pwsh -NoProfile -File skills\skill-sources\windows\sync-skill-sources.ps1; $LASTEXITCODE
```

## Limiting a machine's skills

A machine links every skill of its sources unless `~/.agents/skills.allow` exists. Then only the skills it names are linked: a UTF-8 file, one name per line, with `#` starting a comment; an empty file links none. The sync also removes links it made earlier to skills the file does not name, meaning links that lead into a source under `Skill-Sources`. A real folder or a link made by hand to somewhere else is never removed or replaced while the file exists; under a listed name it fails the sync with "Skipped …". The clones stay whole, so an unlisted skill can still be read from its folder.

The file may be a link, for example to a file kept in a repository. A name that no source has fails the sync with "Allowed skill … not found", and the listed skills are still linked. A file that cannot be read, such as a link whose target is gone, fails the sync and changes no link except removing dangling ones.

## Changing a skill

1. Edit the skill in its source, commit and push. Any machine whose token may push to the source can do this.
2. Run the sync on each machine that should get the change now. The others get it when they next start.

## When the sync fails

- **"Could not update":** run `git status` and `git log --oneline '@{upstream}..'` in that source. Diverged history: rebase onto the upstream branch, then push. Edits or untracked files that the incoming commits would overwrite: commit them or move them away, by the user's choice when they are not yours. No network or a refused token shows in the message from the fetch. Commits that are only ahead of the remote do not fail the sync; push them.
- **"Git does not accept … as a clone":** run `git status` in that folder; the usual cause on Windows is a clone owned by another account: hand it over with `icacls <folder> /setowner <user> /T`.
- **"Skipped … a real folder is in the way"** or **"… a link to somewhere outside the sources is in the way":** a skill of the same name exists outside any source. Rename or remove one of the two.
- **"Allowed skill … not found" or "Could not read …skills.allow":** see [Limiting a machine's skills](#limiting-a-machines-skills); fix the name in the list, or the link that leads to it.
- **On Linux, what happened at boot:** `systemctl --user status skill-sources-sync.service`. The unit retries a failed sync once a minute for about ten minutes, to cover a network that comes up late.
- **On Windows, what happened at sign-in:** `%LOCALAPPDATA%\sync-skill-sources.log` holds the messages and exit code of the last attempt. The task's last result is 0 once an attempt succeeded and 1 when all ten failed.

## Setting up a machine

Giving a machine its `Skill-Sources` folder and the sync that starts by itself is in [SETUP.md](SETUP.md), with the limits of the sync on Windows.
