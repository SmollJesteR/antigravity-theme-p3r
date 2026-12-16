<#
.SYNOPSIS
  Antigravity Persona Theme Suite — Windows Installer (Antigravity 2.x / 44.9.1+)
.DESCRIPTION
  Zero-dependency pure-Node ASAR patcher for Windows.
  Supports: p3r, femc, p4g, p5r, p5x, phantom, matcha, doodle, pixel, glass.
  Writes UTF-8 (no BOM) active-theme.json so Electron/Node JSON.parse always succeeds.
#>
param(
    [string]$Theme = "",
    [string]$ResourcesDir = ""
)

$ErrorActionPreference = "Stop"
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path

function Write-Step([string]$Msg) {
    Write-Host "[persona-suite] $Msg" -ForegroundColor Cyan
}

function Write-Fail([string]$Msg) {
    Write-Host ""
    Write-Host "[persona-suite] ERROR: $Msg" -ForegroundColor Red
    Write-Host ""
    exit 1
}

function Write-Utf8NoBom([string]$Path, [string]$Content) {
    $enc = New-Object System.Text.UTF8Encoding($false)
    [System.IO.File]::WriteAllText($Path, $Content, $enc)
}

function Find-AntigravityResources([string]$Override) {
    if ($Override -and (Test-Path (Join-Path $Override "app.asar"))) {
        return $Override
    }
    $candidates = @(
        (Join-Path $env:LOCALAPPDATA "Programs\Antigravity\resources"),
        (Join-Path $env:LOCALAPPDATA "Antigravity\resources"),
        (Join-Path $env:ProgramFiles "Antigravity\resources"),
        (Join-Path ${env:ProgramFiles(x86)} "Antigravity\resources")
    )
    foreach ($c in $candidates) {
        if ($c -and (Test-Path (Join-Path $c "app.asar"))) {
            return $c
        }
    }
    return $null
}

Write-Host ""
Write-Host "  ===================================================================" -ForegroundColor Cyan
Write-Host "       ANTIGRAVITY PERSONA THEME SUITE — WINDOWS INSTALLER" -ForegroundColor White
Write-Host "  ===================================================================" -ForegroundColor Cyan
Write-Host ""

# 1. Verify Node.js is available
$nodeCmd = Get-Command node -ErrorAction SilentlyContinue
if (-not $nodeCmd) {
    Write-Host "  Node.js was not found on your computer." -ForegroundColor Yellow
    Write-Host "  How to fix (takes 1 minute):" -ForegroundColor White
    Write-Host "    1. Download Node.js (LTS) from: https://nodejs.org" -ForegroundColor Gray
    Write-Host "    2. Run the installer (click Next -> Next -> Finish)" -ForegroundColor Gray
    Write-Host "    3. Double-click Install-Windows.bat again!" -ForegroundColor Gray
    Write-Fail "Node.js 18+ is required to patch app.asar."
}

# 2. Locate Antigravity resources folder
$Resources = Find-AntigravityResources $ResourcesDir
if (-not $Resources) {
    Write-Host "  Could not auto-detect Antigravity's 'resources' folder." -ForegroundColor Yellow
    Write-Host "  Example path: C:\Users\YourName\AppData\Local\Programs\Antigravity\resources" -ForegroundColor Gray
    $manual = Read-Host "  Paste the path to Antigravity's resources folder (or press Enter to cancel)"
    $manual = $manual.Trim().Trim('"')
    if ($manual -and (Test-Path (Join-Path $manual "app.asar"))) {
        $Resources = $manual
    } else {
        Write-Fail "app.asar not found. Make sure Google Antigravity is installed."
    }
}
Write-Step "Found Antigravity resources: $Resources"

