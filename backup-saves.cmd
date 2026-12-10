@echo off
setlocal
set "PATH=C:\Users\LOQ\tools\git\cmd;%PATH%"
set "LIVE=D:\Games\Larp\data\7952987A"
set "DEST=%~dp0"
if "%DEST:~-1%"=="\" set "DEST=%DEST:~0,-1%"

if not exist "%LIVE%\saves" (
    echo Live save folder not found: %LIVE%
    pause
    exit /b 1
)

echo Syncing live saves from %LIVE% ...
robocopy "%LIVE%\saves" "%DEST%\saves" /MIR /NFL /NDL /NJH /NJS /NP >nul
if errorlevel 8 (echo Failed to sync saves.& pause & exit /b 1)
robocopy "%LIVE%\storage" "%DEST%\storage" /MIR /NFL /NDL /NJH /NJS /NP >nul
if errorlevel 8 (echo Failed to sync storage.& pause & exit /b 1)
if exist "%LIVE%\settings.ini" copy /y "%LIVE%\settings.ini" "%DEST%\settings.ini" >nul
if exist "%LIVE%\menu_style.ini" copy /y "%LIVE%\menu_style.ini" "%DEST%\menu_style.ini" >nul

powershell -NoProfile -ExecutionPolicy Bypass -File "%DEST%\update-save-readme.ps1"
cd /d "%DEST%"
git add README.md saves/ storage/ settings.ini menu_style.ini backup-saves.cmd update-save-readme.ps1
git diff --cached --quiet && (echo No save changes to back up. & pause & exit /b 0)
git commit -m "Save backup %DATE% %TIME%"
git push origin main
echo.
echo Backup pushed to private repo https://github.com/sizzlins/gta6-saves
pause
