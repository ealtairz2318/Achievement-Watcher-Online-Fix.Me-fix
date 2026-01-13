@echo off
setlocal

:: Define the specific file paths
set "FILE1=C:\Users\Public\Documents\OnlineFix\OnlineFix.bat"
set "FILE2=C:\Users\%USERNAME%\AppData\Roaming\Microsoft\Windows\Start Menu\Programs\Startup\InvisibleLaunch.vbs"

echo --- Safe Uninstaller ---

:: Kill processes first so files aren't "in use"
taskkill /F /IM wscript.exe /T >nul 2>&1
taskkill /F /IM cmd.exe /FI "WINDOWTITLE eq OnlineFix*" >nul 2>&1

:: Delete ONLY the specific files
if exist "%FILE1%" del /f /q "%FILE1%"
if exist "%FILE2%" del /f /q "%FILE2%"

echo Cleanup complete. Folders were NOT moved or deleted.
pause