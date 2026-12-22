@echo off
powershell.exe -NoProfile -Command "$s=(New-Object -ComObject WScript.Shell).CreateShortcut([Environment]::GetFolderPath('Desktop')+'\EZEE PORTAL.lnk'); $s.TargetPath='%~dp0EZEE_DESKTOP_LATEST.bat'; $s.WorkingDirectory='%~dp0.'; $s.IconLocation='%~dp0desktop\src-tauri\icons\icon.ico'; $s.Save()"
if errorlevel 1 (echo FAIL) else (echo OK: shortcut "EZEE PORTAL" is on your desktop.)
pause
