@echo off
setlocal enabledelayedexpansion

:: Define Source and Destinations
set "ZIP_FILE=Files.zip"
set "FILE1=OnlineFix.bat"
set "FILE2=InvisibleLaunch.vbs"
set "DEST1=C:\Users\Public\Documents\OnlineFix"
set "DEST2=C:\Users\%USERNAME%\AppData\Roaming\Microsoft\Windows\Start Menu\Programs\Startup"
set "LOG_FILE=%~dp0deployment_log.txt"

:: Create Log Header
echo ======================================== >> "%LOG_FILE%"
echo Deployment Started: %date% %time% >> "%LOG_FILE%"

:: Ensure Destinations exist
if not exist "%DEST1%" (
    mkdir "%DEST1%"
    echo [%time%] Created directory %DEST1% >> "%LOG_FILE%"
)
if not exist "%DEST2%" (
    mkdir "%DEST2%"
    echo [%time%] Created directory %DEST2% >> "%LOG_FILE%"
)

if not exist "%ZIP_FILE%" (
    echo [ERROR] %ZIP_FILE% missing. >> "%LOG_FILE%"
    echo %ZIP_FILE% not found!
    pause
    exit /b
)

echo Processing Files...
echo ---------------------------------------

:: --- Process File 1 ---
if exist "%DEST1%\%FILE1%" (
    echo [PROMPT] %FILE1% exists in Public Documents.
    echo Overwrite %FILE1%?
    choice /c YN /m "Press Y for Yes, N for No"
    if errorlevel 2 (
        echo [%time%] User chose NOT to overwrite %FILE1% >> "%LOG_FILE%"
        echo [SKIPPED] Kept existing %FILE1%.
    ) else (
        tar -xf "%ZIP_FILE%" -C "%DEST1%" "%FILE1%"
        echo [%time%] Overwrote %FILE1% in %DEST1% >> "%LOG_FILE%"
        echo [SUCCESS] %FILE1% overwritten.
    )
) else (
    tar -xf "%ZIP_FILE%" -C "%DEST1%" "%FILE1%"
    echo [%time%] Extracted %FILE1% to %DEST1% >> "%LOG_FILE%"
    echo [SUCCESS] %FILE1% deployed.
)

:: --- Process File 2 ---
if exist "%DEST2%\%FILE2%" (
    echo.
    echo [PROMPT] %FILE2% exists in Startup folder.
    echo Overwrite %FILE2%?
    choice /c YN /m "Press Y for Yes, N for No"
    if errorlevel 2 (
        echo [%time%] User chose NOT to overwrite %FILE2% >> "%LOG_FILE%"
        echo [SKIPPED] Kept existing %FILE2%.
    ) else (
        tar -xf "%ZIP_FILE%" -C "%DEST2%" "%FILE2%"
        echo [%time%] Overwrote %FILE2% in %DEST2% >> "%LOG_FILE%"
        echo [SUCCESS] %FILE2% overwritten.
    )
) else (
    tar -xf "%ZIP_FILE%" -C "%DEST2%" "%FILE2%"
    echo [%time%] Extracted %FILE2% to %DEST2% >> "%LOG_FILE%"
    echo [SUCCESS] %FILE2% deployed.
)

echo ---------------------------------------
:: Run the VBS
if exist "%DEST2%\%FILE2%" (
    echo [%time%] Launching %FILE2% >> "%LOG_FILE%"
    wscript.exe "%DEST2%\%FILE2%"
    echo [RUNNING] %FILE2% launched.
)

echo Deployment Complete. Log saved to deployment_log.txt.
echo Deployment Finished: %date% %time% >> "%LOG_FILE%"
pause