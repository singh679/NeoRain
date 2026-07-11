@echo off
REM NeoRain v1 — One-Click Build Script
REM Run this to compile NeoRain.exe and NeoRain.scr

setlocal enabledelayedexpansion

echo.
echo ========================================
echo   NeoRain v1 Build Script
echo ========================================
echo.

REM Check if CMake is available
cmake --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: CMake not found!
    echo.
    echo Please install Visual Studio 2022 Community with:
    echo   - "Desktop development with C++" workload
    echo.
    echo Download: https://visualstudio.microsoft.com/downloads/
    echo.
    pause
    exit /b 1
)

REM Configure
echo [1/2] Configuring CMake...
cmake -B build -G "Visual Studio 17 2022" -A x64
if errorlevel 1 (
    echo ERROR: CMake configuration failed!
    pause
    exit /b 1
)

REM Build
echo.
echo [2/2] Building Release...
cmake --build build --config Release
if errorlevel 1 (
    echo ERROR: Build failed!
    pause
    exit /b 1
)

REM Summary
echo.
echo ========================================
echo   BUILD SUCCESSFUL!
echo ========================================
echo.
echo Output files:
echo   Executable:  build\Release\NeoRain.exe
echo   Screensaver: build\Release\NeoRain.scr
echo.
echo NEXT STEPS:
echo.
echo [1] Test the screensaver:
echo     cd build\Release
echo     NeoRain.exe
echo     (Move mouse or press any key to exit)
echo.
echo [2] Install as your Windows screensaver:
echo     Right-click install.bat
echo     Select "Run as administrator"
echo.
echo ========================================
echo.
pause
