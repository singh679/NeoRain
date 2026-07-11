@echo off
REM NeoRain v1 — Install as Windows Screensaver
REM Right-click this and select "Run as administrator"

setlocal enabledelayedexpansion

title NeoRain v1 Installation

REM Check if running as administrator
net session >nul 2>&1
if errorlevel 1 (
    echo.
    echo ========================================
    echo   ERROR: Administrator Rights Required
    echo ========================================
    echo.
    echo This script must run as Administrator!
    echo.
    echo Right-click this file and select:
    echo   "Run as administrator"
    echo.
    pause
    exit /b 1
)

REM Check if NeoRain.scr exists
if not exist "build\Release\NeoRain.scr" (
    echo.
    echo ========================================
    echo   ERROR: NeoRain.scr Not Found
    echo ========================================
    echo.
    echo Did you run build.bat first?
    echo.
    echo Steps:
    echo   1. Double-click build.bat
    echo   2. Wait for "BUILD SUCCESSFUL!"
    echo   3. Then run this script again
    echo.
    pause
    exit /b 1
)

echo.
echo ========================================
echo   Installing NeoRain as Screensaver
echo ========================================
echo.
echo Installing to C:\Windows\System32\...

copy /Y "build\Release\NeoRain.scr" "C:\Windows\System32\NeoRain.scr"

if errorlevel 1 (
    echo.
    echo ERROR: Installation failed!
    echo Make sure you ran this as Administrator
    echo.
    pause
    exit /b 1
)

echo Success!
echo.
echo ========================================
echo   Installation Complete!
echo ========================================
echo.
echo Your screensaver has been installed.
echo.
echo NEXT STEPS:
echo.
echo [1] Open Windows Settings
echo     Press Windows key + I
echo.
echo [2] Navigate to:
echo     Personalization ^> Lock screen ^> Screen saver settings
echo.
echo [3] In the "Screen saver" dropdown, select "NeoRain"
echo.
echo [4] Set wait time (recommended: 5-10 minutes)
echo.
echo [5] Click "Preview" to test
echo.
echo [6] Click "Apply" and "OK"
echo.
echo Your Matrix rain screensaver is now active!
echo It will trigger automatically when your PC is idle.
echo.
echo To customize: Edit %%APPDATA%%\NeoRain\config.txt
echo.
pause
