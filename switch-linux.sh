#!/usr/bin/env bash
# ============================================================================
# ANTIGRAVITY THEME switcher for Linux (instant hot-switch + CDP reload)
# Themes: p3r (Persona 3 Reload) | phantom (P5) | matcha | doodle | pixel | glass
# ============================================================================

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
RESOURCES="${ANTIGRAVITY_RESOURCES:-/opt/Antigravity/resources}"

CYAN='\033[0;36m'
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
MAGENTA='\033[0;35m'
WHITE='\033[1;37m'
NC='\033[0m'

THEME="${1:-}"

if [[ -z "$THEME" ]]; then
  echo ""
  echo -e "${CYAN}  ===================================================================${NC}"
  echo -e "${WHITE}              Antigravity 2.x Theme Switcher (Linux)${NC}"
  echo -e "${CYAN}  ===================================================================${NC}"
  echo -e "   ${CYAN}[1] p3r      - Persona 3 Reload (Dark Hour Navy / Electric Cyan)${NC}"
  echo -e "   ${MAGENTA}[2] femc     - Persona 3 Portable (FeMC) (Kotone Shiomi / Sakura Pink)${NC}"
  echo -e "   ${YELLOW}[3] p4g      - Persona 4 Golden (Midnight Channel / Broadcast Gold)${NC}"
  echo -e "   ${RED}[4] p5r      - Persona 5 Royal (Punk Zine Crimson / Royal Gold)${NC}"
  echo -e "   ${MAGENTA}[5] p5x      - Persona 5: The Phantom X (Scarlet / Velvet Cyan)${NC}"
  echo -e "   ${RED}[6] phantom  - Phantom Gravity (P5 Pixel Pop-Art)${NC}"
  echo -e "   ${GREEN}[7] matcha   - Japanese Matcha Diary${NC}"
  echo -e "   ${MAGENTA}[8] doodle   - Comic Manga Line Art${NC}"
  echo -e "   ${YELLOW}[9] pixel    - 8-Bit Retro Pixel${NC}"
  echo -e "   ${CYAN}[10] glass   - Liquid Glass [Demo]${NC}"
  echo -e "${CYAN}  ===================================================================${NC}"
  read -r -p " Choose [1-10 or name] (default 1): " choice
  choice="${choice:-1}"
  case "$choice" in
    1) THEME="p3r" ;;
    2) THEME="femc" ;;
    3) THEME="p4g" ;;
    4) THEME="p5r" ;;
    5) THEME="p5x" ;;
    6) THEME="phantom" ;;
    7) THEME="matcha" ;;
    8) THEME="doodle" ;;
    9) THEME="pixel" ;;
    10) THEME="glass" ;;
    *) THEME="$choice" ;;
  esac
fi

THEME_KEY="$(echo "$THEME" | tr '[:upper:]' '[:lower:]')"
THEME_KEY="${THEME_KEY%-theme}"

case "$THEME_KEY" in
  p3r|persona3|reload|sees) THEME_NAME="p3r-theme"; THEME_TITLE="PERSONA 3 RELOAD (S.E.E.S. / Dark Hour)" ;;
  femc|p3rfemc|p3r-femc|kotone|p3p) THEME_NAME="femc-theme"; THEME_TITLE="PERSONA 3 PORTABLE (FeMC) (Kotone Shiomi)" ;;
  p4g|persona4|golden|inaba) THEME_NAME="p4g-theme"; THEME_TITLE="PERSONA 4 GOLDEN (Midnight Channel / Inaba)" ;;
  p5r|persona5|royal) THEME_NAME="p5r-theme"; THEME_TITLE="PERSONA 5 ROYAL (Phantom Thieves / Royal)" ;;
  p5x|phantomx|wonder) THEME_NAME="p5x-theme"; THEME_TITLE="PERSONA 5: THE PHANTOM X (Desire / Metro)" ;;
  phantom|p5) THEME_NAME="phantom-theme"; THEME_TITLE="PHANTOM GRAVITY (Persona 5 Pixel)" ;;
  matcha) THEME_NAME="matcha-theme"; THEME_TITLE="MATCHA GRAVITY" ;;
  doodle) THEME_NAME="doodle-theme"; THEME_TITLE="DOODLE GRAVITY" ;;
  pixel) THEME_NAME="pixel-theme"; THEME_TITLE="PIXEL GRAVITY" ;;
  glass) THEME_NAME="glass-theme"; THEME_TITLE="LIQUID GRAVITY" ;;
  *)
    echo -e "${RED}[theme] Unknown theme: '$THEME'. Valid: p3r, femc, p4g, p5r, p5x, phantom, matcha, doodle, pixel, glass${NC}" >&2
    exit 1
    ;;
esac

[[ -d "$RESOURCES/$THEME_NAME" ]] || {
  echo -e "${RED}[theme] $RESOURCES/$THEME_NAME not found. Run install-linux.sh first.${NC}" >&2
  exit 1
}

ACTIVE_CONFIG="$RESOURCES/active-theme.json"
if [[ -w "$ACTIVE_CONFIG" ]] || [[ -w "$RESOURCES" ]]; then
  echo "{\"theme\": \"$THEME_NAME\"}" > "$ACTIVE_CONFIG"
else
  echo -e "${YELLOW}[theme] Need sudo to update $ACTIVE_CONFIG${NC}"
  echo "{\"theme\": \"$THEME_NAME\"}" | sudo tee "$ACTIVE_CONFIG" >/dev/null
fi

echo -e "${CYAN}[theme] Active theme switched to: ${WHITE}${THEME_TITLE}${NC}"

# Try CDP hot-reload on Linux config paths
RELOADED=0
for PORT_FILE in \
  "$HOME/.config/Antigravity/DevToolsActivePort" \
  "$HOME/.config/antigravity/DevToolsActivePort"; do
  if [[ -f "$PORT_FILE" ]] && command -v node >/dev/null 2>&1; then
    DEVTOOLS_PORT="$(head -n 1 "$PORT_FILE" | tr -d '[:space:]')"
    if [[ -n "$DEVTOOLS_PORT" ]]; then
      if node -e '
        const http = require("http");
        const port = process.argv[1];
        const req = http.get("http://127.0.0.1:" + port + "/json", (res) => {
          let data = "";
          res.on("data", (c) => data += c);
          res.on("end", () => {
            try {
              const list = JSON.parse(data);
              const page = list.find((x) => x.type === "page");
              if (page && page.webSocketDebuggerUrl) {
                const ws = new WebSocket(page.webSocketDebuggerUrl);
                ws.onopen = () => {
                  ws.send(JSON.stringify({ id: 1, method: "Page.reload" }));
                  setTimeout(() => process.exit(0), 300);
                };
                ws.onerror = () => process.exit(1);
              } else process.exit(1);
            } catch { process.exit(1); }
          });
        });
        req.on("error", () => process.exit(1));
      ' "$DEVTOOLS_PORT" >/dev/null 2>&1; then
        RELOADED=1
        break
      fi
    fi
  fi
done

if [[ "$RELOADED" -eq 1 ]]; then
  echo -e "${GREEN}[theme] Reloaded Antigravity window via CDP!${NC}"
else
  echo -e "${CYAN}[theme] Press Ctrl+R in Antigravity (or restart) to apply immediately.${NC}"
fi