# 3. Interactive theme menu if no -Theme passed
if (-not $Theme) {
    Write-Host ""
    Write-Host "  Choose your starting theme (you can switch anytime with Alt+T inside Antigravity!):" -ForegroundColor White
    Write-Host ""
    Write-Host "   [1] p3r      - Persona 3 Reload (Dark Hour Navy / Electric Cyan)" -ForegroundColor Cyan
    Write-Host "   [2] femc     - Persona 3 Portable (FeMC) (Kotone Shiomi / Sakura Pink)" -ForegroundColor Magenta
    Write-Host "   [3] p4g      - Persona 4 Golden / Revival (Midnight Channel / Yellow)" -ForegroundColor Yellow
    Write-Host "   [4] p5r      - Persona 5 Royal (Punk Zine Crimson / Royal Gold)" -ForegroundColor Red
    Write-Host "   [5] p5x      - Persona 5: The Phantom X (Phantom OS / Velvet Aqua)" -ForegroundColor DarkRed
    Write-Host "   [6] phantom  - Phantom Gravity (P5 Pixel Pop-Art)" -ForegroundColor Gray
    Write-Host "   [7] matcha   - Japanese Matcha Diary" -ForegroundColor Green
    Write-Host "   [8] doodle   - Comic Manga Line Art" -ForegroundColor Gray
    Write-Host "   [9] pixel    - 8-Bit Retro Pixel" -ForegroundColor Gray
    Write-Host "   [10] glass   - Liquid Glass [Demo]" -ForegroundColor Gray
    Write-Host ""
    $choice = Read-Host "  Enter number [1-10] (default 1)"
    if (-not $choice) { $choice = "1" }
    switch ($choice.Trim()) {
        "1"  { $Theme = "p3r" }
        "2"  { $Theme = "femc" }
        "3"  { $Theme = "p4g" }
        "4"  { $Theme = "p5r" }
        "5"  { $Theme = "p5x" }
        "6"  { $Theme = "phantom" }
        "7"  { $Theme = "matcha" }
        "8"  { $Theme = "doodle" }
        "9"  { $Theme = "pixel" }
        "10" { $Theme = "glass" }
        default { $Theme = $choice.Trim() }
    }
}

$key = $Theme.ToLower() -replace "-theme$", ""
switch ($key) {
    { $_ -in "p3r","persona3","reload","sees" } { $ThemeName = "p3r-theme";     $ThemeTitle = "PERSONA 3 RELOAD (S.E.E.S. / Dark Hour)" }
    { $_ -in "femc","p3rfemc","p3r-femc","kotone","p3p" } { $ThemeName = "femc-theme"; $ThemeTitle = "PERSONA 3 PORTABLE (FeMC) (Kotone Shiomi)" }
    { $_ -in "p4g","persona4","golden","revival","inaba" } { $ThemeName = "p4g-theme"; $ThemeTitle = "PERSONA 4 GOLDEN / REVIVAL (Midnight Channel)" }
    { $_ -in "p5r","persona5","royal" }         { $ThemeName = "p5r-theme";     $ThemeTitle = "PERSONA 5 ROYAL (Showtime / Punk Zine)" }
    { $_ -in "p5x","phantomx","wonder" }        { $ThemeName = "p5x-theme";     $ThemeTitle = "PERSONA 5: THE PHANTOM X (Velvet Subway)" }
    { $_ -in "phantom","p5" }                   { $ThemeName = "phantom-theme"; $ThemeTitle = "PHANTOM GRAVITY (P5 Pixel Pop-Art)" }
    "matcha"                                    { $ThemeName = "matcha-theme";  $ThemeTitle = "MATCHA GRAVITY" }
    "doodle"                                    { $ThemeName = "doodle-theme";  $ThemeTitle = "DOODLE GRAVITY" }
    "pixel"                                     { $ThemeName = "pixel-theme";   $ThemeTitle = "PIXEL GRAVITY" }
    "glass"                                     { $ThemeName = "glass-theme";   $ThemeTitle = "LIQUID GRAVITY" }
    default { Write-Fail "Unknown theme '$Theme'. Valid: p3r, femc, p4g, p5r, p5x, phantom, matcha, doodle, pixel, glass" }
}

