<p align="center">
  <img src="assets/p3r-hero-banner.svg" alt="Antigravity Theme — Persona 3 Reload Edition" width="100%" />
</p>

<p align="center">
  <img src="https://img.shields.io/badge/PLATFORM-LINUX-000836?style=for-the-badge&logo=linux&logoColor=18FCF0&labelColor=001875" alt="Linux" />
  <img src="https://img.shields.io/badge/ANTIGRAVITY-2.x%20%2F%2044.9.1%2B-0030B4?style=for-the-badge&labelColor=000836" alt="Antigravity 44.9.1+" />
  <img src="https://img.shields.io/badge/THEME-PERSONA%203%20RELOAD-18FCF0?style=for-the-badge&labelColor=000836" alt="Persona 3 Reload" />
  <img src="https://img.shields.io/badge/PATCHER-ZERO--DEPS%20NODE-0C6CCC?style=for-the-badge&node&labelColor=000836" alt="Zero-Deps Node" />
  <img src="https://img.shields.io/badge/LICENSE-MIT-FFE600?style=for-the-badge&labelColor=000836" alt="MIT License" />
</p>

<p align="center">
  <i>"Memento Mori. Remember that time never waits — not even during the Dark Hour."</i><br/>
  <b>Deep-sea cobalt HUD, frosted underwater glass chat UI, synced Dark Hour splash screen, and zero-dependency Linux ASAR patcher for Google Antigravity.</b>
</p>

---

```text
  [24:00:00] ◤ DARK HOUR DETECTED — S.E.E.S. TERMINAL BOOTSTRAP
  ├─ Injecting dist/pixelTheme.js into BaseWindow / WebContentsView
  ├─ Unlocking --shell-canvas: transparent + adaptive frosted glass scrim
  ├─ Syncing splash intro timer (--p3r-splash-ms: 7000ms) & BGM fade-out
  └─ Status: READY // Press Ctrl+R anytime for instant hot-reload
```

---

## 01 // Cinematic Dark Hour Intro & Audio Sync

When Antigravity boots, a dedicated `WebContentsView` overlay takes over the frame with a full-bleed **S.E.E.S. // DARK HOUR 24:00** splash sequence. Pair it with your own `bg.webm` loop and `splash.mp3` intro track—the injector automatically enables Chromium's `autoplay-policy=no-user-gesture-required` before `app.whenReady()` and fades both video and audio out in lockstep once the IDE is ready.

<p align="center">
  <img src="assets/p3r-intro-preview.svg" alt="Dark Hour Cinematic Splash Screen & Audio Sync Preview" width="100%" />
</p>

- **Zero-Wait Exit**: Click **`SKIP ▸`** at any moment to dissolve straight into your workspace as soon as the language server is ready.
- **Live Audio Control**: Toggle **`♪ BGM`** directly on the splash screen, or customize the minimum intro duration inside `p3r-theme/p3r.css`:

```css
:root {
  /* Minimum splash hold in ms (7000ms + 700ms fade-out = 7.7s) */
  --p3r-splash-ms: 7000;
}
```

---

## 02 // Frosted Glass Chat Wallpaper & Color System

No more opaque dark slabs hiding your wallpaper inside conversations. `p3r-theme` strips Antigravity `44.9+`'s opaque `--shell-canvas` (`color(srgb ...)`) layer, lifts `#root` cleanly above the backdrop, and wraps sidebars, code blocks, and command modals in **high-contrast frosted glass** with a **4-corner S.E.E.S. tactical HUD**.

<p align="center">
  <img src="assets/p3r-wallpaper-showcase.svg" alt="Persona 3 Reload Chat Wallpaper & Frosted Glass UI Showcase" width="100%" />
</p>

> [!TIP]
> **Smart Backdrop Engine**: Drop a `chat.jpg` / `.png` / `.webp` into `p3r-theme/` for a crisp still chat wallpaper while keeping `bg.webm` exclusively for the startup splash—or omit `chat.jpg` to run `bg.webm` as a live looping video wallpaper everywhere. An adaptive scrim keeps text razor-sharp over bright highlights, and a lightweight watchdog automatically clears any new opaque wrapper layers when switching between Home, Chat, and Artifacts.

### S.E.E.S. Palette Tokens

| Token | Hex | Role in UI |
| :--- | :--- | :--- |
| **Abyssal Ultramarine** | `#000836` | Deepest canvas fallback, window shadow & dark chrome |
| **Oceanic Royal** | `#0030B4` / `#0048D9` | Primary buttons, active selections & action bars |
| **Azure Wave** | `#0C6CCC` / `#0C84E4` | Hover highlights, active borders & gradient depth |
| **Luminous Caustic Cyan** | `#18FCF0` | Focus rails, cursor trail, S.E.E.S. HUD & scrollbar glow |
| **Pure Foam White** | `#FCFCFC` | High-contrast dark-mode text & light-mode canvas |
| **Dark Hour Gold** | `#FFE600` | Moonlight accents & key indicators |

---

## 03 // Quick Start (Linux)

### Prerequisites
- **OS**: Linux (tested on Arch Linux, `/opt/Antigravity` v`44.9.1`)
- **Runtime**: Node.js 18+ (`node` in `PATH` — **no `npm install` or internet required during patching**)

