@echo off
title Reboot Directly to BIOS/UEFI
color 0C

:: 1. Richiede automaticamente i permessi di Amministratore
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo Requesting Administrator privileges...
    powershell -Command "Start-Process '%~f0' -Verb RunAs"
    exit /b
)

echo ======================================================
echo    WARNING: DIRECT REBOOT TO BIOS / UEFI
echo ======================================================
echo Your PC will restart immediately and enter the BIOS.
echo Make sure all your work is saved before continuing!
echo.

choice /c YN /m "Are you sure you want to reboot into BIOS now? (Y/N)"
if errorlevel 2 exit /b

echo.
echo Rebooting into BIOS/UEFI...
shutdown /r /fw /f /t 0
exit