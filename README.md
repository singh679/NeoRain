# NeoRain v1 — Windows Digital Rain Screensaver

A Matrix-style falling-glyph screensaver for Windows, built as the foundation for the larger multi-theme "NeoRain" project. This v1 does exactly one thing well: the Matrix rain effect, across all connected monitors, as a real, installable `.scr` screensaver.

![NeoRain Matrix Rain](https://img.shields.io/badge/Status-Stable-brightgreen) ![Windows Only](https://img.shields.io/badge/Platform-Windows%2010%2B-blue) ![C++20](https://img.shields.io/badge/Language-C%2B%2B20-orange) ![Zero Dependencies](https://img.shields.io/badge/Dependencies-Zero-green)

---

## ✨ Features

- ✅ **Matrix digital rain effect** across all connected monitors
- ✅ **Multi-monitor support** — one independent simulation per display
- ✅ **Fully configurable** — plain-text settings file (`%APPDATA%\NeoRain\config.txt`)
- ✅ **Installable screensaver** — standard Windows `.scr` format
- ✅ **Direct2D + DirectWrite** — hardware-accelerated, clean visuals
- ✅ **Zero external dependencies** — only Windows SDK (ships with Visual Studio)
- ✅ **Smooth performance** — 60 FPS by default, configurable

---

## 🚀 Quick Start

### Prerequisites

- **Windows 10 or 11**
- **Visual Studio 2022 Community** (free) with **"Desktop development with C++"** workload
  - Download: [visualstudio.microsoft.com/downloads](https://visualstudio.microsoft.com/downloads/)

### Build & Install (3 Steps)

1. **Build**
   ```batch
   Double-click build.bat
   ```
   Wait for "BUILD SUCCESSFUL!"

2. **Test**
   ```batch
   cd build\Release
   NeoRain.exe
   ```
   You should see green glyphs falling on a black background. Move your mouse to exit.

3. **Install**
   ```batch
   Right-click install.bat → "Run as administrator"
   ```
   Then open **Settings > Personalization > Lock screen > Screen saver settings**, select "NeoRain", and click Apply.

**That's it!** Your screensaver is now active and will trigger automatically when idle. 🎉

For detailed instructions, see [QUICKSTART.md](QUICKSTART.md).

---

## 🎮 Usage

### Run as App
```bash
NeoRain.exe              # Run fullscreen
NeoRain.exe /s           # Run fullscreen (same)
NeoRain.exe /p 12345     # Preview mode
NeoRain.exe /c           # Open settings
```

Any key, mouse click, or significant mouse movement exits the screensaver.

### Customize Settings

Edit `%APPDATA%\NeoRain\config.txt`:

```ini
# Appearance
fontFamily=Consolas
fontSize=18
cellWidth=14
cellHeight=20

# Colors (R,G,B: 0-255)
headColor=200,255,210        # Bright rain head
trailColor=20,200,90         # Green trail
bgColor=0,0,0                # Black background

# Simulation
minSpeed=6                   # Slowest fall speed (rows/sec)
maxSpeed=18                  # Fastest fall speed
minTrailLength=8             # Shortest trail
maxTrailLength=28            # Longest trail
density=0.85                 # 0-1, coverage percentage
glyphChangeChance=0.02       # Flicker effect

# Performance
targetFps=60                 # Frame rate

# Glyph set (characters displayed)
glyphSet=0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ...
```

Changes take effect next time NeoRain runs.

---

## 🏗️ Architecture

```
main.cpp            → Entry point, screensaver command-line contract
App                 → Owns all windows, runs the frame loop
ScreensaverWindow   → One Win32 HWND per monitor (or one preview)
MatrixField         → Rain simulation: independent falling columns
RainRenderer        → Direct2D/DirectWrite drawing
Config              → Load/save %APPDATA%\NeoRain\config.txt
MonitorManager      → Enumerate displays for multi-monitor support
```

**Key design decisions:**

- **Direct2D + DirectWrite** (not DirectX 12): Hardware-accelerated, perfect for 2D grid of glyphs. DX12 becomes worth it in v2+ when adding particles, bloom, or video.
- **Zero external dependencies**: Config is plain text (no JSON library). Everything uses Windows SDK shipped with Visual Studio.
- **Simple threading**: One thread, one loop (Update → Render → sleep). Complex parallelization waits for v2+ when there's actual audio/video work.
- **Per-monitor simulations**: Each display gets independent rain. Simpler than one giant virtual-desktop simulation, just as convincing visually.

---

## ⚙️ Technical Details

### Why Direct2D?

The original architecture review recommended DirectX 12. That's wrong for this use case:
- DX12 gives you manual control over command lists, descriptor heaps, GPU sync — none of which a grid of falling 2D glyphs needs
- **Direct2D + DirectWrite** is simpler, hardware-accelerated, and what most well-built Windows digital rain tools use
- DX12 (or hand-rolled D3D11 instanced sprites) becomes worth it in v2+ with particles, bloom, or video backgrounds

### Performance

- **Glyph rendering**: Uses `DrawGlyphRun` (not `DrawText`) with cached glyph indices to skip per-character layout overhead
- **Color fading**: Pre-built bank of 16 brushes (head → trail → background) instead of computing per-glyph-per-frame
- **Monitor handling**: One `MatrixField` + `RainRenderer` pair per display for independent, decoupled simulations

---

## 📋 Command-Line Contract

NeoRain follows the standard Windows screensaver contract:

| Argument | Behavior |
|---|---|
| *(none)* or `/s` | Run fullscreen across all monitors |
| `/p <HWND>` | Render into the settings dialog preview box |
| `/c` | Open settings file (currently in Notepad; native dialog in v1.1+) |
| `/a <HWND>` | Legacy password-change hook (no-op, exits immediately) |

---

## 🛠️ Known v1 Limitations (By Design)

- Matrix theme only — no Binary/Hacker/Greek/Cyberpunk/etc. yet
- No audio reactivity, no video/GIF backgrounds, no recording
- `/c` opens text file instead of native settings dialog
- No idle-detection polling — relies on Windows' own screensaver timeout

These are intentional v1 scope decisions, not oversights. See [Roadmap](#roadmap) below.

---

## 🗺️ Roadmap

Milestone structure from the original spec review, resequenced so DX12 isn't a v1 blocker:

- **v1** *(current)* — Matrix rain, multi-monitor, config file, installable `.scr`
- **v1.1** — Native settings dialog, more text themes (Binary, Hacker, Greek)
- **v2** — Audio-reactive mode, GIF/video backgrounds, particle effects (snow/rain/fog)
- **v3** — Additional themes (DNA, Emoji, Cyberpunk, custom text), plugin interface
- **v4** — Recording (MP4/GIF export), Linux support

Let us know which you'd like to see next, or if you'd rather adjust the sequencing!

---

## 🐛 Troubleshooting

### Build Issues

**"CMake not found"**
→ Install Visual Studio 2022 Community with "Desktop development with C++" workload

**"Visual Studio 17 2022 not found"**
→ Reinstall Visual Studio with the C++ workload; CMake should detect it

**Build errors (various)**
→ Create an [issue](../../issues) with the error message — we debug fast

### Installation

**"Administrator required"**
→ Right-click `install.bat` and select "Run as administrator"

**"NeoRain.scr not found"**
→ Did you run `build.bat` first?

**Screensaver won't activate**
→ Did you select it in Settings > Screen saver settings? It won't trigger if you just closed the settings dialog — it needs idle time to pass

### Runtime

**Black screen with no glyphs**
→ Normal on first run. Move your mouse to exit. If glyphs don't appear on the second run, your GPU may not support Direct2D (rare on modern Windows).

**Settings changes not taking effect**
→ Changes are read on startup. Run NeoRain again (or wait for idle timeout).

---

## 📝 Development

### Build from Source

```bash
# Configure
cmake -B build -G "Visual Studio 17 2022" -A x64

# Build Release
cmake --build build --config Release

# Output
# - build\Release\NeoRain.exe
# - build\Release\NeoRain.scr (copy of .exe)
```

### Code Notes

- **Language**: C++20 (clean, modern syntax)
- **No STL threading**: Single-threaded by design (complexity waits for v2+)
- **WRL ComPtr**: Manages Direct2D/DirectWrite COM object lifetimes
- **Config parsing**: Manual `key=value` lines (deliberately not JSON to avoid dependencies)
- **DPI awareness**: `SetProcessDPIAware()` ensures physical pixel coordinates

---

## ⚖️ License

NeoRain v1 is released under the [MIT License](LICENSE).

---

## 🙋 Contributing

Found a bug or have a feature idea?

1. Check existing [issues](../../issues)
2. Create a new issue with:
   - Description of the problem or feature
   - Your Windows version (Settings > System > About)
   - GPU model (Settings > System > Display > Advanced display settings)
   - Any error messages or screenshots

We review and respond fast!

---

## 📚 See Also

- [QUICKSTART.md](QUICKSTART.md) — Detailed build and installation guide
- [CMakeLists.txt](CMakeLists.txt) — Build configuration
- [Source code](src/) — Well-commented C++ implementation

---

**Enjoy your Matrix rain! 🟢🟢🟢**

*"The digital rain falls, and with it, your screensaver awakens."*
