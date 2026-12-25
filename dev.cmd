@echo off
rem Opens a shell with the portable tools on PATH (this window only).
set "PATH=%~dp0.tools\git\cmd;%~dp0.tools\cmake\bin;%~dp0.tools\ninja;%~dp0.tools\w64devkit\bin;%PATH%"
cd /d "%~dp0"
powershell -NoLogo -NoExit -ExecutionPolicy Bypass
