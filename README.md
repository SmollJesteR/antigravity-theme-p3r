<p align="center">
  <img src="assets/velvet-hero-banner.svg" alt="Antigravity Persona Suite — Windows & Linux (P3R, P3P, P4G, P5R & P5X)" width="100%" />
</p>

<p align="center">
  <img src="https://img.shields.io/badge/WINDOWS-10%20%2F%2011-0078D4?style=for-the-badge&logo=windows&logoColor=FFFFFF&labelColor=070912" alt="Windows 10/11" />
  <img src="https://img.shields.io/badge/LINUX-SUPPORTED-070912?style=for-the-badge&logo=linux&logoColor=18FCF0&labelColor=0D1224" alt="Linux" />
  <img src="https://img.shields.io/badge/P3R-DARK%20HOUR-18FCF0?style=for-the-badge&labelColor=000836" alt="Persona 3 Reload" />
  <img src="https://img.shields.io/badge/P3P%20FeMC-WAY%20OF%20LIFE-FF6BA8?style=for-the-badge&labelColor=2D071B" alt="Persona 3 Portable (FeMC)" />
  <img src="https://img.shields.io/badge/P4G-MIDNIGHT%20TV-FFE600?style=for-the-badge&labelColor=16151F" alt="Persona 4 Golden" />
  <img src="https://img.shields.io/badge/P5R-SHOWTIME-D90429?style=for-the-badge&labelColor=0A0A0D" alt="Persona 5 Royal" />
  <img src="https://img.shields.io/badge/P5X-VELVET%20SUBWAY-E6001F?style=for-the-badge&labelColor=0C0C10" alt="Persona 5: The Phantom X" />
  <img src="https://img.shields.io/badge/LICENSE-MIT-F5C400?style=for-the-badge&labelColor=070912" alt="MIT License" />
</p>

<p align="center">
  <i>"Welcome to the Velvet Room. This place exists between dream and reality, mind and matter — and now, inside Google Antigravity."</i><br/>
  <b>Five handcrafted Persona themes for Windows &amp; Linux, a built-in one-click <code>Alt + T</code> Theme Switcher inside Antigravity, per-game animated startup splash screens with BGM sync, and frosted glass chat wallpapers.</b>
</p>

---

## Easy Install Guide (No Coding or GitHub Experience Needed!)

> [!NOTE]
> **100% Safe & Reversible**: Before changing anything, the installer automatically saves an untouched backup of Antigravity (`app.asar.pixel-backup`). You can go back to default Antigravity anytime with **one double-click** (`Uninstall-Windows.bat` on Windows, or `uninstall-linux.sh` on Linux).

### Windows (3 Easy Steps — Just Click!)

You do **not** need Git, GitHub, or any coding knowledge:

