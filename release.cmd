@echo off
rem Clean build, run all tests, package and verify the release, and leave a ready-to-run dist\PrintShift.exe.
setlocal
cd /d "%~dp0"
where python.exe >nul 2>nul
if errorlevel 1 (
  echo Python 3.10 or newer is required for packaging.
  exit /b 1
)
if exist build rmdir /s /q build
if exist build (
  echo Could not delete the build folder. Exit PrintShift if it is running from build\Release and try again.
  exit /b 1
)
if exist dist rmdir /s /q dist
call "%~dp0build.cmd"
if errorlevel 1 exit /b 1
python scripts\package.py --binary build\Release\PrintShift.exe --output dist
if errorlevel 1 exit /b 1
python scripts\package.py --verify-only --output dist
if errorlevel 1 exit /b 1
copy /y build\Release\PrintShift.exe dist\PrintShift.exe >nul
if errorlevel 1 exit /b 1
set /p VERSION=<VERSION
echo.
echo Ready: dist\PrintShift.exe ^(v%VERSION%^)
echo Share: dist\PrintShift-v%VERSION%-windows-x64.zip
