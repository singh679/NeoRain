# NeoRain v1 — Quick Start Guide

Your Matrix-style digital rain screensaver is ready to build and install!

## ⚡ TL;DR (3 Steps)

1. **Install prerequisite**: Download [Visual Studio 2022 Community](https://visualstudio.microsoft.com/downloads/) with "Desktop development with C++" workload

2. **Build**: Double-click `build.bat` in this folder

3. **Install & Activate**:
   - Right-click `install.bat` → "Run as administrator"
   - Open Settings → Personalization → Lock screen → Screen saver settings
   - Select "NeoRain" from the dropdown
   - Click "Preview" to test
   - Set wait time and click "Apply"

Done! Your screensaver is now active. 🎉

---

## Prerequisites

You need **Visual Studio 2022 Community** (free) with the **"Desktop development with C++"** workload.

This gives you:
- MSVC compiler
- CMake (v3.20+)
- Windows SDK
- All dependencies

### Download & Install

1. Go to [visualstudio.microsoft.com/downloads/](https://visualstudio.microsoft.com/downloads/)
2. Click **"Download"** under "Community"
3. Run the installer
4. When it asks for workloads, check **"Desktop development with C++"**
5. Click "Install"

Alternatively: Use **"Build Tools for Visual Studio 2022"** (lighter, no IDE).

---

## Building

### Step 1: Run Build Script

Double-click **`build.bat`** in this folder.

You'll see:
```
[1/2] Configuring CMake...
[2/2] Building Release...
BUILD SUCCESSFUL!
```

Output files are created in `build\Release\`:
- `NeoRain.exe` — The screensaver app
- `NeoRain.scr` — The screensaver file

### Step 2: Test It

```powershell
cd build\Release
.\NeoRain.exe
```

You should see:
- **Black screen** with **green falling glyphs** (Matrix rain)
- Move your mouse or press any key to exit
- If you see this, it works! ✅

### Troubleshooting Build

**"CMake not found"**
- Install Visual Studio 2022 Community as described above
- Make sure to select "Desktop development with C++"

**"Visual Studio 17 2022" not found**
- Run the Visual Studio installer and add the C++ workload

**Other compilation errors**
- Paste the error message in the repo's Issues tab

---

## Installing as Your Windows Screensaver

Once you've tested and confirmed it works:

### Step 1: Run Installation Script

Right-click **`install.bat`** → Select **"Run as administrator"**

You'll see:
```
Installing to C:\Windows\System32\...
Success!
Installation Complete!
```

### Step 2: Activate in Windows

1. Open **Windows Settings** (Win+I)
2. Go to **Personalization** → **Lock screen** → **Screen saver settings**
3. In the **"Screen saver"** dropdown, select **"NeoRain"**
4. Set the **wait time** (e.g., 5-10 minutes)
5. Click **"Preview"** to see it in action
6. Click **"Apply"** and **"OK"**

### Step 3: You're Done!

Your screensaver will now:
- Activate automatically after the idle time you set
- Display the Matrix rain effect across all connected monitors
- Exit when you move the mouse, click, or press any key

---

## Customization

Settings are stored in: `%APPDATA%\NeoRain\config.txt`

First run creates this file with defaults. Edit it with Notepad to customize:

```ini
# Appearance
fontFamily=Consolas
fontSize=18
cellWidth=14
cellHeight=20

# Colors (R,G,B format, 0-255)
headColor=200,255,210        # Bright head of the rain
trailColor=20,200,90         # Main trail color
bgColor=0,0,0                # Background (black)

# Simulation
minSpeed=6                   # Slowest columns (rows/second)
maxSpeed=18                  # Fastest columns
minTrailLength=8             # Shortest trail (rows)
maxTrailLength=28            # Longest trail (rows)
density=0.85                 # 0-1, how much of screen rains
glyphChangeChance=0.02       # Flicker effect

# Performance
targetFps=60                 # Frame rate

# Glyph set (characters used)
glyphSet=0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ...
```

Changes take effect the next time NeoRain runs.

### Example Customizations

**Slower, more dramatic rain:**
```ini
minSpeed=2
maxSpeed=8
maxTrailLength=50
```

**Bright cyan instead of green:**
```ini
trailColor=0,255,255
```

**More coverage:**
```ini
density=0.95
```

---

## Command-Line Options

You can also run NeoRain manually:

```powershell
# Run fullscreen across all monitors
NeoRain.exe /s

# Preview mode (small window)
NeoRain.exe /p 12345

# Open settings file in Notepad
NeoRain.exe /c

# Just the executable (same as /s)
NeoRain.exe
```

Any key, mouse click, or significant mouse movement exits the screensaver.

---

## Multi-Monitor Support

NeoRain automatically:
- Detects all connected monitors
- Runs one rain simulation per monitor
- Each column falls independently

The effect looks seamless across your entire display setup.

---

## Uninstalling

To remove NeoRain as your screensaver:

1. Open **Settings** → **Personalization** → **Lock screen** → **Screen saver settings**
2. Select a different screensaver from the dropdown (e.g., "None" or "Bubbles")
3. Click "Apply" and "OK"

To remove the screensaver file:
```powershell
# Run PowerShell as Administrator
Remove-Item C:\Windows\System32\NeoRain.scr
```

---

## Architecture

NeoRain is built with:
- **C++20** — Modern, clean code
- **Direct2D + DirectWrite** — Hardware-accelerated 2D graphics
- **Windows SDK only** — Zero external dependencies

Code structure:
- `App` — Main loop and window management
- `ScreensaverWindow` — One HWND per monitor
- `MatrixField` — Rain simulation (independent columns)
- `RainRenderer` — Direct2D drawing
- `Config` — Settings management
- `MonitorManager` — Multi-monitor support

---

## Roadmap

v1 (current) features:
- ✅ Matrix rain effect
- ✅ Multi-monitor support
- ✅ Plain-text config file
- ✅ Installable `.scr` screensaver

Future versions:
- v1.1 — Native settings dialog + more themes (Binary, Hacker, Greek)
- v2 — Audio reactivity, GIF/video backgrounds, particles
- v3 — Custom themes, plugin interface
- v4 — Recording (MP4/GIF), Linux support

---

## Troubleshooting

### Build Issues

**"CMake not found"**
→ Install Visual Studio 2022 Community with C++ workload

**"Build failed" (various errors)**
→ Create an issue in the repo with the error message — we'll debug it fast

### Runtime Issues

**Black screen (no glyphs falling)**
→ Normal for first run. Move your mouse to exit. If glyphs don't appear on second run, your GPU may not support Direct2D (rare on modern Windows)

**Screensaver won't trigger on idle**
→ Did you activate it in Settings? Make sure you copied `NeoRain.scr` to `C:\Windows\System32`

**"install.bat won't run"**
→ Right-click it and select "Run as administrator"

**Settings changes not taking effect**
→ Run NeoRain again (changes are read on startup)

---

## Support

If you hit issues:

1. Check the [Troubleshooting](#troubleshooting) section above
2. Create an [issue](../../issues) in the repo with:
   - The error message or screenshot
   - Your Windows version (Settings → System → About)
   - Your GPU model (Settings → System → Display → Advanced display settings)

---

**Enjoy your Matrix rain! 🟢🟢🟢**
