@echo off
REM Toggle Script between Normal Windows Desktop and Hyprland-style Tiling Mode

tasklist /FI "IMAGENAME eq glazewm.exe" 2>NUL | find /I /N "glazewm.exe">NUL
if "%ERRORLEVEL%"=="0" (
    echo [INFO] Stopping GlazeWM and Zebar (Switching to Normal Windows Mode)...
    taskkill /F /IM glazewm.exe >nul 2>&1
    taskkill /F /IM zebar.exe >nul 2>&1
    echo [DONE] Switched back to normal Windows desktop!
) else (
    echo [INFO] Starting GlazeWM & Zebar Status Bar (Hyprland Tiling Mode)...
    start "" glazewm
    start "" zebar
    echo [DONE] Tiling desktop mode activated!
)
timeout /t 2 >nul
