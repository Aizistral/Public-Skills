# Started at sign-in by a scheduled task; see SKILL.md one folder up.
# The network may not be up yet, so a failed sync is retried once a minute, ten attempts in all.
#Requires -Version 7.2
# The task's window is hidden; the last attempt's messages are kept here.
$log = "$env:LOCALAPPDATA\sync-skill-sources.log"

foreach ($attempt in 1..10) {
    if ($attempt -gt 1) { Start-Sleep -Seconds 60 }

    # Its own process, so that every failure is an exit code.
    pwsh -NoProfile -File "$PSScriptRoot\sync-skill-sources.ps1" *> $log
    $exitCode = $LASTEXITCODE
    "Attempt ${attempt} at $(Get-Date -Format s): exit code $exitCode" >> $log

    if ($exitCode -eq 0) { exit 0 }
}
exit 1
