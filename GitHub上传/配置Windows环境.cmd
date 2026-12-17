@echo off
setlocal
set "CONFIG=%APPDATA%\Blackmagic Design\DaVinci Resolve\Support\Fusion\Scripts\Utility\.subfix_support\configure_windows.ps1"
if not exist "%CONFIG%" set "CONFIG=%~dp0.subfix_support\configure_windows.ps1"
powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%CONFIG%"
pause
