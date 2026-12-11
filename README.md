# Antigravity Theme — Persona 3 Reload Edition (Linux)

A **Persona 3 Reload (S.E.E.S. / Dark Hour)** visual theme, frosted glass chat UI, cinematic splash screen, and Linux `app.asar` patcher for **Google Antigravity 2.x (44.9.1+)**.

Built on top of and inspired by **[AreSet01/antigravity-theme](https://github.com/AreSet01/antigravity-theme)** (MIT License), extended with:
- **`p3r-theme`**: Persona 3 Reload deep-sea cobalt & electric cyan (`#18FCF0`) UI theme with frosted glass panels, S.E.E.S. 4-corner HUD, and adaptive light/dark modes.
- **Linux Native Installer (`install-linux.sh` / `switch-linux.sh` / `uninstall-linux.sh`)**: Zero-dependency pure-Node ASAR patcher (`patch/patchAsar.js`) preserving `app.asar.unpacked` and SHA-256 block integrity, supporting Antigravity `44.9.1` (`BaseWindow` / `WebContentsView`).
- **BYO (Bring Your Own) Splash Video, Intro Audio & Chat Wallpaper**: Automatically loads your own local `bg.webm`/`bg.mp4`, `splash.mp3`, and `chat.jpg`/`chat.png` if placed in `p3r-theme/`.

---

## Included Themes

| Theme Key | Style |
| :--- | :--- |
| **`p3r`** | **Persona 3 Reload** — Midnight ocean blue, `#18FCF0` cyan accents, frosted glass UI |
| `phantom` | Persona 5 Pop-Art (from `AreSet01/antigravity-theme`) |
| `matcha` | Japanese Matcha Diary (from `AreSet01/antigravity-theme`) |
| `doodle` | Comic Manga Line Art (from `AreSet01/antigravity-theme`) |
| `pixel` | 8-Bit Retro Pixel (from `AreSet01/antigravity-theme`) |
| `glass` | Liquid Glass Demo (from `AreSet01/antigravity-theme`) |

---

## Quick Start (Linux)

### Prerequisites
- **OS**: Linux (tested on Arch Linux, Antigravity `/opt/Antigravity` v`44.9.1`)
- **Runtime**: Node.js 18+ (`node` in `PATH` — no `npm install` needed)

### 1. Install
```bash
git clone https://github.com/SmollJesteR/antigravity-theme-p3r.git
cd antigravity-theme-p3r
sudo ./install-linux.sh -t p3r
```
Then **completely quit Antigravity** (including from the system tray) and reopen it.

### 2. Switch Themes
```bash
./switch-linux.sh p3r
./switch-linux.sh phantom
./switch-linux.sh          # Interactive menu
```
Press **`Ctrl + R`** in Antigravity if it does not auto-reload via CDP.

### 3. Uninstall (Restore Stock)
```bash
sudo ./uninstall-linux.sh
```
Restores the original `app.asar` byte-for-byte from `app.asar.pixel-backup` and removes deployed theme folders.

---

## Bring Your Own Media (Optional Splash & Chat Wallpaper)

Because copyrighted game music, videos, and artwork cannot be distributed in this repository, no media files are bundled. The theme works out of the box with its blue/cyan gradient fallback, and you can drop your own local files into `p3r-theme/` before running `install-linux.sh` (or copy them to `/opt/Antigravity/resources/p3r-theme/`):

| Filename in `p3r-theme/` | Purpose |
| :--- | :--- |
| `bg.webm` or `bg.mp4` | Video played on the cinematic loading splash (and used as fallback chat background if no still image is set) |
| `splash.mp3` / `.ogg` / `.wav` / `.m4a` | Intro audio played during the loading splash, fading out smoothly when loading finishes |
| `chat.jpg` / `.jpeg` / `.png` / `.webp` | Still wallpaper displayed behind the home & chat views |

### Adjusting Splash Screen Duration
Edit `--p3r-splash-ms` in `p3r-theme/p3r.css` (default `7000` ms = 7 seconds):
```css
:root {
  --p3r-splash-ms: 7000;
}
```
Clicking **`SKIP ▸`** on the splash screen exits immediately once the app finishes loading, and **`♪ BGM`** toggles splash audio mute.

---

## Credits & Licenses

- **Base Framework & Preset Themes (`phantom`, `matcha`, `doodle`, `pixel`, `glass`)**: Based on **[AreSet01/antigravity-theme](https://github.com/AreSet01/antigravity-theme)**, licensed under the **MIT License** (see [LICENSE](LICENSE)).
- **Fusion Pixel Font** (used in `phantom`, `matcha`, `doodle`, and `pixel` presets): Licensed under the **SIL Open Font License 1.1** (`LICENSE-OFL.txt` inside each preset's `fonts/` folder).

## Disclaimer

This is an unofficial, fan-made customization project for personal visual styling. It is not affiliated with, endorsed by, or connected to **ATLUS**, **SEGA**, or **Google**. All trademarks, game titles, and media assets belong to their respective copyright owners.
