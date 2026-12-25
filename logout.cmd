@echo off
rem Run before leaving a shared PC: deletes the GitHub login saved by this project.
if exist "%~dp0.tools\credentials" rmdir /s /q "%~dp0.tools\credentials"
if exist "%~dp0.tools\credentials" (
    echo FAILED: could not delete .tools\credentials
    exit /b 1
)
echo GitHub login removed. Also sign out of github.com in the browser.
