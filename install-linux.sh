#!/usr/bin/env bash
# ============================================================================
# ANTIGRAVITY THEME installer for Linux (Antigravity 2.x / 44.9.1+)
# Default theme: p3r (Persona 3 Reload — S.E.E.S. / Dark Hour)
# - Zero npm/npx dependencies: uses pure-Node patch/patchAsar.js
# - Preserves all app.asar.unpacked native binaries & SHA256 integrity blocks
# - Safe atomic swap (app.asar.pixel-new -> app.asar) + automatic backup
# ============================================================================

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

CYAN='\033[0;36m'
BLUE='\033[0;34m'
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
MAGENTA='\033[0;35m'
WHITE='\033[1;37m'
NC='\033[0m'

write_step() { echo -e "${CYAN}[p3r-theme] $1${NC}"; }
fail() { echo -e "${RED}[p3r-theme] ERROR: $1${NC}" >&2; exit 1; }

THEME="p3r"
RESOURCES="/opt/Antigravity/resources"
KILL_RUNNING=0

while [[ $# -gt 0 ]]; do
  case "$1" in
    -t|--theme)
      THEME="$2"
      shift 2
      ;;
    -r|--resources)
      RESOURCES="$2"
      shift 2
      ;;
    -k|--kill)
      KILL_RUNNING=1
      shift
      ;;
    -h|--help)
      echo "Usage: sudo ./install-linux.sh [options]"
      echo ""
      echo "Options:"
      echo "  -t, --theme <name>      Theme: p3r (default), femc, p4g, p5r, p5x, phantom, matcha, doodle, pixel, glass"
      echo "  -r, --resources <path>  Path to Antigravity resources dir (default: /opt/Antigravity/resources)"
      echo "  -k, --kill              Terminate running Antigravity before patching"
      echo "  -h, --help              Show help"
      exit 0
      ;;
    *)
      THEME="$1"
      shift
      ;;
  esac
done

THEME_LOWER="$(echo "$THEME" | tr '[:upper:]' '[:lower:]')"
case "${THEME_LOWER%-theme}" in
  p3r|persona3|reload|sees)
    THEME_NAME="p3r-theme"
    THEME_TITLE="PERSONA 3 RELOAD (S.E.E.S. / Dark Hour)"
    THEME_COLOR="${CYAN}"
    ;;
  femc|p3rfemc|p3r-femc|kotone|p3p)
    THEME_NAME="femc-theme"
    THEME_TITLE="PERSONA 3 PORTABLE (FeMC) (Kotone Shiomi)"
    THEME_COLOR="${MAGENTA}"
    ;;
  p4g|persona4|golden|inaba)
    THEME_NAME="p4g-theme"
    THEME_TITLE="PERSONA 4 GOLDEN (Midnight Channel / Inaba)"
    THEME_COLOR="${YELLOW}"
    ;;
  p5r|persona5|royal)
    THEME_NAME="p5r-theme"
    THEME_TITLE="PERSONA 5 ROYAL (Phantom Thieves / Royal)"
    THEME_COLOR="${RED}"
    ;;
  p5x|phantomx|wonder)
    THEME_NAME="p5x-theme"
    THEME_TITLE="PERSONA 5: THE PHANTOM X (Desire / Metro)"
    THEME_COLOR="${MAGENTA}"
    ;;
  phantom|p5)
    THEME_NAME="phantom-theme"
    THEME_TITLE="PHANTOM GRAVITY (Persona 5 Pixel Pop-Art)"
    THEME_COLOR="${RED}"
    ;;
  matcha)
    THEME_NAME="matcha-theme"
    THEME_TITLE="MATCHA GRAVITY (Japanese Matcha Diary)"
    THEME_COLOR="${GREEN}"
    ;;
  doodle)
    THEME_NAME="doodle-theme"
    THEME_TITLE="DOODLE GRAVITY (Manga Line Art)"
    THEME_COLOR="${MAGENTA}"
    ;;
  pixel)
    THEME_NAME="pixel-theme"
    THEME_TITLE="PIXEL GRAVITY (8-Bit Retro)"
    THEME_COLOR="${YELLOW}"
    ;;
  glass)
    THEME_NAME="glass-theme"
    THEME_TITLE="LIQUID GRAVITY (Liquid Glass Demo)"
    THEME_COLOR="${BLUE}"
    ;;
  *)
    fail "Unknown theme '$THEME'. Valid: p3r, femc, p4g, p5r, p5x, phantom, matcha, doodle, pixel, glass"
    ;;
