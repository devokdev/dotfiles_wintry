@echo off
setlocal

set GLAZE_EXE="C:\Users\karta\AppData\Local\Microsoft\WinGet\Packages\glzr-io.glazewm_Microsoft.Winget.Source_8wekyb3d8bbwe\glazewm.exe"
set ZEBAR_EXE="C:\Program Files\glzr.io\Zebar\zebar.exe"

tasklist /FI "IMAGENAME eq glazewm.exe" 2>NUL | find /I /N "glazewm.exe">NUL
if "%ERRORLEVEL%"=="0" (
    echo [INFO] Stopping GlazeWM and Zebar...
    taskkill /F /IM glazewm.exe >nul 2>&1
    taskkill /F /IM zebar.exe >nul 2>&1
    echo [DONE] Switched back to normal Windows desktop!
) else (
    echo [INFO] Starting GlazeWM and Zebar...
    if exist %GLAZE_EXE% (
        start "" %GLAZE_EXE%
    ) else (
        start "" glazewm
    )
    if exist %ZEBAR_EXE% (
        start "" %ZEBAR_EXE%
    )
    echo [DONE] Tiling desktop mode activated!
)

timeout /t 2 >nul
