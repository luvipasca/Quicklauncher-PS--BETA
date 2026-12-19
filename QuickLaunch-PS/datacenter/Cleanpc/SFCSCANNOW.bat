@echo off
title System File Checker (SFC)
color 0A

:: Check for Administrator privileges and request them automatically if missing
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo Requesting Administrator privileges...
    powershell -Command "Start-Process '%~f0' -Verb RunAs"
    exit /b
)

echo ======================================================
echo    STARTING SYSTEM FILE INTEGRITY SCAN (SFC)
echo ======================================================
echo This process may take a few minutes.
echo Please do not close this window until it finishes.
echo.

sfc /scannow

echo.
echo ======================================================
echo    SCAN COMPLETED!
echo ======================================================
pause
exit
