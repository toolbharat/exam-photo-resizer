@echo off
setlocal enabledelayedexpansion
echo ===================================================
echo SAFE CHECK: Scanning HTML files for broken symbols...
echo (Yeh script kisi bhi file ko change ya delete NAHI karegi)
echo ===================================================
echo.

set count=0

for /r %%f in (*.html) do (
    rem Kharab symbols (jaise Ã¢, â€, ï¿½) ko check karna
    findstr /C:"Ã¢" /C:"â€" /C:"ï¿½" /C:"ð" "%%f" >nul
    if !errorlevel! equ 0 (
        echo [ISSUE FOUND] - File: %%f
        set /a count+=1
    )
)

echo.
echo ===================================================
if !count! equ 0 (
    echo All Good! Kisi bhi file mein kharab symbol nahi mila.
) else (
    echo Total !count! files mein symbol issue mila hai.
)
echo ===================================================
echo.
echo Check complete. Press any key to exit.
pause >nul