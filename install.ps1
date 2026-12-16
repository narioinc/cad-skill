<#
.SYNOPSIS
    Install cad-skill for agentic CLI tools on Windows (PowerShell 5.1+ / 7+).

.DESCRIPTION
    Copies (default, avoids CLI workspace-sandbox symlink blocks) or links
    (via -Symlink directory junction) cad-skill into the skill directories of
    supported agentic CLI tools.

.EXAMPLE
    .\install.ps1 -List
    .\install.ps1 -Antigravity
    .\install.ps1 -Antigravity -Claude -Codex
    .\install.ps1 -All
    .\install.ps1 -Workspace C:\path\to\project
    .\install.ps1 -Uninstall -Claude
#>
[CmdletBinding()]
param(
    [switch]$Antigravity,
    [switch]$Claude,
    [switch]$Codex,
    [switch]$Gemini,
    [switch]$Agents,
    [switch]$Cursor,
    [switch]$All,
    [string]$Workspace,
    [switch]$Copy,
    [switch]$Symlink,
    [switch]$Uninstall,
    [switch]$Force,
    [switch]$List,
    [switch]$Help
)

$ErrorActionPreference = "Stop"

$SkillName = "cad-skill"
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$HomeDir   = if ($env:USERPROFILE) { $env:USERPROFILE } else { $HOME }

if (-not (Test-Path (Join-Path $ScriptDir "SKILL.md"))) {
    Write-Error "SKILL.md not found in $ScriptDir"
    exit 1
}

function Show-Usage {
    @"
Install $SkillName for agentic CLI tools (Windows PowerShell).

Usage:
  .\install.ps1 [TARGETS...] [OPTIONS]

Targets:
  -Antigravity        $HomeDir\.gemini\config\skills\$SkillName
  -Claude             $HomeDir\.claude\skills\$SkillName
  -Codex              $HomeDir\.codex\skills\$SkillName
  -Gemini             $HomeDir\.gemini\skills\$SkillName
  -Agents             $HomeDir\.agents\skills\$SkillName  (universal Agent Skills dir)
  -Cursor             $HomeDir\.cursor\skills\$SkillName
  -Workspace <DIR>    <DIR>\.agents\skills\$SkillName
  -All                All global targets above

Options:
  -Copy               Copy files into target dir (default; avoids CLI sandbox blocks)
  -Symlink            Create a directory junction instead of copying
  -Uninstall          Remove installed skill from selected targets
  -Force              Overwrite an existing directory when using -Symlink
  -List               Show installation status across all global targets
  -Help               Show this help message
"@
}

function Get-TargetPath([string]$Name) {
    switch ($Name) {
        "antigravity" { return Join-Path $HomeDir ".gemini\config\skills\$SkillName" }
        "claude"      { return Join-Path $HomeDir ".claude\skills\$SkillName" }
        "codex"       { return Join-Path $HomeDir ".codex\skills\$SkillName" }
        "gemini"      { return Join-Path $HomeDir ".gemini\skills\$SkillName" }
        "agents"      { return Join-Path $HomeDir ".agents\skills\$SkillName" }
        "cursor"      { return Join-Path $HomeDir ".cursor\skills\$SkillName" }
        "workspace"   { return Join-Path (Resolve-Path $Workspace).Path ".agents\skills\$SkillName" }
        default       { throw "Unknown target: $Name" }
    }
}

function Test-IsReparsePoint([string]$Path) {
    if (-not (Test-Path -LiteralPath $Path)) { return $false }
    $item = Get-Item -LiteralPath $Path -Force
    return [bool]($item.Attributes -band [IO.FileAttributes]::ReparsePoint)
}

