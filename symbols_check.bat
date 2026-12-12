@echo off
echo ===================================================
echo SCANNING FOR BROKEN SYMBOLS (SAFE MODE)
echo ===================================================
echo.

set count=0

echo Checking Root Folder...
findstr /M /C:"ðŸ" /C:"â€" /C:"Ã¢" /C:"ï¿½" *.html
if %errorlevel% equ 0 (
    echo [ISSUES FOUND IN ROOT FOLDER]
) else (
    echo Root Folder is CLEAN.
)

echo.
echo Checking International Folder...
findstr /M /C:"ðŸ" /C:"â€" /C:"Ã¢" /C:"ï¿½" international\*.html
if %errorlevel% equ 0 (
    echo [ISSUES FOUND IN INTERNATIONAL FOLDER]
) else (
    echo International Folder is CLEAN.
)

echo.
echo Checking Finance Folder...
findstr /M /C:"ðŸ" /C:"â€" /C:"Ã¢" /C:"ï¿½" finance\*.html
if %errorlevel% equ 0 (
    echo [ISSUES FOUND IN FINANCE FOLDER]
) else (
    echo Finance Folder is CLEAN.
)

echo.
echo Checking Blog Folder...
findstr /M /C:"ðŸ" /C:"â€" /C:"Ã¢" /C:"ï¿½" blog\*.html
if %errorlevel% equ 0 (
    echo [ISSUES FOUND IN BLOG FOLDER]
) else (
    echo Blog Folder is CLEAN.
)

echo.
echo Checking Exams Folder...
findstr /M /C:"ðŸ" /C:"â€" /C:"Ã¢" /C:"ï¿½" exams\*.html
if %errorlevel% equ 0 (
    echo [ISSUES FOUND IN EXAMS FOLDER]
) else (
    echo Exams Folder is CLEAN.
)

echo.
echo ===================================================
echo SCAN COMPLETE. Press any key to exit.
pause >nul