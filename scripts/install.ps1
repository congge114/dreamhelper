# DreamHelper 1-Step Local Installer (Windows PowerShell)
# Usage:
#   powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1
#   powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1 -All
#   powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1 -Project "C:\path\to\project"
#   powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1 -DryRun

param(
    [switch]$All,
    [switch]$DryRun,
    [string]$Project = ""
)

$ErrorActionPreference = "Stop"

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$RepoRoot  = Split-Path -Parent $ScriptDir
$SrcSkill  = Join-Path (Join-Path $RepoRoot "skills") "dreamhelper"
$SkillMd   = Join-Path $SrcSkill "SKILL.md"

if (-not (Test-Path -LiteralPath $SkillMd)) {
    Write-Error "Could not find skills\dreamhelper\SKILL.md at: $SrcSkill"
    exit 1
}

function Install-ToSkillsRoot {
    param(
        [string]$SkillsRoot,
        [string]$Label
    )
    $Dest = Join-Path $SkillsRoot "dreamhelper"
    if (-not ($Dest -match "[\\/]skills[\\/]dreamhelper$")) {
        Write-Error "Safety abort: unexpected destination $Dest"
        exit 1
    }
    if ($DryRun) {
        Write-Host "  [dry-run] Would install -> $Dest ($Label)"
        return
    }
    New-Item -ItemType Directory -Force -Path $SkillsRoot | Out-Null
    if (Test-Path -LiteralPath $Dest) {
        Remove-Item -LiteralPath $Dest -Recurse -Force
    }
    Copy-Item -LiteralPath $SrcSkill -Destination $Dest -Recurse -Force
    Write-Host "  [OK] Installed -> $Dest ($Label)"
}

Write-Host "Installing DreamHelper..."

if ($Project -ne "") {
    if (-not (Test-Path -LiteralPath $Project)) {
        Write-Error "Project directory does not exist: $Project"
        exit 1
    }
    $TargetProject = (Resolve-Path -LiteralPath $Project).Path
    Install-ToSkillsRoot (Join-Path (Join-Path $TargetProject ".agents") "skills") "Project universal (.agents)"
    if ($All -or (Test-Path -LiteralPath (Join-Path $TargetProject ".claude"))) {
        Install-ToSkillsRoot (Join-Path (Join-Path $TargetProject ".claude") "skills") "Project Claude Code"
    }
} else {
    $UserHome = $HOME
    Install-ToSkillsRoot (Join-Path (Join-Path $UserHome ".agents") "skills") "Universal Agent Skills standard"

    $Targets = @(
        @{ Probe = (Join-Path $UserHome ".codex");                          Skills = (Join-Path (Join-Path $UserHome ".codex") "skills");                          Label = "OpenAI Codex" },
        @{ Probe = (Join-Path $UserHome ".claude");                         Skills = (Join-Path (Join-Path $UserHome ".claude") "skills");                         Label = "Claude Code" },
        @{ Probe = (Join-Path (Join-Path $UserHome ".gemini") "config");    Skills = (Join-Path (Join-Path (Join-Path $UserHome ".gemini") "config") "skills");    Label = "Antigravity" },
        @{ Probe = (Join-Path $UserHome ".cursor");                         Skills = (Join-Path (Join-Path $UserHome ".cursor") "skills");                         Label = "Cursor" },
        @{ Probe = (Join-Path $UserHome ".gemini");                         Skills = (Join-Path (Join-Path $UserHome ".gemini") "skills");                         Label = "Gemini CLI" }
    )

    foreach ($T in $Targets) {
        if ($All -or (Test-Path -LiteralPath $T.Probe)) {
            Install-ToSkillsRoot $T.Skills $T.Label
        }
    }
}

Write-Host ""
Write-Host "Done! Open your AI coding tool and talk naturally (or mention dreamhelper, /dreamhelper, or `$dreamhelper)."