function Show-Status {
    Write-Host ("{0,-14} {1,-14} {2}" -f "AGENT", "STATUS", "PATH")
    Write-Host ("{0,-14} {1,-14} {2}" -f "-----", "------", "----")
    foreach ($name in @("antigravity", "claude", "codex", "gemini", "agents", "cursor")) {
        $p = Get-TargetPath $name
        if (Test-IsReparsePoint $p) {
            $target = (Get-Item -LiteralPath $p -Force).Target
            Write-Host ("{0,-14} {1,-14} {2} -> {3}" -f $name, "linked", $p, $target)
        } elseif (Test-Path -LiteralPath $p) {
            Write-Host ("{0,-14} {1,-14} {2}" -f $name, "copied", $p)
        } else {
            Write-Host ("{0,-14} {1,-14} {2}" -f $name, "not installed", $p)
        }
    }
}

function Remove-SkillPath([string]$Path) {
    if (Test-IsReparsePoint $Path) {
        # Remove junction/symlink without recursing into target contents
        [System.IO.Directory]::Delete($Path, $false)
    } elseif (Test-Path -LiteralPath $Path) {
        Remove-Item -LiteralPath $Path -Recurse -Force
    }
}

function Install-Target([string]$Name) {
    $dest   = Get-TargetPath $Name
    $parent = Split-Path -Parent $dest

    if ($Uninstall) {
        if (Test-Path -LiteralPath $dest) {
            Remove-SkillPath $dest
            Write-Host "[removed]   ${Name}: $dest"
        } else {
            Write-Host "[skipped]   ${Name}: not installed ($dest)"
        }
        return
    }

    if ($Symlink -and -not $Copy) {
        if ((Test-Path -LiteralPath $dest) -and -not (Test-IsReparsePoint $dest)) {
            if ($Force) {
                Remove-SkillPath $dest
            } else {
                Write-Warning "[skipped]   ${Name}: $dest already exists (use -Force to overwrite)"
                return
            }
        } elseif (Test-IsReparsePoint $dest) {
            Remove-SkillPath $dest
        }
        if (-not (Test-Path -LiteralPath $parent)) {
            New-Item -ItemType Directory -Path $parent -Force | Out-Null
        }
        try {
            New-Item -ItemType Junction -Path $dest -Target $ScriptDir | Out-Null
            Write-Host "[linked]    ${Name}: $dest -> $ScriptDir"
            return
        } catch {
            Write-Warning "Junction failed for ${Name} ($($_.Exception.Message)); falling back to copy."
        }
    } else {
        if (Test-Path -LiteralPath $dest) {
            Remove-SkillPath $dest
        }
        if (-not (Test-Path -LiteralPath $parent)) {
            New-Item -ItemType Directory -Path $parent -Force | Out-Null
        }
    }

    New-Item -ItemType Directory -Path $dest -Force | Out-Null
    Copy-Item -Path (Join-Path $ScriptDir "SKILL.md") -Destination $dest -Force
    Copy-Item -Path (Join-Path $ScriptDir "references") -Destination $dest -Recurse -Force
    Copy-Item -Path (Join-Path $ScriptDir "templates") -Destination $dest -Recurse -Force
    Write-Host "[copied]    ${Name}: $dest"
}

if ($Help) {
    Show-Usage
    exit 0
}

if ($List) {
    Show-Status
    exit 0
}

$Targets = @()
if ($All) {
    $Targets += @("antigravity", "claude", "codex", "gemini", "agents", "cursor")
} else {
    if ($Antigravity) { $Targets += "antigravity" }
    if ($Claude)      { $Targets += "claude" }
    if ($Codex)       { $Targets += "codex" }
    if ($Gemini)      { $Targets += "gemini" }
    if ($Agents)      { $Targets += "agents" }
    if ($Cursor)      { $Targets += "cursor" }
}
if ($PSBoundParameters.ContainsKey("Workspace")) {
    if ([string]::IsNullOrWhiteSpace($Workspace)) { $Workspace = (Get-Location).Path }
    $Targets += "workspace"
}

if ($Targets.Count -eq 0) {
    Show-Usage
    Write-Host ""
    Show-Status
    exit 0
}

foreach ($t in ($Targets | Select-Object -Unique)) {
    Install-Target $t
}
