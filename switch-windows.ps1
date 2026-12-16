<#
.SYNOPSIS
  Antigravity Persona Theme Suite — Windows Instant Theme Switcher
#>
param(
    [string]$Theme = "",
    [string]$ResourcesDir = ""
)

$ErrorActionPreference = "Stop"

function Write-Utf8NoBom([string]$Path, [string]$Content) {
    $enc = New-Object System.Text.UTF8Encoding($false)
    [System.IO.File]::WriteAllText($Path, $Content, $enc)
}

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
    Write-Host "[persona-suite] ERROR: Antigravity resources folder not found. Run Install-Windows.bat first." -ForegroundColor Red
    exit 1
}

if (-not $Theme) {
    Write-Host ""
    Write-Host "  ===================================================================" -ForegroundColor Cyan
    Write-Host "             Antigravity Persona Theme Switcher (Windows)" -ForegroundColor White
    Write-Host "  ===================================================================" -ForegroundColor Cyan
    Write-Host "   [1] p3r      - Persona 3 Reload (Dark Hour Navy / Electric Cyan)" -ForegroundColor Cyan
    Write-Host "   [2] femc     - Persona 3 Portable (FeMC) (Kotone Shiomi / Sakura Pink)" -ForegroundColor Magenta
    Write-Host "   [3] p4g      - Persona 4 Golden / Revival (Midnight Channel)" -ForegroundColor Yellow
    Write-Host "   [4] p5r      - Persona 5 Royal (Punk Zine Crimson / Royal Gold)" -ForegroundColor Red
    Write-Host "   [5] p5x      - Persona 5: The Phantom X (Phantom OS / Aqua)" -ForegroundColor DarkRed
    Write-Host "   [6] phantom  - Phantom Gravity (P5 Pixel Pop-Art)" -ForegroundColor Gray
    Write-Host "   [7] matcha   - Japanese Matcha Diary" -ForegroundColor Green
    Write-Host "   [8] doodle   - Comic Manga Line Art" -ForegroundColor Gray
    Write-Host "   [9] pixel    - 8-Bit Retro Pixel" -ForegroundColor Gray
    Write-Host "   [10] glass   - Liquid Glass [Demo]" -ForegroundColor Gray
    Write-Host "  ===================================================================" -ForegroundColor Cyan
    $choice = Read-Host "  Choose [1-10 or name] (default 1)"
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
    { $_ -in "p3r","persona3","reload","sees" } { $ThemeName = "p3r-theme";     $ThemeTitle = "PERSONA 3 RELOAD" }
    { $_ -in "femc","p3rfemc","p3r-femc","kotone","p3p" } { $ThemeName = "femc-theme"; $ThemeTitle = "PERSONA 3 PORTABLE (FeMC) (Kotone)" }
    { $_ -in "p4g","persona4","golden","revival","inaba" } { $ThemeName = "p4g-theme"; $ThemeTitle = "PERSONA 4 GOLDEN / REVIVAL" }
    { $_ -in "p5r","persona5","royal" }         { $ThemeName = "p5r-theme";     $ThemeTitle = "PERSONA 5 ROYAL" }
    { $_ -in "p5x","phantomx","wonder" }        { $ThemeName = "p5x-theme";     $ThemeTitle = "PERSONA 5: THE PHANTOM X" }
    { $_ -in "phantom","p5" }                   { $ThemeName = "phantom-theme"; $ThemeTitle = "PHANTOM GRAVITY" }
    "matcha"                                    { $ThemeName = "matcha-theme";  $ThemeTitle = "MATCHA GRAVITY" }
    "doodle"                                    { $ThemeName = "doodle-theme";  $ThemeTitle = "DOODLE GRAVITY" }
    "pixel"                                     { $ThemeName = "pixel-theme";   $ThemeTitle = "PIXEL GRAVITY" }
    "glass"                                     { $ThemeName = "glass-theme";   $ThemeTitle = "LIQUID GRAVITY" }
    default {
        Write-Host "[persona-suite] Unknown theme '$Theme'." -ForegroundColor Red
        exit 1
    }
}

if (-not (Test-Path (Join-Path $Resources $ThemeName))) {
    Write-Host "[persona-suite] Theme '$ThemeName' not installed yet. Run Install-Windows.bat first." -ForegroundColor Red
    exit 1
}

Write-Utf8NoBom (Join-Path $Resources "active-theme.json") ("{`"theme`": `"$ThemeName`"}`n")
Write-Host ""
Write-Host "  [persona-suite] Switched active theme to: $ThemeTitle" -ForegroundColor Green
Write-Host "  Press Ctrl + R inside Antigravity to apply immediately (or restart for the new splash screen)." -ForegroundColor White
Write-Host "  Tip: You can also press Alt + T inside Antigravity anytime to switch themes with 1 click!" -ForegroundColor Cyan
Write-Host ""
