@echo off
setlocal EnableExtensions
title EZEE PORTAL Install Autostart
REM Optional. Creates one shortcut in your Windows Startup folder. Nothing is installed system-wide.
set "EZEE_PORTAL_ROOT=%~dp0"
if "%EZEE_PORTAL_ROOT:~-1%"=="\" set "EZEE_PORTAL_ROOT=%EZEE_PORTAL_ROOT:~0,-1%"
REM Use the same data folder as START_EZEE_PORTAL.bat (single source of truth: its set "EZEE_DATA_DIR=..." line).
if not defined EZEE_DATA_DIR set "EZEE_DATA_DIR=D:\EZEE PORTAL DATA"
for /f "usebackq delims=" %%L in (`findstr /B /C:"set \"EZEE_DATA_DIR=" "%EZEE_PORTAL_ROOT%\START_EZEE_PORTAL.bat"`) do %%L
if not exist "%EZEE_PORTAL_ROOT%\tools\launcher.ps1" (
  echo [ERROR] Launcher helper not found: "%EZEE_PORTAL_ROOT%\tools\launcher.ps1"
  pause
  exit /b 1
)
echo This will start EZEE PORTAL (minimized, without opening the browser) every time you sign in to Windows.
choice /C YN /N /M "Create the autostart shortcut? [Y/N] "
if errorlevel 2 (
  echo Cancelled. Nothing was changed.
  pause
  exit /b 0
)
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%EZEE_PORTAL_ROOT%\tools\launcher.ps1" -Action autostart-install -Root "%EZEE_PORTAL_ROOT%" -DataDir "%EZEE_DATA_DIR%"
set "LAUNCHER_EXIT=%ERRORLEVEL%"
echo.
pause
exit /b %LAUNCHER_EXIT%
