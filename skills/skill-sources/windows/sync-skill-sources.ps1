# Updates every skill source on this machine and links its skills.
# Runs from its own clone; see SKILL.md one folder up.
#Requires -Version 7.2
$ErrorActionPreference = 'Stop'
# A failing git call must not stop the script: its exit code is checked instead.
$PSNativeCommandUseErrorActionPreference = $false

# Junctions and symbolic links only; other reparse points, such as cloud placeholders, have no target.
function Test-Link($entry) {
    $entry.LinkType -in 'Junction', 'SymbolicLink'
}

# On Windows 11 an elevated process, such as an SSH session, cannot pass through a junction that a process
# without elevation made, such as the sync at sign-in. It can still read where that junction points.
$untrustedMountPoint = 0x800701C0
# Windows resolves no chain of more links than this, counting links among the folders on the way.
$maxLinks = 31

# The path Windows itself gives an existing file or folder, whatever links or substituted drives the given path runs through.
function Get-FinalPath($path) {
    if (-not ('SkillSources.FinalPath' -as [type])) {
        Add-Type -Namespace SkillSources -Name FinalPath -MemberDefinition @'
[DllImport("kernel32.dll", CharSet = CharSet.Unicode, SetLastError = true)]
static extern Microsoft.Win32.SafeHandles.SafeFileHandle CreateFileW(string name, uint access, uint share, IntPtr security, uint disposition, uint flags, IntPtr template);
[DllImport("kernel32.dll", CharSet = CharSet.Unicode, SetLastError = true)]
static extern uint GetFinalPathNameByHandleW(Microsoft.Win32.SafeHandles.SafeFileHandle file, System.Text.StringBuilder path, uint size, uint flags);
public static string Get(string name) {
    // No access asked, so that anything opens; backup semantics, so that a folder opens at all.
    using (var file = CreateFileW(name, 0, 7, IntPtr.Zero, 3, 0x02000000, IntPtr.Zero)) {
        if (file.IsInvalid) throw new System.ComponentModel.Win32Exception();
        var path = new System.Text.StringBuilder(32768);
        uint length = GetFinalPathNameByHandleW(file, path, (uint)path.Capacity, 0);
        if (length == 0 || length >= path.Capacity) throw new System.ComponentModel.Win32Exception();
        return path.ToString();
    }
}
'@
    }
    $final = [SkillSources.FinalPath]::Get($path)
    if ($final.StartsWith('\\?\UNC\')) { '\\' + $final.Substring(8) } else { $final -replace '^\\\\\?\\' }
}

# The end of a chain of links, or the entry itself when it is no link. A dangling end is returned as a path that does not exist.
function Resolve-LinkChain($entry) {
    if (-not (Test-Link $entry)) { return $entry }
    try {
        # Nothing when the link has been replaced by a real entry since it was read; that entry is then judged as itself.
        return $entry.ResolveLinkTarget($true) ?? $entry
    } catch {
        $problem = $_.Exception
        if ($problem -is [Management.Automation.MethodInvocationException]) { $problem = $problem.InnerException }
        if ($problem.HResult -ne $untrustedMountPoint) { throw }
    }

    # Windows refused to pass through a link in the chain, so the whole chain is followed by hand, one link at a time.
    # Whatever this cannot judge as Windows would stops the script, so that no link is kept or deleted on a guess.
    $start = $entry
    $links = 0
    while (Test-Link $entry) {
        for ($folder = $entry.Parent; $folder; $folder = $folder.Parent) {
            if ($folder.LinkTarget) { $links++ }
        }
        if (++$links -gt $maxLinks) { throw "$($start.FullName) leads through more links than Windows follows" }
        $target = $entry.ResolveLinkTarget($false)
        # Get-Item reports a path that Windows refuses to pass through as not found, which would make a valid link look dangling.
        try {
            $attributes = [IO.File]::GetAttributes($target.FullName)
        } catch [IO.FileNotFoundException], [IO.DirectoryNotFoundException] {
            return $target
        }
        if (($entry -is [IO.DirectoryInfo]) -ne $attributes.HasFlag([IO.FileAttributes]::Directory)) {
            throw "$($entry.FullName) is a link to a $(if ($entry -is [IO.DirectoryInfo]) { 'folder' } else { 'file' }) but leads to $($target.FullName), which is not one"
        }
        $entry = Get-Item -LiteralPath $target.FullName -Force
    }
    # The path the end was reached by may run through a link folder or a substituted drive.
    Get-Item -LiteralPath (Get-FinalPath $entry.FullName) -Force
}

# This file is skills\skill-sources\windows\sync-skill-sources.ps1 inside a source,
# so the folder that holds every source is three levels above the skill's folder.
# Started through a linked skill folder, that folder is a link and is followed to the clone first.
$skillDir = Resolve-LinkChain (Get-Item -LiteralPath (Split-Path $PSScriptRoot))
$sourcesDir = (Resolve-Path -LiteralPath "$($skillDir.FullName)\..\..\..").Path
# The folders that Codex and Claude Code read skills from.
$linkDirs = "$HOME\.agents\skills", "$HOME\.claude\skills"
# A machine may limit its skills to the names in this file; without it, every skill is linked.
$allowFile = "$HOME\.agents\skills.allow"
$failed = $false

function Add-Failure($message) {
    Write-Warning $message
    $script:failed = $true
}

# $null when the machine has no list. A list that cannot be read leaves the links of existing skills as they are.
$allowed = $null
$linking = $true
if (Get-Item -LiteralPath $allowFile -Force -ErrorAction Ignore) {
    try {
        $allowed = [Collections.Generic.HashSet[string]]::new([StringComparer]::Ordinal)
        # UTF-8 whatever byte-order mark the file has, as on Linux; a UTF-8 one is dropped.
        # One name per line, CR or LF ending a line; '#' starts a comment. Only ASCII whitespace is trimmed.
        $reader = [IO.StreamReader]::new($allowFile, [Text.UTF8Encoding]::new($false), $false)
        try { $text = $reader.ReadToEnd() } finally { $reader.Dispose() }
        if ($text.StartsWith([char]0xFEFF)) { $text = $text.Substring(1) }
        foreach ($line in $text -split '\r\n|\r|\n') {
            $name = ($line -replace '#.*').Trim(" `t`v`f")
            if ($name) { [void]$allowed.Add($name) }
        }
    } catch {
        Add-Failure "Could not read ${allowFile}, so no skill was linked or unlinked: $_"
        $allowed = $null
        $linking = $false
    }
}
$found = [Collections.Generic.HashSet[string]]::new([StringComparer]::Ordinal)

# Follows a chain of links to its end, so a link to a dangling link counts as missing too.
function Test-LinkTargetExists($entry) {
    (Resolve-LinkChain $entry).Exists
}

# Whether the end of a link's chain is inside a source: a link the sync made, not one made by hand.
function Test-LinkIntoSources($entry) {
    (Resolve-LinkChain $entry).FullName.StartsWith("$sourcesDir\", [StringComparison]::OrdinalIgnoreCase)
}

New-Item -ItemType Directory -Force -Path $linkDirs | Out-Null

foreach ($source in Get-ChildItem -LiteralPath $sourcesDir -Directory -Force) {
    # Only a folder that is itself the root of a clone; Git would otherwise act on a parent repository.
    $topLevel = git -C $source.FullName rev-parse --show-toplevel 2>$null
    if ($topLevel -ne $source.FullName.Replace('\', '/')) {
        # A folder with Git data of its own was meant to be a source: Git could not read it, or does not trust it.
        if (Test-Path -LiteralPath "$($source.FullName)\.git") {
            Add-Failure "Git does not accept $($source.FullName) as a clone; run 'git status' there for the reason"
        }
        continue
    }

    # Fast-forward only: local commits and edits are never discarded, ignored files included.
    git -C $source.FullName fetch --quiet
    if ($LASTEXITCODE -eq 0) {
        git -C $source.FullName merge --quiet --ff-only --no-overwrite-ignore --no-autostash '@{upstream}'
    }
    if ($LASTEXITCODE -ne 0) { Add-Failure "Could not update $($source.FullName)" }

    $skillsDir = "$($source.FullName)\skills"
    if (-not $linking -or -not (Test-Path -LiteralPath $skillsDir)) { continue }

    try {
        $skills = Get-ChildItem -LiteralPath $skillsDir -Directory -Force
    } catch {
        Add-Failure "Could not read ${skillsDir}: $_"
        continue
    }

    foreach ($skill in $skills) {
        if (-not (Test-Path -LiteralPath "$($skill.FullName)\SKILL.md" -PathType Leaf)) { continue }
        [void]$found.Add($skill.Name)
        if ($null -ne $allowed -and -not $allowed.Contains($skill.Name)) { continue }

        foreach ($linkDir in $linkDirs) {
            $link = Join-Path $linkDir $skill.Name

            try {
                $existing = Get-Item -LiteralPath $link -Force -ErrorAction Ignore
                if ($existing -and -not (Test-Link $existing)) {
                    Add-Failure "Skipped ${link}: a real folder is in the way"
                    continue
                }
                # A machine with a list keeps links made by hand; without one, the sync replaces them as it always did.
                if ($existing -and $null -ne $allowed -and (Test-LinkTargetExists $existing) -and -not (Test-LinkIntoSources $existing)) {
                    Add-Failure "Skipped ${link}: a link to somewhere outside the sources is in the way"
                    continue
                }
                # Deletes the link only, never what it points to.
                if ($existing) { $existing.Delete() }
                New-Item -ItemType Junction -Path $link -Target $skill.FullName | Out-Null
            } catch {
                Add-Failure "Could not link ${link}: $_"
            }
        }
    }
}

# A skill removed from its source leaves a dangling link behind.
$entries = Get-ChildItem -LiteralPath $linkDirs -Force -ErrorAction SilentlyContinue -ErrorVariable unreadable
# A folder that cannot be listed must not stop the cleanup of the other.
foreach ($problem in $unreadable) { Add-Failure "Could not list a skills folder: $problem" }

foreach ($entry in $entries) {
    try {
        if (-not (Test-Link $entry)) { continue }
        if (-not (Test-LinkTargetExists $entry)) {
            $entry.Delete()
        } elseif ($null -ne $allowed -and -not $allowed.Contains($entry.Name) -and (Test-LinkIntoSources $entry)) {
            # A skill this machine does not list, linked from one of its sources. Links made by hand elsewhere stay.
            $entry.Delete()
        }
    } catch {
        Add-Failure "Could not check $($entry.FullName): $_"
    }
}

if ($null -ne $allowed) {
    foreach ($name in $allowed) {
        if (-not $found.Contains($name)) { Add-Failure "Allowed skill $name not found in any source" }
    }
}

exit ([int]$failed)