1. **Install Node.js once** *(skip this if you already have Node.js)*:
   - Go to **[nodejs.org](https://nodejs.org)** and download the green **LTS** installer.
   - Run it and just click **Next → Next → Finish**.
2. **Download this theme pack**:
   - Scroll to the top of this GitHub page, click the green **`<> Code`** button, then click **`Download ZIP`**.
   - Find the downloaded `.zip` file in your **Downloads** folder, right-click it, and click **`Extract All...`**.
3. **Run the installer**:
   - Open the extracted folder and **double-click `Install-Windows.bat`**.
   - If Antigravity is open, press **`Y`** when asked to close it.
   - Pick a number (**`1` to `10`**) for your first theme and press **Enter**.
   - Open **Google Antigravity** and enjoy!

<details>
<summary><b>Windows troubleshooting (SmartScreen popup or Administrator permission)</b></summary>

- **"Windows protected your PC" (SmartScreen)**: This appears for any open-source `.bat` script without a paid Microsoft certificate. Click **`More info`** → **`Run anyway`** (every line of `install-windows.ps1` is plain readable text right in this repo).
- **"Administrator privileges required"**: If you installed Antigravity inside `C:\Program Files\`, simply right-click **`Install-Windows.bat`** and choose **`Run as administrator`**.

</details>

---

### Switch Themes Anytime — Inside Antigravity!

Once installed, you **never need to run the installer again** to change themes:

| Method | How to use | Works on |
| :--- | :--- | :--- |
| **In-App `Themes` Button** | Click the **`Themes`** pill in the bottom-left corner next to **Settings** | Windows & Linux |
| **Keyboard Shortcut** | Press **`Alt + T`** anywhere inside Antigravity (`Esc` to close) | Windows & Linux |
| **Inside Settings** | Open **Settings** → click **`Persona Themes (Alt+T)`** in the sidebar | Windows & Linux |
| **Desktop / Terminal** | Double-click **`Switch-Theme-Windows.bat`** (Windows) or run `./switch-linux.sh` (Linux) | Windows & Linux |

Clicking any theme in the Velvet Room popup switches your UI **instantly** (no restart and no admin password needed). To also see the newly selected game's **startup splash animation & music**, simply quit Antigravity completely and reopen it.

---

### Linux (Quick Install)

```bash
git clone https://github.com/SmollJesteR/antigravity-persona-suite.git
cd antigravity-persona-suite

# Install with any starting theme: p3r | femc | p4g | p5r | p5x
sudo ./install-linux.sh -t p3r
```
Quit Antigravity completely (including the system tray icon) and reopen it.

<details>
<summary><b>Optional Linux tip: add a global <code>agy-theme</code> terminal command</b></summary>

```bash
mkdir -p ~/.local/bin
ln -sf "$(pwd)/switch-linux.sh" ~/.local/bin/agy-theme
# Now run from any folder: agy-theme femc | agy-theme p4g | agy-theme
```

</details>

---

### Uninstall (Restore Default Antigravity)

- **Windows**: Double-click **`Uninstall-Windows.bat`**.
- **Linux**: Run `sudo ./uninstall-linux.sh`.

---

## Meet the Persona Universes

Each Persona theme is handcrafted with its own visual identity, surface contrast, and custom animated startup screen — not just a color swap.

<p align="center">
  <img src="assets/persona-suite-overview.svg" alt="Persona Series Theme Suite — Side-by-Side Comparison" width="100%" />
</p>

---

## 01 // Persona 3 Reload (`p3r`) — *Memento Mori*

> *"Remember that time never waits — not even during the Dark Hour."*

Deep-sea ultramarine cobalt, frosted underwater glass panels, luminous caustic cyan (`#18FCF0`), and a full-bleed **DARK HOUR 24:00 // MEMENTO MORI** animated boot splash.

<p align="center">
  <img src="assets/p3r-intro-preview.svg" alt="Persona 3 Reload — Memento Mori Dark Hour Intro Preview" width="100%" />
</p>

<p align="center">
  <img src="assets/p3r-wallpaper-showcase.svg" alt="Persona 3 Reload — Frosted Glass Chat Wallpaper & S.E.E.S. HUD" width="100%" />
</p>

- **Signature Look**: Deep cobalt frosted glass, 4-corner S.E.E.S. HUD framing, electric cyan highlights, and moonlight gold accents.

---

## 02 // Persona 3 Portable (FeMC) (`femc`) — *Way of Life*

> *"Kotone Shiomi's S.E.E.S. edition — warm velvet berry meets sakura pink & crisp white."*

Crafted for **Kotone Shiomi**: comfortable dark velvet-berry frosted glass panels & sidebar paired with a luminous **Kotone Pink-to-White topbar**, plus a dedicated **WAY OF LIFE** loading screen featuring a **glowing white loading bar** and **drifting animated sakura petals**.

<p align="center">
  <img src="assets/femc-showcase.svg" alt="Persona 3 Portable (FeMC) — Kotone Shiomi Way of Life Showcase" width="100%" />
</p>

- **Signature Look**: Dark velvet-berry readability in chat, Kotone sakura pink (`#E0407C`) & crisp white (`#FFFFFF`) topbar, white glowing splash bar with spinning 5-petal sakura blossom.

---

## 03 // Persona 4 Golden / Revival (`p4g`) — *Reach Out to the Truth*

> *"Tune in on a rainy midnight. Look closely into the static of the Midnight Channel."*

Analog **Japanese CRT broadcast** styling wrapped in **Inaba midnight fog (`#16151F`)**, punctuated by **SMPTE TV test-card color bars** and bold **Broadcast Yellow (`#FFE600`)** chyrons with dark-ink active selections.

<p align="center">
  <img src="assets/p4g-showcase.svg" alt="Persona 4 Golden / Revival — Midnight Channel CRT Showcase" width="100%" />
</p>

- **Signature Look**: 5-color SMPTE broadcast stripe, subtle CRT scanlines, high-contrast TV yellow highlights, and `CH. 04 00:00` Midnight Channel splash intro.

---

## 04 // Persona 5 Royal (`p5r`) — *Take Your Heart*

> *"Time to send a calling card and steal the show."*

Rebellious **punk-zine collage** geometry: obsidian ink (`#0A0A0D`), electric **Phantom Crimson (`#D90429`)** diagonal slashes, subtle **comic halftone dot screens**, stark white cutout borders, and **Royal Gold (`#F5C400`)** Showtime accents.

<p align="center">
  <img src="assets/p5r-showcase.svg" alt="Persona 5 Royal — Take Your Heart Punk-Zine Showcase" width="100%" />
</p>

- **Signature Look**: Bold cutout borders, halftone print dots, slanted `SHOWTIME` star splash intro, and razor-sharp red/gold contrast.

---

## 05 // Persona 5: The Phantom X (`p5x`) — *The Phantom X*

> *"Awaken your desire. Step onto the underwater Velvet Subway."*

Inspired by **Wonder's sleek Smartphone App OS** colliding with **Merope's Underwater Velvet Subway**: jet-black chrome (`#0C0C10`), crisp white app bezels, metallic silver accents, a giant diagonal **`X` cross-slash**, and P5X's signature triad — **P5X Crimson (`#E6001F`)**, **Highlight Gold (`#FFD026`)**, and **Velvet Subway Aqua (`#18D8F0`)**.

<p align="center">
  <img src="assets/p5x-showcase.svg" alt="Persona 5: The Phantom X — Smartphone App OS & Velvet Subway Showcase" width="100%" />
</p>

- **Signature Look**: 4-segment Shibuya transit bar, stark monochrome OS frames, giant geometric `X` motif, and neon Velvet Subway splash intro.

<details>
<summary><b>View all 10 bundled theme presets (5 Persona + 5 Bonus Presets)</b></summary>

| Key | Theme Name | Visual Style |
| :--- | :--- | :--- |
| **`p3r`** | **Persona 3 Reload** | Abyssal cobalt blue, `#18FCF0` cyan HUD, frosted glass |
| **`femc`** | **Persona 3 Portable (FeMC)** | Kotone Shiomi velvet berry, pink-white topbar, white sakura splash |
| **`p4g`** | **Persona 4 Golden / Revival** | Analog CRT scanlines, SMPTE color bars, Broadcast Yellow |
| **`p5r`** | **Persona 5 Royal** | Punk-zine crimson slashes, halftone dots, Royal Gold |
| **`p5x`** | **Persona 5: The Phantom X** | Monochrome Smartphone OS, giant `X`, Velvet Aqua |
| **`phantom`** | **Phantom Gravity** | Persona 5 Pixel Pop-Art (`AreSet01/antigravity-theme`) |
| **`matcha`** | **Matcha Gravity** | Japanese Matcha Diary (`AreSet01/antigravity-theme`) |
| **`doodle`** | **Doodle Gravity** | Comic Manga Line Art (`AreSet01/antigravity-theme`) |
| **`pixel`** | **Pixel Gravity** | 8-Bit Retro Sweetie-16 (`AreSet01/antigravity-theme`) |
| **`glass`** | **Liquid Gravity `[Demo]`** | Aurora Liquid Glass (`AreSet01/antigravity-theme`) |

</details>

---

## Add Your Own Video, Wallpaper & Startup Music (Optional)

To respect copyright, **no official game videos, songs, or character artworks are included in this download**. Every theme looks great right away — and if you want to add your own personal live wallpaper, chat image, or startup BGM, just drop your files into the theme folder:

- **Windows folder**: Press `Win + R`, paste `%LOCALAPPDATA%\Programs\Antigravity\resources`, press **Enter**, then open `p3r-theme`, `femc-theme`, `p4g-theme`, `p5r-theme`, or `p5x-theme`.
- **Linux folder**: `/opt/Antigravity/resources/<theme>-theme/` (or run `./set-media.sh` before installing).

Simply name your files like this:

| File Name | What it does |
| :--- | :--- |
| **`bg.webm`** *(recommended)* or **`splash.jpg`** | Plays on the **startup loading screen** (and also as a live wallpaper inside the app if you don't add a `chat.jpg`) |
| **`chat.jpg`** *(or `.png` / `.webp`)* | Optional **separate still wallpaper** used inside Home & Chat behind the frosted glass UI |
| **`splash.mp3`** *(or `.ogg` / `.wav` / `.m4a`)* | **Startup music** that plays automatically during the loading screen and fades out smoothly when Antigravity opens |

<details>
<summary><b>Advanced media tips (Linux <code>set-media.sh</code>, VP9 conversion &amp; splash duration)</b></summary>

- **Linux 1-command helper** (auto-trims intro BGM with smooth fade-in/fade-out):
  ```bash
  ./set-media.sh femc --splash ~/Videos/kotone.webm --chat ~/Pictures/kotone.jpg --audio ~/Music/intro.mp3 --start 0
  ```
- **Video won't play on Linux?** Electron's bundled `libffmpeg` on Linux plays **VP9 `.webm`** most reliably. Convert `.mp4` with:
  ```bash
  ffmpeg -i input.mp4 -c:v libvpx-vp9 -crf 30 -b:v 0 -an -vf "scale=1920:-2" bg.webm
  ```
- **Change loading screen duration**: Open `<theme>.css` and edit `--p3r-splash-ms: 8000;` inside `:root` (time in milliseconds; e.g., `8500` = 8.5 seconds; you can always click **SKIP ▸** early).

</details>

---

## Technical Highlights

- **Zero-Dependency Pure-Node ASAR Patcher** ([`patch/patchAsar.js`](patch/patchAsar.js)): Patches only `dist/utils.js`, `dist/ipcHandlers.js`, and `dist/pixelTheme.js` while preserving all `app.asar.unpacked` native binaries and SHA-256 integrity hashes — works identically on Windows and Linux without `npm install`.
- **Antigravity `44.9.1+` Engine** ([`patch/pixelTheme.js`](patch/pixelTheme.js)): Targets `BaseWindow` + `WebContentsView` (`getHubWebContents`), embeds the Velvet Room `Alt + T` Theme Switcher via native Electron `console-message` IPC, serves in-app wallpapers via inline `data:` / `blob:` payloads to bypass `https://127.0.0.1` mixed-content rules, and enables `autoplay-policy=no-user-gesture-required` for instant startup BGM.

---

## Credits & Licenses

- **Base Theme Engine & Upstream Presets (`phantom`, `matcha`, `doodle`, `pixel`, `glass`)**: Built upon **[AreSet01/antigravity-theme](https://github.com/AreSet01/antigravity-theme)** under the **MIT License** — see [LICENSE](LICENSE).
- **Fusion Pixel Font** (bundled inside `phantom`, `matcha`, `doodle`, and `pixel` presets): Licensed under the **SIL Open Font License 1.1** (`LICENSE-OFL.txt` inside each preset's `fonts/` directory).
- **Animated Vector Artwork in `assets/`**: Original SVG designs created specifically for this repository.

## Disclaimer

This is an unofficial, fan-made customization suite for personal desktop styling. It is not affiliated with, endorsed by, or connected to **ATLUS**, **SEGA**, **Perfect World**, or **Google**. All trademarks, game titles, and user-supplied local media assets belong to their respective copyright owners.
