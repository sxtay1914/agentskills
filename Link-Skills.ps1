#requires -Version 5.1
<#
.SYNOPSIS
Link skills from this checkout into Codex or Claude Code on Windows.
.EXAMPLE
.\Link-Skills.ps1 -Agent Codex,Claude -Name tdd,review-changes
.EXAMPLE
.\Link-Skills.ps1 -Agent Codex -Project C:\work\api -WhatIf
.EXAMPLE
.\Link-Skills.ps1 -Agent Codex -Name tdd -Unlink
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [Parameter(Mandatory)]
    [ValidateSet('Codex', 'Claude')]
    [string[]] $Agent,
    [ValidateNotNullOrEmpty()]
    [string[]] $Name,
    [ValidateNotNullOrEmpty()]
    [string] $Project,
    [switch] $Unlink
)

$ErrorActionPreference = 'Stop'
if ($env:OS -ne 'Windows_NT') { throw 'This script uses Windows directory junctions.' }
$root = if ($Project) { Get-Item -LiteralPath $Project } else { Get-Item -LiteralPath $HOME }
if (!$root.PSIsContainer -or $root.PSProvider.Name -ne 'FileSystem') {
    throw 'Choose an existing filesystem directory.'
}

$locations = @{ Codex = '.agents\skills'; Claude = '.claude\skills' }
$available = @(Get-ChildItem -LiteralPath (Join-Path $PSScriptRoot 'skills') -Directory |
    Where-Object { !$_.LinkType -and (Test-Path -LiteralPath (Join-Path $_.FullName 'SKILL.md') -PathType Leaf) })
if (!$available.Count) { throw 'No skills found in this checkout.' }
foreach ($requested in $Name) {
    if ($requested -notin $available.Name) { throw "Unknown skill '$requested'. Choose from $($available.Name -join ', ')." }
}

# Check all destinations before making any changes. Never replace a pre-existing skill.
$changes = foreach ($client in ($Agent | Sort-Object -Unique)) {
    $folder = Join-Path $root.FullName $locations[$client]
    foreach ($skill in $available) {
        if ($Name -and $skill.Name -notin $Name) { continue }
        $path = Join-Path $folder $skill.Name
        $existing = Get-Item -LiteralPath $path -Force -ErrorAction SilentlyContinue
        if ($existing) {
            if ($existing.LinkType -ne 'Junction' -or $existing.Target -notcontains $skill.FullName) {
                throw "Another skill or file already exists at $path. Select other skills with -Name."
            }
            if (!$Unlink) { Write-Verbose "Already linked: $path"; continue }
        } elseif ($Unlink) { continue }
        [pscustomobject]@{ Folder = $folder; Path = $path; Source = $skill.FullName }
    }
}

if (!$changes) { Write-Output 'No changes needed.'; return }
foreach ($change in $changes) {
    if ($Unlink) {
        if ($PSCmdlet.ShouldProcess($change.Path, 'Remove this checkout''s junction')) {
            $item = Get-Item -LiteralPath $change.Path -Force
            if ($item.LinkType -ne 'Junction' -or $item.Target -notcontains $change.Source) {
                throw "Link target changed at $($change.Path)."
            }
            # Non-recursive removal leaves the source directory and all its contents intact.
            [System.IO.Directory]::Delete($change.Path)
            Write-Output "Unlinked $($change.Path)"
        }
    } elseif ($PSCmdlet.ShouldProcess($change.Path, "Link to $($change.Source)")) {
        [System.IO.Directory]::CreateDirectory($change.Folder) | Out-Null
        New-Item -ItemType Junction -Path $change.Path -Target $change.Source | Out-Null
        Write-Output "Linked $($change.Path)"
    }
}
