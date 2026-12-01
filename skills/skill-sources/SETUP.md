# Setting up skill sources on a machine

How a machine gets its `Skill-Sources` folder and a sync that starts by itself. What the sync does and how to run it is in [SKILL.md](SKILL.md).

Private sources need the machine's forge token in place first, because the sync runs with nobody signed in to answer a prompt.

## Linux

1. Create the `Skill-Sources` folder, anywhere the user keeps repositories, and clone into it each source the machine should have, this one included. Each clone must track the remote branch that is pushed to.
2. Link the script and enable the unit, from the clone of this source:

   ```sh
   mkdir -p ~/.local/bin
   ln -sfn "$PWD/skills/skill-sources/linux/sync-skill-sources" ~/.local/bin/sync-skill-sources
   systemctl --user enable --now "$PWD/skills/skill-sources/linux/skill-sources-sync.service"
   ```

3. The user needs lingering for the unit to run at boot: `loginctl enable-linger`.

The link and the enabled unit are the machine's own state. A change to the unit file reaches a machine with the next sync, and takes effect after `systemctl --user daemon-reload`.

## Windows

PowerShell 7.2 or later is required.

1. Create the `Skill-Sources` folder, anywhere the user keeps repositories, and clone each source into it. A clone made over SSH belongs to the Administrators group, and Git then refuses to work in it for the signed-in user: hand it over with `icacls <folder> /setowner <user> /T`.
2. Register the task that runs the sync at sign-in, from PowerShell in the clone of this source:

   ```powershell
   $script = "$PWD\skills\skill-sources\windows\sync-skill-sources-at-sign-in.ps1"
   $action = New-ScheduledTaskAction -Execute (Get-Command pwsh).Source -Argument "-NoProfile -WindowStyle Hidden -File `"$script`""
   $settings = New-ScheduledTaskSettingsSet -ExecutionTimeLimit (New-TimeSpan -Minutes 30) -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries
   Register-ScheduledTask -TaskName 'sync-skill-sources' -Action $action -Trigger (New-ScheduledTaskTrigger -AtLogOn -User (whoami)) -Settings $settings -Force
   ```

Windows starts nothing for a user before sign-in, so there is no sync at boot. A console window flashes at sign-in and hides itself. Windows does not restart a task whose command exits with a failure code, which is why the retries are in the script. An attempt has no time limit of its own: the task's 30-minute limit ends a sync that hangs, and the log then lacks that attempt's result. A `SKILL.md` that is itself a symbolic link is not supported on Windows. Two syncs running at once are not prevented; one of them fails with a message and the next run repairs it.
