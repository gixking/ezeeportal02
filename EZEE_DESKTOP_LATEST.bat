@echo off
title EZEE PORTAL (latest)
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0tools\desktop_latest.ps1" %*
if errorlevel 1 pause