### 1. Deploy Persona 3 Reload Theme
```bash
git clone https://github.com/SmollJesteR/antigravity-theme-p3r.git
cd antigravity-theme-p3r
sudo ./install-linux.sh -t p3r
```
> **Completely quit Antigravity** (including from the system tray) and relaunch it to activate the patched `app.asar`.

### 2. Instant Hot-Switch (6 Bundled Presets)
Switch themes without repacking `app.asar` or restarting—press **`Ctrl + R`** in Antigravity if CDP auto-reload isn't active:
```bash
./switch-linux.sh p3r      # Persona 3 Reload (S.E.E.S. / Dark Hour)
./switch-linux.sh phantom  # Persona 5 Pop-Art
./switch-linux.sh          # Interactive selector (p3r | phantom | matcha | doodle | pixel | glass)
```

<details>
<summary><b>View all 6 included theme presets &amp; uninstall command</b></summary>

| Key | Visual Style | Origin |
| :--- | :--- | :--- |
| **`p3r`** | **Persona 3 Reload** — Abyssal ocean blue, `#18FCF0` cyan HUD, frosted glass | Custom (this repo) |
| **`phantom`** | **Persona 5 Pop-Art** — Crimson/obsidian hazard stripes & comic cards | `AreSet01/antigravity-theme` |
| **`matcha`** | **Japanese Matcha Diary** — Warm moss & washi paper stationery | `AreSet01/antigravity-theme` |
| **`doodle`** | **Comic Manga Line Art** — Monochrome ink borders & seal-red accents | `AreSet01/antigravity-theme` |
| **`pixel`** | **8-Bit Retro Geek** — Sweetie-16 palette & CRT scanlines | `AreSet01/antigravity-theme` |
| **`glass`** | **Liquid Glass `[Demo]`** — Aurora fluid gradients & SVG refraction | `AreSet01/antigravity-theme` |

**Restore Stock Antigravity (100% Clean Byte-for-Byte Restore):**
```bash
sudo ./uninstall-linux.sh
```
Restores the original `app.asar` from `app.asar.pixel-backup` and removes all deployed theme assets.

</details>

---

## 04 // Bring Your Own Media (S.E.E.S. Loadout)

To respect copyright and keep this repository clean, **no game videos, music tracks, or official illustrations are bundled**. Out of the box, `p3r-theme` renders a rich Persona 3 Reload ocean-blue gradient; to unlock the full cinematic splash and custom wallpaper, place your own local files into `p3r-theme/` before installing (or copy them directly into `/opt/Antigravity/resources/p3r-theme/`):

| File in `p3r-theme/` | Format | Behavior |
| :--- | :--- | :--- |
| **`bg.webm`** *(or `.mp4`)* | Video loop | Plays full-screen on the loading splash (and as live chat background if no `chat.*` image exists) |
| **`splash.mp3`** *(or `.ogg` / `.wav` / `.m4a`)* | Intro audio | Autoplays during the loading splash and fades out smoothly in sync with the splash exit |
| **`chat.jpg`** *(or `.jpeg` / `.png` / `.webp`)* | Still image | Used as the in-app Home & Chat wallpaper behind the frosted glass UI |

<details>
<summary><b>Optional: Tip to trim an audio intro clip cleanly with ffmpeg</b></summary>

```bash
# Trim a 20s intro clip starting at 0.35s with smooth fade-in and fade-out
ffmpeg -ss 0.35 -i your-song.mp3 -t 20.4 \
  -af "afade=t=in:st=0:d=0.05,afade=t=out:st=19.2:d=1.2" \
  -c:a libmp3lame -b:a 192k p3r-theme/splash.mp3
```

</details>

---

## Architecture Highlights

- **Integrity-Safe Pure-Node ASAR Patcher** ([`patch/patchAsar.js`](patch/patchAsar.js)): Rewrites only `dist/utils.js`, `dist/ipcHandlers.js`, and `dist/pixelTheme.js` while preserving all `377` `app.asar.unpacked` native entries and SHA-256 block hashes.
- **Antigravity `44.9.1+` Compatible** ([`patch/pixelTheme.js`](patch/pixelTheme.js)): Targets `getHubWebContents(win)` on `BaseWindow` + `loadHubWindowUrl`, serves inline `data:` / `blob:` payloads to bypass `https://127.0.0.1` mixed-content restrictions, and auto-pauses video playback when hidden.

---

## Credits & Licenses

- **Base Theme Engine & Preset Themes (`phantom`, `matcha`, `doodle`, `pixel`, `glass`)**: Built upon **[AreSet01/antigravity-theme](https://github.com/AreSet01/antigravity-theme)**, licensed under the **MIT License** — see [LICENSE](LICENSE).
- **Fusion Pixel Font** (bundled in `phantom`, `matcha`, `doodle`, and `pixel` presets): Licensed under the **SIL Open Font License 1.1** (`LICENSE-OFL.txt` inside each preset's `fonts/` directory).
- **Vector Artwork in `assets/`**: Original SVG illustrations created for this repository.

## Disclaimer

This is an unofficial, fan-made customization project for personal desktop styling. It is not affiliated with, endorsed by, or connected to **ATLUS**, **SEGA**, or **Google**. All trademarks, game titles, and user-supplied media assets belong to their respective copyright owners.
