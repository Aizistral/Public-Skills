# T3 Code setup script for new worktrees: copies the Git-ignored AGENTS.md and
# CLAUDE.md files of the project's main checkout to the same paths in the worktree.
$ErrorActionPreference = 'Stop'

$root = $env:T3CODE_PROJECT_ROOT
$tree = $env:T3CODE_WORKTREE_PATH
if (-not $root -or -not $tree) { throw 'T3CODE_PROJECT_ROOT and T3CODE_WORKTREE_PATH must be set.' }
$treeLength = (Get-Item -LiteralPath $tree -Force).FullName.TrimEnd('\').Length

# Git prints paths as UTF-8 whatever the console's code page is.
[Console]::OutputEncoding = [Text.Encoding]::UTF8
$files = git -C $root -c core.quotePath=false ls-files --others --ignored --exclude-standard -- ':(glob)**/AGENTS.md' ':(glob)**/CLAUDE.md'
if ($LASTEXITCODE -ne 0) { throw "git ls-files failed in $root." }

foreach ($file in $files) {
    $source = Join-Path $root $file
    $target = Join-Path $tree $file
    if (-not (Test-Path -LiteralPath $source -PathType Leaf)) { continue }

    # The branch decides which folders exist, and a linked folder leads somewhere else.
    $parent = Get-Item -LiteralPath (Split-Path $target) -Force -ErrorAction Ignore
    if (-not $parent -or -not $parent.PSIsContainer) { continue }
    $linked = $false
    for ($folder = $parent; $folder.FullName.Length -gt $treeLength; $folder = $folder.Parent) {
        if ($folder.LinkType) { $linked = $true }
    }
    if ($linked) { continue }

    # What the branch already has there wins. The whole file is staged first, and
    # the move fails when anything at all has taken the name in the meantime.
    if (Get-Item -LiteralPath $target -Force -ErrorAction Ignore) { continue }
    $staged = Join-Path $parent.FullName ".worktree-setup.$([guid]::NewGuid().ToString('N'))"
    try {
        try { [IO.File]::Copy($source, $staged) } catch [IO.FileNotFoundException], [IO.DirectoryNotFoundException] { continue }
        try {
            [IO.File]::Move($staged, $target, $false)
            "Copied $file"
        } catch [IO.IOException] {
            if (-not (Get-Item -LiteralPath $target -Force -ErrorAction Ignore)) { throw }
        }
    } finally {
        Remove-Item -LiteralPath $staged -Force -ErrorAction Ignore
    }
}
