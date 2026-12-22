@echo off
setlocal EnableExtensions
title EZEE PORTAL (single process, no Node.js)

REM Part 13c.2: runs the backend ONLY. The backend serves the built UI (frontend\dist) at http://127.0.0.1:8765/ because
REM EZEE_SERVE_UI=true. No Node.js, npm or Vite is needed (or started). Close this window or press Ctrl+C to stop.
REM Data folder: set EZEE_DATA_DIR yourself before running to reuse an existing one; otherwise "%USERPROFILE%\EZEE PORTAL DATA".

set "EZEE_PORTAL_ROOT=%~dp0"
if "%EZEE_PORTAL_ROOT:~-1%"=="\" set "EZEE_PORTAL_ROOT=%EZEE_PORTAL_ROOT:~0,-1%"
set "BACKEND_DIR=%EZEE_PORTAL_ROOT%\backend"
set "PYTHON_EXE=%BACKEND_DIR%\.venv\Scripts\python.exe"
if not defined EZEE_DATA_DIR set "EZEE_DATA_DIR=%USERPROFILE%\EZEE PORTAL DATA"
set "EZEE_WORKSPACE_ROOT=%EZEE_PORTAL_ROOT%"
set "EZEE_SERVE_UI=true"
set "PORTAL_URL=http://127.0.0.1:8765/"

if not exist "%BACKEND_DIR%\src\ezee_portal\main.py" (
  echo [ERROR] Backend source not found: "%BACKEND_DIR%\src\ezee_portal\main.py"
  pause
  exit /b 1
)
if not exist "%EZEE_PORTAL_ROOT%\frontend\dist\index.html" (
  echo [ERROR] The built UI is missing: "%EZEE_PORTAL_ROOT%\frontend\dist\index.html"
  echo This folder is not a release build. Use START_EZEE_PORTAL.bat, or build the UI once: cd frontend ^& npm run build
  pause
  exit /b 1
)
if not exist "%EZEE_DATA_DIR%" (
  mkdir "%EZEE_DATA_DIR%" 2>nul
  if errorlevel 1 (
    echo [ERROR] Cannot create data directory "%EZEE_DATA_DIR%". Set EZEE_DATA_DIR to a folder you can write to.
    pause
    exit /b 1
  )
)

REM Already running? Then just open it.
curl.exe --silent --fail --noproxy "*" --max-time 2 "http://127.0.0.1:8765/health" >nul 2>&1
if not errorlevel 1 (
  echo EZEE PORTAL is already running. Opening %PORTAL_URL%
  start "" "%PORTAL_URL%"
  exit /b 0
)

REM First run: create the backend environment (needs Python 3.11+ and internet once).
if not exist "%PYTHON_EXE%" (
  where py.exe >nul 2>&1
  if errorlevel 1 (
    echo [ERROR] Python Launcher not found. Install Python 3.11 or newer, then run this file again.
    pause
    exit /b 1
  )
  py -3 -c "import sys; raise SystemExit(0 if sys.version_info >= (3,11) else 1)" >nul 2>&1
  if errorlevel 1 (
    echo [ERROR] Python 3.11 or newer is required.
    pause
    exit /b 1
  )
  echo Creating the backend Python environment. This happens once and needs internet...
  py -3 -m venv "%BACKEND_DIR%\.venv"
  if errorlevel 1 (
    echo [ERROR] Could not create the backend virtual environment.
    pause
    exit /b 1
  )
  pushd "%BACKEND_DIR%"
  "%PYTHON_EXE%" -m pip install --upgrade pip
  "%PYTHON_EXE%" -m pip install -e .
  if errorlevel 1 (popd & echo [ERROR] Backend dependency installation failed.& pause & exit /b 1)
  popd
)

"%PYTHON_EXE%" -c "import fastapi,uvicorn,httpx,socksio" >nul 2>&1
if errorlevel 1 (
  echo Installing or repairing backend dependencies...
  pushd "%BACKEND_DIR%"
  "%PYTHON_EXE%" -m pip install -e .
  if errorlevel 1 (popd & echo [ERROR] Backend dependency installation failed.& pause & exit /b 1)
  popd
)

echo Starting EZEE PORTAL at %PORTAL_URL%  (data: "%EZEE_DATA_DIR%")
echo Keep this window open. Press Ctrl+C to stop.
start "EZEE open browser" /min cmd /c "ping -n 6 127.0.0.1 >nul & explorer %PORTAL_URL%"
pushd "%BACKEND_DIR%"
"%PYTHON_EXE%" -m uvicorn --app-dir src ezee_portal.main:app --host 127.0.0.1 --port 8765
set "RUN_EXIT=%ERRORLEVEL%"
popd
if not "%RUN_EXIT%"=="0" (
  echo.
  echo EZEE PORTAL stopped with an error. If you saw "10048" or "address already in use", port 8765 is taken by another program.
  pause
)
exit /b %RUN_EXIT%
