<#
.SYNOPSIS
  Uninstall Claude 节奏 (claude-rhythm) from Antigravity's global plugins directory on Windows.
#>
$ErrorActionPreference = "Stop"
$TargetDir = Join-Path $env:USERPROFILE ".gemini\config\plugins\claude-rhythm"

if (Test-Path $TargetDir) {
  Remove-Item -Recurse -Force $TargetDir
  Write-Host "Removed $TargetDir"
} else {
  Write-Host "Plugin not found at $TargetDir"
}
