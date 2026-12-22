@echo off
setlocal EnableExtensions
title EZEE PORTAL (remote access, private network only)

REM Part 15b.1: starts the backend so a phone on your PRIVATE network (WireGuard VPN or home Wi-Fi) can reach it.
REM The normal launchers (START_EZEE_PORTAL.bat, RUN_EZEE_PORTAL_NO_NODE.bat) stay on this computer only (127.0.0.1) and are not changed.
REM Needed BEFORE you run this file (see docs\user\REMOTE_FA.md):
REM   1. An access token created on this computer (Settings > Remote access).
REM   2. set EZEE_BIND_HOST=10.8.0.1        (the VPN/private address of THIS PC; 0.0.0.0 = every interface, behind your firewall)
REM   3. set EZEE_ALLOWED_HOSTS=127.0.0.1,localhost,10.8.0.1   (the address(es) the phone types in its browser)
REM The portal REFUSES to start when a rule is not met and prints exactly which one. Never forward a port from your router to the internet.

set "EZEE_PORTAL_ROOT=%~dp0"
if "%EZEE_PORTAL_ROOT:~-1%"=="\" set "EZEE_PORTAL_ROOT=%EZEE_PORTAL_ROOT:~0,-1%"
set "BACKEND_DIR=%EZEE_PORTAL_ROOT%\backend"
set "PYTHON_EXE=%BACKEND_DIR%\.venv\Scripts\python.exe"
if not defined EZEE_DATA_DIR set "EZEE_DATA_DIR=%USERPROFILE%\EZEE PORTAL DATA"
set "EZEE_WORKSPACE_ROOT=%EZEE_PORTAL_ROOT%"
set "EZEE_SERVE_UI=true"

if not defined EZEE_BIND_HOST (
  echo [ERROR] EZEE_BIND_HOST is not set. Example: set EZEE_BIND_HOST=10.8.0.1
  echo To use the portal on this computer only, run RUN_EZEE_PORTAL_NO_NODE.bat instead.
  pause
  exit /b 1
)
if not defined EZEE_ALLOWED_HOSTS (
  echo [ERROR] EZEE_ALLOWED_HOSTS is not set. Example: set EZEE_ALLOWED_HOSTS=127.0.0.1,localhost,10.8.0.1
  pause
  exit /b 1
)
if not exist "%PYTHON_EXE%" (
  echo [ERROR] The backend environment is missing. Run RUN_EZEE_PORTAL_NO_NODE.bat once on this computer first.
  pause
  exit /b 1
)
if not exist "%EZEE_PORTAL_ROOT%\frontend\dist\index.html" (
  echo [ERROR] The built UI is missing: "%EZEE_PORTAL_ROOT%\frontend\dist\index.html"
  echo Build it once: cd frontend ^& npm run build
  pause
  exit /b 1
)

echo Starting EZEE PORTAL for the private network on %EZEE_BIND_HOST%:8765  (data: "%EZEE_DATA_DIR%")
echo Phone address: http://%EZEE_BIND_HOST%:8765/   (use the address listed in EZEE_ALLOWED_HOSTS). Press Ctrl+C to stop.
pushd "%BACKEND_DIR%"
"%PYTHON_EXE%" -m uvicorn --app-dir src ezee_portal.main:app --host %EZEE_BIND_HOST% --port 8765
set "RUN_EXIT=%ERRORLEVEL%"
popd
if not "%RUN_EXIT%"=="0" (
  echo.
  echo EZEE PORTAL stopped. If it printed "refuses to start", fix the listed items and run this file again.
  pause
)
exit /b %RUN_EXIT%
