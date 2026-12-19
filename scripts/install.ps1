<#
.SYNOPSIS
Install portable skills from ./skills into Claude Code, Codex, Gemini CLI, and Antigravity.

.EXAMPLE
.\scripts\install.ps1
.\scripts\install.ps1 -Tool claude
.\scripts\install.ps1 -Project C:\path\to\repo
.\scripts\install.ps1 -DryRun
#>
[CmdletBinding()]
param(
    [ValidateSet("all", "claude", "codex", "gemini", "antigravity")]
    [string]$Tool = "all",

    [string]$Project = "",

    [switch]$DryRun
)

$ErrorActionPreference = "Stop"

$repoRoot = Split-Path -Parent $PSScriptRoot
$skillsSrc = Join-Path $repoRoot "skills"

if (-not (Test-Path $skillsSrc)) {
    throw "Skills directory not found: $skillsSrc"
}

$skillDirs = Get-ChildItem -Path $skillsSrc -Directory | Where-Object {
    Test-Path (Join-Path $_.FullName "SKILL.md")
} | Sort-Object Name

if ($skillDirs.Count -eq 0) {
    throw "No skills containing SKILL.md found in $skillsSrc"
}

$targets = [System.Collections.Generic.List[string]]::new()

if ($Project) {
    $resolvedProject = (Resolve-Path $Project).Path
    switch ($Tool) {
        "claude" { $targets.Add((Join-Path $resolvedProject ".claude\skills")) }
        "codex" { $targets.Add((Join-Path $resolvedProject ".agents\skills")) }
        "gemini" { $targets.Add((Join-Path $resolvedProject ".agents\skills")) }
        "antigravity" { $targets.Add((Join-Path $resolvedProject ".agents\skills")) }
        "all" {
            $targets.Add((Join-Path $resolvedProject ".claude\skills"))
            $targets.Add((Join-Path $resolvedProject ".agents\skills"))
        }
    }
} else {
    $homeDir = $env:USERPROFILE
    switch ($Tool) {
        "claude" { $targets.Add((Join-Path $homeDir ".claude\skills")) }
        "codex" { $targets.Add((Join-Path $homeDir ".codex\skills")) }
        "gemini" { $targets.Add((Join-Path $homeDir ".gemini\skills")) }
        "antigravity" { $targets.Add((Join-Path $homeDir ".gemini\config\skills")) }
        "all" {
            $targets.Add((Join-Path $homeDir ".claude\skills"))
            $targets.Add((Join-Path $homeDir ".codex\skills"))
            $targets.Add((Join-Path $homeDir ".gemini\skills"))
            $targets.Add((Join-Path $homeDir ".gemini\config\skills"))
        }
    }
}

foreach ($dst in $targets) {
    if ($DryRun) {
        Write-Host "[dry-run] Would copy $($skillDirs.Count) skills to $dst"
        continue
    }

    New-Item -ItemType Directory -Force -Path $dst | Out-Null
    foreach ($skill in $skillDirs) {
        $destSkill = Join-Path $dst $skill.Name
        if (Test-Path $destSkill) {
            Remove-Item -Path $destSkill -Recurse -Force
        }
        Copy-Item -Path $skill.FullName -Destination $destSkill -Recurse -Force
    }
    Write-Host "Installed $($skillDirs.Count) skills to $dst"
}
