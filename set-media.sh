#!/usr/bin/env bash
# Helper to attach separate local splash wallpaper, chat wallpaper, and auto-trimmed splash audio
# to any Persona theme (p3r | p4g | p5r | p5x) without touching GitHub assets.
#
# Usage:
#   ./set-media.sh <p3r|p4g|p5r|p5x> [--splash <img/vid>] [--chat <img>] [--audio <mp3/ogg/wav>] [--start <sec>]

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
THEME="${1:-}"
shift || true

case "${THEME,,}" in
  p3r|femc|p4g|p5r|p5x) THEME_DIR="$SCRIPT_DIR/${THEME,,}-theme" ;;
  *) echo "Usage: $0 <p3r|femc|p4g|p5r|p5x> [--splash <file>] [--chat <file>] [--audio <file>] [--start <sec>]" >&2; exit 1 ;;
esac

SPLASH="" CHAT="" AUDIO="" START="0"
while [[ $# -gt 0 ]]; do
  case "$1" in
    --splash) SPLASH="$2"; shift 2 ;;
    --chat)   CHAT="$2"; shift 2 ;;
    --audio)  AUDIO="$2"; shift 2 ;;
    --start)  START="$2"; shift 2 ;;
    *) echo "Unknown arg: $1" >&2; exit 1 ;;
  esac
done

mkdir -p "$THEME_DIR"

if [[ -n "$SPLASH" ]]; then
  ext="${SPLASH##*.}"; ext="${ext,,}"
  rm -f "$THEME_DIR"/bg.webm "$THEME_DIR"/bg.mp4 "$THEME_DIR"/splash.webm "$THEME_DIR"/splash.mp4 "$THEME_DIR"/splash.jpg "$THEME_DIR"/splash.jpeg "$THEME_DIR"/splash.png "$THEME_DIR"/splash.webp
  if [[ "$ext" == "webm" || "$ext" == "mp4" ]]; then
    cp -f "$SPLASH" "$THEME_DIR/bg.$ext"
    echo "[media] Splash video set -> $THEME_DIR/bg.$ext"
  else
    cp -f "$SPLASH" "$THEME_DIR/splash.$ext"
    echo "[media] Splash image set -> $THEME_DIR/splash.$ext"
  fi
fi

if [[ -n "$CHAT" ]]; then
  ext="${CHAT##*.}"; ext="${ext,,}"
  rm -f "$THEME_DIR"/chat.jpg "$THEME_DIR"/chat.jpeg "$THEME_DIR"/chat.png "$THEME_DIR"/chat.webp
  cp -f "$CHAT" "$THEME_DIR/chat.$ext"
  echo "[media] Chat wallpaper set -> $THEME_DIR/chat.$ext"
fi

if [[ -n "$AUDIO" ]]; then
  rm -f "$THEME_DIR"/splash.mp3 "$THEME_DIR"/splash.ogg "$THEME_DIR"/splash.wav "$THEME_DIR"/splash.m4a
  ffmpeg -y -v error -ss "$START" -i "$AUDIO" -t 20.4 \
    -af "afade=t=in:st=0:d=0.05,afade=t=out:st=19.2:d=1.2" \
    -c:a libmp3lame -b:a 192k "$THEME_DIR/splash.mp3"
  echo "[media] Splash audio trimmed (20.4s) -> $THEME_DIR/splash.mp3"
fi

echo "[media] Deploying updated $THEME assets to /opt/Antigravity/resources..."
sudo -n "$SCRIPT_DIR/install-linux.sh" -t "$THEME" 2>/dev/null || pkexec "$SCRIPT_DIR/install-linux.sh" -t "$THEME"
