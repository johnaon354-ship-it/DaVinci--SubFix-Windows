@echo off
powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%~dp0.subfix_support\install_windows.ps1"
if %errorlevel% neq 0 (
  echo Installation failed. See the error above.
  pause
  exit /b 1
)
powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%~dp0.subfix_support\ensure_dependencies_windows.ps1"
if %errorlevel% neq 0 (
  echo SubFix is installed, but Python or FFmpeg still needs attention. See the message above.
  pause
  exit /b 1
)
pause
