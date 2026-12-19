@echo off
title Battery Health Report
color 0A

:: 1. Richiede automaticamente i permessi di Amministratore
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo Requesting Administrator privileges...
    powershell -Command "Start-Process '%~f0' -Verb RunAs"
    exit /b
)

echo Generating Windows Battery Health Report...
echo.

:: 2. Genera il report nella cartella Temp (senza nascondere gli errori)
powercfg /batteryreport /output "%TEMP%\battery-report.html"

echo.
if exist "%TEMP%\battery-report.html" (
    echo Opening report in browser...
    start "" "%TEMP%\battery-report.html"
    timeout /t 2 >nul
) else (
    echo [ERROR] Could not generate report. (Are you on a Desktop PC?)
    pause
)
exit
