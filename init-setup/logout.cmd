@echo off
rem Run before leaving a shared PC: deletes the GitHub login saved by this project.
set "cred=%~dp0..\.tools\credentials"
if exist "%cred%" rmdir /s /q "%cred%"
if exist "%cred%" (
    echo FAILED: could not delete .tools\credentials
    pause
    exit /b 1
)
echo GitHub login removed. Also sign out of github.com in the browser.
