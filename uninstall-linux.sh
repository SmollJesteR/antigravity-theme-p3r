#!/usr/bin/env bash
# ============================================================================
# ANTIGRAVITY THEME uninstaller for Linux — restores pristine app.asar
# ============================================================================

set -euo pipefail

RESOURCES="${1:-/opt/Antigravity/resources}"
ASAR="$RESOURCES/app.asar"
BACKUP="$RESOURCES/app.asar.pixel-backup"

if [[ ! -w "$RESOURCES" ]]; then
  echo "[theme] ERROR: No write permission to $RESOURCES. Run with sudo." >&2
  exit 1
fi

if [[ -f "$BACKUP" ]]; then
  echo "[theme] Restoring original app.asar from backup..."
  mv -f "$BACKUP" "$ASAR"
else
  echo "[theme] WARNING: Backup $BACKUP not found. Skipping app.asar restore."
fi

for t in p3r-theme femc-theme p4g-theme p5r-theme p5x-theme phantom-theme matcha-theme doodle-theme pixel-theme glass-theme; do
  if [[ -d "$RESOURCES/$t" ]]; then
    echo "[theme] Removing $RESOURCES/$t..."
    rm -rf "$RESOURCES/$t"
  fi
done

rm -f "$RESOURCES/active-theme.json" "$RESOURCES/app.asar.pixel-new"
echo "[theme] Stock Antigravity restored! Restart Antigravity to apply."
