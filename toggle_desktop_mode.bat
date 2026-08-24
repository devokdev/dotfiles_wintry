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
    echo [INFO] Starting GlazeWM and Zebar in background...
    if exist %GLAZE_EXE% (
        start /B "" %GLAZE_EXE% >nul 2>&1
    ) else (
        start /B "" glazewm >nul 2>&1
    )
    if exist %ZEBAR_EXE% (
        start /B "" %ZEBAR_EXE% >nul 2>&1
    )
    echo [DONE] Tiling desktop mode activated!
)

timeout /t 1 >nul
