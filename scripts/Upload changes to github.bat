@echo off
setlocal
for /f "delims=" %%i in ('git -C "%~dp0." rev-parse --show-toplevel 2^>nul') do set "REPO=%%i"
if not defined REPO (echo This script isn't inside the project folder. & pause & exit /b 1)
cd /d "%REPO%"

echo Save and close Word so your latest changes are included, then press a Enter.
pause >nul

git add -A
git diff --cached --quiet
if not errorlevel 1 (echo Nothing new to upload. & pause & exit /b 0)

set "MSG="
set /p "MSG=Git Commit message: "
if not defined MSG set "MSG=Update from %USERNAME%"
setlocal EnableDelayedExpansion
> "%TEMP%\commitmsg.txt" echo(!MSG!
endlocal
git commit -q -F "%TEMP%\commitmsg.txt"
if errorlevel 1 goto failed

git pull --rebase
if errorlevel 1 goto conflict

git push
if errorlevel 1 goto failed

echo.
echo Uploaded.
pause
exit /b 0

:conflict
git rebase --abort >nul 2>&1
echo.
echo Someone else changed the same file since your last fetch.
echo Your work is saved on your computer but NOT uploaded.
echo Don't retry. Message the group first.
pause
exit /b 1

:failed
echo.
echo Upload failed. Screenshot this window and send it to the group.
pause
exit /b 1