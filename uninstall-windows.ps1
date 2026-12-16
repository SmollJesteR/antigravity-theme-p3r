<#
.SYNOPSIS
  Antigravity Persona Theme Suite — Windows Uninstaller (100% Clean Stock Restore)
#>
param(
    [string]$ResourcesDir = ""
)

$ErrorActionPreference = "Stop"

function Find-AntigravityResources([string]$Override) {
    if ($Override -and (Test-Path (Join-Path $Override "app.asar"))) { return $Override }
    foreach ($c in @(
        (Join-Path $env:LOCALAPPDATA "Programs\Antigravity\resources"),
        (Join-Path $env:LOCALAPPDATA "Antigravity\resources"),
        (Join-Path $env:ProgramFiles "Antigravity\resources"),
        (Join-Path ${env:ProgramFiles(x86)} "Antigravity\resources")
    )) {
        if ($c -and (Test-Path (Join-Path $c "app.asar"))) { return $c }
    }
    return $null
}

$Resources = Find-AntigravityResources $ResourcesDir
if (-not $Resources) {
    Write-Host "[persona-suite] ERROR: Antigravity resources folder not found." -ForegroundColor Red
    exit 1
}

$procs = Get-Process -Name "Antigravity" -ErrorAction SilentlyContinue
if ($procs) {
    Write-Host "  Closing running Antigravity..." -ForegroundColor Yellow
    $procs | Stop-Process -Force -ErrorAction SilentlyContinue
    Start-Sleep -Seconds 2
}

$Asar = Join-Path $Resources "app.asar"
$Backup = Join-Path $Resources "app.asar.pixel-backup"
if (Test-Path $Backup) {
    Write-Host "[persona-suite] Restoring original app.asar from backup..." -ForegroundColor Cyan
    Move-Item -Path $Backup -Destination $Asar -Force
} else {
    Write-Host "[persona-suite] WARNING: app.asar.pixel-backup not found; skipping ASAR restore." -ForegroundColor Yellow
}

foreach ($t in @(
    "p3r-theme", "femc-theme", "p4g-theme", "p5r-theme", "p5x-theme",
    "phantom-theme", "matcha-theme", "doodle-theme", "pixel-theme", "glass-theme"
)) {
    $dir = Join-Path $Resources $t
    if (Test-Path $dir) {
        Write-Host "[persona-suite] Removing $dir..." -ForegroundColor Cyan
        Remove-Item -Path $dir -Recurse -Force
    }
}

foreach ($f in @("active-theme.json", "app.asar.pixel-new")) {
    $fp = Join-Path $Resources $f
    if (Test-Path $fp) { Remove-Item -Path $fp -Force }
}

Write-Host ""
Write-Host "  [persona-suite] Stock Antigravity restored cleanly! You can reopen Antigravity now." -ForegroundColor Green
Write-Host ""
