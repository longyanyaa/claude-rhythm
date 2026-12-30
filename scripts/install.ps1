<#
.SYNOPSIS
  Install Claude 节奏 (claude-rhythm) into Antigravity's global plugins directory on Windows.
#>
$ErrorActionPreference = "Stop"

$RepoDir = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$TargetDir = Join-Path $env:USERPROFILE ".gemini\config\plugins\claude-rhythm"

if (Test-Path $TargetDir) {
  Write-Host "Removing existing installation at $TargetDir"
  Remove-Item -Recurse -Force $TargetDir
}

New-Item -ItemType Directory -Force -Path $TargetDir | Out-Null

$Exclude = @(".git", "__pycache__")
Get-ChildItem -Path $RepoDir -Force | Where-Object { $Exclude -notcontains $_.Name } | ForEach-Object {
  $dest = Join-Path $TargetDir $_.Name
  if ($_.PSIsContainer) {
    Copy-Item -Path $_.FullName -Destination $dest -Recurse -Force
  } else {
    Copy-Item -Path $_.FullName -Destination $dest -Force
  }
}

Write-Host "Installed claude-rhythm to $TargetDir"
Write-Host "Open Antigravity -> Plugins -> Claude 节奏 to confirm it is enabled."
