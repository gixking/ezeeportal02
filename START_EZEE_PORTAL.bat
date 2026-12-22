@echo off
setlocal EnableExtensions
title EZEE PORTAL Launcher

REM Part 13b.1: port checks, single-instance guard, PID files, readiness wait and launcher.log live in tools\launcher.ps1.
set "EZEE_AUTOSTART="
if /I "%~1"=="autostart" set "EZEE_AUTOSTART=1"

REM Place this launcher in the EZEE PORTAL project root (normally C:\EZEE PORTAL).
set "EZEE_PORTAL_ROOT=%~dp0"
if "%EZEE_PORTAL_ROOT:~-1%"=="\" set "EZEE_PORTAL_ROOT=%EZEE_PORTAL_ROOT:~0,-1%"
set "BACKEND_DIR=%EZEE_PORTAL_ROOT%\backend"
set "FRONTEND_DIR=%EZEE_PORTAL_ROOT%\frontend"
set "PYTHON_EXE=%BACKEND_DIR%\.venv\Scripts\python.exe"
set "EZEE_DATA_DIR=D:\EZEE PORTAL DATA"
set "EZEE_WORKSPACE_ROOT=%EZEE_PORTAL_ROOT%"
set "EZEE_COMFYUI_ROOT="
set "EZEE_COMFYUI_URL=http://127.0.0.1:8188"

if not exist "%BACKEND_DIR%\src\ezee_portal\main.py" (
  echo [ERROR] Backend source not found: "%BACKEND_DIR%\src\ezee_portal\main.py"
  pause
  exit /b 1
)
if not exist "%FRONTEND_DIR%\package.json" (
  echo [ERROR] Frontend package.json not found: "%FRONTEND_DIR%\package.json"
  pause
  exit /b 1
)
if not exist "%EZEE_DATA_DIR%" (
  mkdir "%EZEE_DATA_DIR%" 2>nul
  if errorlevel 1 (
    echo [ERROR] Cannot create data directory "%EZEE_DATA_DIR%".
    echo Check that drive D: exists or edit EZEE_DATA_DIR in this launcher.
    pause
    exit /b 1
  )
)

REM Optional ComfyUI root; Agent exposes it only if this folder exists.
if exist "C:\AI_Tools\ComfyUI_windows_portable\" set "EZEE_COMFYUI_ROOT=C:\AI_Tools\ComfyUI_windows_portable"

where node.exe >nul 2>&1
if errorlevel 1 (
  echo [ERROR] Node.js was not found in PATH. Install the current Node.js LTS and reopen this launcher.
  pause
  exit /b 1
)
where npm.cmd >nul 2>&1
if errorlevel 1 (
  echo [ERROR] npm was not found in PATH. Reinstall Node.js LTS with npm enabled.
  pause
  exit /b 1
)

REM Create the expected backend environment if it is missing.
if not exist "%PYTHON_EXE%" (
  where py.exe >nul 2>&1
  if errorlevel 1 (
    echo [ERROR] Backend virtualenv is missing and Python Launcher was not found.
    echo Install Python 3.11+, then run this launcher again.
    pause
    exit /b 1
  )
  py -3 -c "import sys; raise SystemExit(0 if sys.version_info >= (3,11) else 1)" >nul 2>&1
  if errorlevel 1 (
    echo [ERROR] Python 3.11 or newer is required. Install Python 3.11+ and retry.
    pause
    exit /b 1
  )
  echo Creating backend Python environment...
  py -3 -m venv "%BACKEND_DIR%\.venv"
  if errorlevel 1 (
    echo [ERROR] Could not create backend virtual environment.
    pause
    exit /b 1
  )
  echo Installing EZEE PORTAL backend dependencies...
  pushd "%BACKEND_DIR%"
  "%PYTHON_EXE%" -m pip install --upgrade pip
  if errorlevel 1 (popd & echo [ERROR] pip upgrade failed.& pause & exit /b 1)
  "%PYTHON_EXE%" -m pip install -e .
  if errorlevel 1 (popd & echo [ERROR] Backend dependency installation failed.& pause & exit /b 1)
  popd
)

REM Ensure the selected backend interpreter meets the project minimum version.
"%PYTHON_EXE%" -c "import sys; raise SystemExit(0 if sys.version_info >= (3,11) else 1)" >nul 2>&1
if errorlevel 1 (
  echo [ERROR] The backend virtualenv uses Python older than 3.11. Recreate backend\.venv with Python 3.11+.
  pause
  exit /b 1
)

REM Ensure the backend package and the SOCKS extra used by the Proxy test are installed.
"%PYTHON_EXE%" -c "import fastapi,uvicorn,httpx,socksio" >nul 2>&1
if errorlevel 1 (
  echo Installing or repairing backend dependencies...
  pushd "%BACKEND_DIR%"
  "%PYTHON_EXE%" -m pip install -e .
  if errorlevel 1 (popd & echo [ERROR] Backend dependency installation failed.& pause & exit /b 1)
  popd
)

REM Install frontend packages only when Vite is not present.
if not exist "%FRONTEND_DIR%\node_modules\vite\bin\vite.js" (
  echo Installing frontend dependencies. This may take a few minutes...
  pushd "%FRONTEND_DIR%"
  if exist "package-lock.json" (
    call npm.cmd ci
  ) else (
    call npm.cmd install
  )
  if errorlevel 1 (popd & echo [ERROR] Frontend dependency installation failed.& pause & exit /b 1)
  popd
)

if not exist "%EZEE_PORTAL_ROOT%\tools\launcher.ps1" (
  echo [ERROR] Launcher helper not found: "%EZEE_PORTAL_ROOT%\tools\launcher.ps1"
  if not defined EZEE_AUTOSTART pause
  exit /b 1
)

set "LAUNCHER_FLAGS="
if defined EZEE_AUTOSTART set "LAUNCHER_FLAGS=-NoBrowser"
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%EZEE_PORTAL_ROOT%\tools\launcher.ps1" -Action start -Root "%EZEE_PORTAL_ROOT%" -DataDir "%EZEE_DATA_DIR%" %LAUNCHER_FLAGS%
set "LAUNCHER_EXIT=%ERRORLEVEL%"
echo.
if not "%LAUNCHER_EXIT%"=="0" (
  echo EZEE PORTAL did not start cleanly. Details: "%EZEE_DATA_DIR%\logs\launcher.log"
)
if not defined EZEE_AUTOSTART pause
exit /b %LAUNCHER_EXIT%
