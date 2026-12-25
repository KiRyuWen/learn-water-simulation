@echo off
rem Builds the project and starts it. "run.cmd build" only builds.
cd /d "%~dp0"
set "PATH=%CD%\.tools\git\cmd;%CD%\.tools\cmake\bin;%CD%\.tools\ninja;%CD%\.tools\w64devkit\bin;%PATH%"
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=RelWithDebInfo || goto failed
cmake --build build || goto failed
if "%~1"=="build" exit /b 0
build\water.exe || goto failed
exit /b 0

:failed
echo FAILED, see the messages above.
pause
exit /b 1
