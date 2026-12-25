<#
.SYNOPSIS
  1-Click Windows Installer for the 13 Global Antigravity Agent Skills Bundle.
.DESCRIPTION
  Copies all 13 packaged skills into:
    - $env:USERPROFILE\.gemini\config\skills\       (Official Antigravity global discovery directory)
    - $env:USERPROFILE\.gemini\antigravity\skills\  (Local Antigravity mirror)
  Optionally pass -WorkspacePath "C:\path\to\project" to also install into <project>\.agents\skills\.
#>
param(
    [string]$WorkspacePath = "",
    [switch]$EnableAlwaysOnRule
)

$ErrorActionPreference = "Stop"
$BundleDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$SourceSkills = Join-Path $BundleDir "skills"

if (-not (Test-Path $SourceSkills)) {
    Write-Error "Could not find 'skills' folder next to install-windows.ps1 ($SourceSkills)."
    exit 1
}

$Targets = @(
    (Join-Path $env:USERPROFILE ".gemini\config\skills"),
    (Join-Path $env:USERPROFILE ".gemini\antigravity\skills")
)

if ($WorkspacePath -ne "") {
    $ResolvedWs = Resolve-Path $WorkspacePath
    $Targets += (Join-Path $ResolvedWs ".agents\skills")
}

$SkillFolders = Get-ChildItem -Path $SourceSkills -Directory

foreach ($Target in $Targets) {
    New-Item -ItemType Directory -Force -Path $Target | Out-Null
    Write-Host "`n[+] Installing $($SkillFolders.Count) skills into: $Target" -ForegroundColor Cyan
    foreach ($Skill in $SkillFolders) {
        $Dest = Join-Path $Target $Skill.Name
        if (Test-Path $Dest) {
            Remove-Item -Recurse -Force $Dest
        }
        Copy-Item -Recurse -Force -Path $Skill.FullName -Destination $Dest
        Write-Host "    Installed: $($Skill.Name)" -ForegroundColor Green
    }
}

if ($EnableAlwaysOnRule) {
    $GeminiMd = Join-Path $env:USERPROFILE ".gemini\config\GEMINI.md"
    $Marker = "<!-- project-skills-council-rule -->"
    $Existing = if (Test-Path $GeminiMd) { Get-Content $GeminiMd -Raw } else { "" }
    if ($Existing -notmatch [regex]::Escape($Marker)) {
        $RuleBlock = @"

$Marker
## Global Skills Council Policy
At the start of any new project, UI/UX task, website audit, marketing/CRO/SEO/AEO task, automation workflow, 3D experience, or architecture task, proactively consult `project-skills-council` and activate the matching installed global skills.
<!-- /project-skills-council-rule -->
"@
        Add-Content -Path $GeminiMd -Value $RuleBlock -Encoding UTF8
        Write-Host "`n[+] Added always-on Project Skills Council policy to $GeminiMd" -ForegroundColor Cyan
    }
}

Write-Host "`n============================================================" -ForegroundColor Yellow
Write-Host " SUCCESS! All 13 Antigravity skills are installed globally." -ForegroundColor Green
Write-Host "============================================================" -ForegroundColor Yellow
Write-Host " - Restart or open a new conversation in Google Antigravity."
Write-Host " - Type /project-skills-council or any /<skill-name> to invoke directly."
Write-Host " - Optional MCP servers (n8n-mcp, mempalace): see mcp_config.example.json & README.md."
