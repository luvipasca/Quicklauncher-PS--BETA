@echo off
title Full Network and Wi-Fi Reset
color 0A

:: 1. Richiede automaticamente i permessi di Amministratore
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo Requesting Administrator privileges...
    powershell -Command "Start-Process '%~f0' -Verb RunAs"
    exit /b
)

echo ======================================================
echo    RESETTING NETWORK ADAPTERS AND DNS CACHE...
echo ======================================================
echo.

echo [1/4] Flushing DNS Cache...
ipconfig /flushdns >nul 2>&1

echo [2/4] Releasing current IP Address...
ipconfig /release >nul 2>&1

echo [3/4] Renewing IP Address...
ipconfig /renew >nul 2>&1

echo [4/4] Resetting Winsock and TCP/IP stack...
netsh winsock reset >nul 2>&1
netsh int ip reset >nul 2>&1

echo.
echo ======================================================
echo    NETWORK RESET COMPLETED!
echo ======================================================
echo (If issues persist, a quick PC restart is recommended)
pause
exit
