@echo off
setlocal
for /f "delims=" %%i in ('git -C "%~dp0." rev-parse --show-toplevel 2^>nul') do set "REPO=%%i"
if not defined REPO (echo This script isn't inside the project folder. & pause & exit /b 1)
cd /d "%REPO%"

echo Close Word and any open project files, then press Enter.
pause >nul

git pull --rebase --autostash
if errorlevel 1 (
    git rebase --abort >nul 2>&1
    echo.
    echo Fetch failed. Nothing has been lost. Screenshot this window and send it to the group.
    pause
    exit /b 1
)
echo.
echo Up to date.
pause