# 4. Close running Antigravity so app.asar is not locked by Windows
$procs = Get-Process -Name "Antigravity" -ErrorAction SilentlyContinue
if ($procs) {
    Write-Host ""
    Write-Host "  Antigravity is currently running (Windows locks app.asar while open)." -ForegroundColor Yellow
    $ans = Read-Host "  Close Antigravity now so we can install? [Y/n]"
    if (-not $ans -or $ans.Trim().ToLower() -eq "y") {
        Write-Step "Closing Antigravity..."
        $procs | Stop-Process -Force -ErrorAction SilentlyContinue
        Start-Sleep -Seconds 2
    } else {
        Write-Fail "Please quit Antigravity completely (including system tray) and run again."
    }
}

# 5. Verify write access to resources folder
$probeFile = Join-Path $Resources ".px-write-test"
try {
    Write-Utf8NoBom $probeFile "ok"
    Remove-Item $probeFile -Force -ErrorAction SilentlyContinue
} catch {
    Write-Host "  No write permission to: $Resources" -ForegroundColor Yellow
    Write-Host "  Right-click Install-Windows.bat and choose 'Run as administrator'." -ForegroundColor White
    Write-Fail "Administrator privileges required for this install folder."
}

# 6. Backup original app.asar once
$Asar = Join-Path $Resources "app.asar"
$Backup = Join-Path $Resources "app.asar.pixel-backup"
$NewAsar = Join-Path $Resources "app.asar.pixel-new"
$Patcher = Join-Path $ScriptDir "patch\patchAsar.js"
$Injector = Join-Path $ScriptDir "patch\pixelTheme.js"

if (-not (Test-Path $Backup)) {
    Write-Step "Backing up original app.asar -> app.asar.pixel-backup..."
    Copy-Item -Path $Asar -Destination $Backup -Force
}

# 7. Patch app.asar in-place with zero-dependency Node patcher
Write-Step "Patching app.asar (preserving app.asar.unpacked & SHA-256 integrity)..."
if (Test-Path $NewAsar) { Remove-Item $NewAsar -Force }
& node $Patcher $Asar $NewAsar $Injector
if ($LASTEXITCODE -ne 0 -or -not (Test-Path $NewAsar)) {
    Write-Fail "ASAR patcher failed. Your original app.asar is untouched."
}
Move-Item -Path $NewAsar -Destination $Asar -Force

# 8. Deploy all theme folders (preserving existing user media files if present)
$AllThemes = @(
    "p3r-theme", "femc-theme", "p4g-theme", "p5r-theme", "p5x-theme",
    "phantom-theme", "matcha-theme", "doodle-theme", "pixel-theme", "glass-theme"
)
foreach ($t in $AllThemes) {
    $src = Join-Path $ScriptDir $t
    if (Test-Path $src) {
        $dst = Join-Path $Resources $t
        Write-Step "Deploying $t -> $dst"
        if (-not (Test-Path $dst)) {
            New-Item -ItemType Directory -Path $dst -Force | Out-Null
        }
        Copy-Item -Path (Join-Path $src "*") -Destination $dst -Recurse -Force
    }
}

# 9. Write active-theme.json (UTF-8 without BOM)
$ActiveConfig = Join-Path $Resources "active-theme.json"
Write-Utf8NoBom $ActiveConfig ("{`"theme`": `"$ThemeName`"}`n")

Write-Host ""
Write-Host "  +-----------------------------------------------------------------+" -ForegroundColor Green
Write-Host "  |  INSTALLED: $ThemeTitle" -ForegroundColor White
Write-Host "  |                                                                 |" -ForegroundColor Green
Write-Host "  |  Next step: Open Google Antigravity!                            |" -ForegroundColor Green
Write-Host "  |  Switch theme anytime INSIDE Antigravity:                       |" -ForegroundColor Cyan
Write-Host "  |    - Click the 'Themes' button (bottom-left) OR press Alt + T   |" -ForegroundColor White
Write-Host "  |    - Or double-click Switch-Theme-Windows.bat                   |" -ForegroundColor White
Write-Host "  |  Restore stock Antigravity:                                     |" -ForegroundColor Yellow
Write-Host "  |    - Double-click Uninstall-Windows.bat                         |" -ForegroundColor White
Write-Host "  +-----------------------------------------------------------------+" -ForegroundColor Green
Write-Host ""