esac

ASAR="$RESOURCES/app.asar"
BACKUP="$RESOURCES/app.asar.pixel-backup"
INJECTOR="$SCRIPT_DIR/patch/pixelTheme.js"
PATCHER="$SCRIPT_DIR/patch/patchAsar.js"

[[ -f "$ASAR" ]] || fail "app.asar not found at $ASAR"
[[ -f "$INJECTOR" ]] || fail "patch/pixelTheme.js not found"
[[ -f "$PATCHER" ]] || fail "patch/patchAsar.js not found"
command -v node >/dev/null 2>&1 || fail "Node.js is required in PATH"

if [[ ! -w "$RESOURCES" ]]; then
  fail "No write permission to $RESOURCES. Please run with sudo: sudo $0 -t ${THEME_LOWER%-theme}"
fi

if [[ "$KILL_RUNNING" -eq 1 ]]; then
  write_step "Stopping running Antigravity processes..."
  pkill -f "/opt/Antigravity/antigravity" 2>/dev/null || true
  sleep 2
fi

if [[ ! -f "$BACKUP" ]]; then
  write_step "Backing up original app.asar -> app.asar.pixel-backup..."
  cp -p "$ASAR" "$BACKUP"
fi

write_step "Patching app.asar in-place (preserving app.asar.unpacked & SHA256 integrity)..."
NEW_ASAR="$RESOURCES/app.asar.pixel-new"
rm -f "$NEW_ASAR"
node "$PATCHER" "$ASAR" "$NEW_ASAR" "$INJECTOR"
[[ -f "$NEW_ASAR" ]] || fail "Patched ASAR was not generated."
chmod 644 "$NEW_ASAR"
mv -f "$NEW_ASAR" "$ASAR"

ALL_THEMES=('p3r-theme' 'femc-theme' 'p4g-theme' 'p5r-theme' 'p5x-theme' 'phantom-theme' 'matcha-theme' 'doodle-theme' 'pixel-theme' 'glass-theme')
for t in "${ALL_THEMES[@]}"; do
  src="$SCRIPT_DIR/$t"
  if [[ -d "$src" ]]; then
    write_step "Deploying $t -> $RESOURCES/$t"
    dst="$RESOURCES/$t"
    rm -rf "$dst"
    cp -R "$src" "$dst"
    chmod -R a+rX "$dst"
  fi
done

ACTIVE_CONFIG="$RESOURCES/active-theme.json"
echo "{\"theme\": \"$THEME_NAME\"}" > "$ACTIVE_CONFIG"
# Allow current user to switch themes without sudo later if SUDO_USER or PKEXEC_UID is set
TARGET_USER="${SUDO_USER:-}"
if [[ -z "$TARGET_USER" ]] && [[ -n "${PKEXEC_UID:-}" ]]; then
  TARGET_USER="$(id -nu "$PKEXEC_UID" 2>/dev/null || true)"
fi
if [[ -n "$TARGET_USER" ]]; then
  chown "$TARGET_USER":"$TARGET_USER" "$ACTIVE_CONFIG" 2>/dev/null || true
  chmod 664 "$ACTIVE_CONFIG"
else
  chmod 644 "$ACTIVE_CONFIG"
fi

echo ""
echo -e "${CYAN}  +---------------------------------------------------------------+${NC}"
echo -e "${CYAN}  |${NC}  ${THEME_COLOR}${THEME_TITLE} installed!${NC}"
echo -e "${CYAN}  |${NC}  ${WHITE}Restart Antigravity completely to activate the theme.${NC}"
echo -e "${CYAN}  |                                                               |${NC}"
echo -e "${CYAN}  |${NC}  Switch anytime: ${WHITE}./switch-linux.sh p3r | phantom | glass${NC}"
echo -e "${CYAN}  |${NC}  Restore stock:  ${WHITE}sudo ./uninstall-linux.sh${NC}"
echo -e "${CYAN}  +---------------------------------------------------------------+${NC}"
echo ""
