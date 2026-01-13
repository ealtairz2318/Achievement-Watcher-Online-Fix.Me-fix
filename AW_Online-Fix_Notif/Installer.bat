@echo off
setlocal

:: Define Source Files
set "FILE1=OnlineFix.bat"
set "FILE2=InvisibleLaunch.vbs"

:: Define Destinations
set "DEST1=C:\Users\Public\Documents\OnlineFix"
set "DEST2=C:\Users\%USERNAME%\AppData\Roaming\Microsoft\Windows\Start Menu\Programs\Startup"

:: Ensure Destination 1 exists
if not exist "%DEST1%" mkdir "%DEST1%"

echo Starting File Deployment...
echo ---------------------------------------

:: --- Process File 1 ---
if exist "%DEST1%\%FILE1%" (
    echo [INFO] %FILE1% already exists in Public Documents.
    set /p "choice1=Overwrite existing file? (Y/N): "
    if /i "%choice1%"=="Y" (
        move /y "%FILE1%" "%DEST1%\"
        echo [SUCCESS] %FILE1% overwritten.
    ) else (
        echo [SKIPPED] Kept existing %FILE1%.
    )
) else (
    if exist "%FILE1%" (
        move "%FILE1%" "%DEST1%\"
        echo [SUCCESS] Moved %FILE1%.
    )
)

:: --- Process File 2 ---
if exist "%DEST2%\%FILE2%" (
    echo [INFO] %FILE2% already exists in Startup.
    set /p "choice2=Overwrite existing file? (Y/N): "
    if /i "%choice2%"=="Y" (
        move /y "%FILE2%" "%DEST2%\"
        echo [SUCCESS] %FILE2% overwritten.
    ) else (
        echo [SKIPPED] Kept existing %FILE2%.
    )
) else (
    if exist "%FILE2%" (
        move "%FILE2%" "%DEST2%\"
        echo [SUCCESS] Moved %FILE2%.
    )
)

echo ---------------------------------------
echo Running the VBS script...

:: Run the VBS file from the Startup folder
if exist "%DEST2%\%FILE2%" (
    wscript.exe "%DEST2%\%FILE2%"
    echo [RUNNING] %FILE2% has been launched.
) else (
    echo [ERROR] Could not find %FILE2% to run.
)

echo Task Complete.
pause