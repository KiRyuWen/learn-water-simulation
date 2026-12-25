@echo off
rem Opens a shell in the project root with the portable tools on PATH (this window only).
cd /d "%~dp0.."
set "PATH=%CD%\.tools\git\cmd;%CD%\.tools\cmake\bin;%CD%\.tools\ninja;%CD%\.tools\w64devkit\bin;%PATH%"
powershell -NoLogo -NoExit -ExecutionPolicy Bypass
