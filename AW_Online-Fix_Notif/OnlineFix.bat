@echo off
:: This title helps you find the process in Task Manager
title OnlineFix_Sync_Service

setlocal enabledelayedexpansion

:: --- SINGLE INSTANCE CHECK ---
:: Uses WMIC to check if another process with this script's name is already running.
set "scriptName=%~nx0"
set "count=0"

for /f "tokens=1" %%A in ('wmic process where "name='cmd.exe' and commandline like '%%%scriptName%%%' " get processid ^| findstr /r "[0-9]"') do (
    set /a count+=1
)

:: If count is greater than 2 (one for the process, one for the WMI query itself), exit.
if %count% gtr 2 (
    echo [ERROR] Another instance of OnlineFix_Sync_Service is already running.
    timeout /t 3
    exit
)
:: -----------------------------

:LOOP
:: Get the absolute path of the folder containing this .bat
set "parentDir=%~dp0"

:: Loop through every folder inside OnlineFix
for /d %%F in ("%parentDir%*") do (
    set "folderName=%%~nxF"
    set "fullFolderPath=%%~fF"

    :: Numeric check: Strip digits. If nothing remains, it's a Game ID folder.
    set "checkNum="
    for /f "delims=0123456789" %%a in ("!folderName!") do set "checkNum=%%a"

    if not defined checkNum (
        set "sourceFile=!fullFolderPath!\Stats\Achievements.ini"
        set "targetFile=!fullFolderPath!\Achievements.ini"

        if exist "!sourceFile!" (
            set "doCopy=0"
            if not exist "!targetFile!" (
                set "doCopy=1"
            ) else (
                fc /b "!sourceFile!" "!targetFile!" >nul
                if errorlevel 1 set "doCopy=1"
            )

            if "!doCopy!"=="1" (
                :: Push content and refresh timestamp to trigger watcher
                type "!sourceFile!" > "!targetFile!"
                copy /b "!targetFile!" +,, >nul
                echo [%TIME%] [UPDATED] !folderName!
            )
        )
    )
)

:: CLEANUP: Remove accidental Achievements.ini from the root folder
if exist "%parentDir%Achievements.ini" (
    del /f /q "%parentDir%Achievements.ini"
)

:: Wait 3 seconds before the next scan
timeout /t 3 /nobreak >nul
goto LOOP