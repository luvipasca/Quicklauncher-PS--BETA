@echo off
title Pulizia Completa File Temporanei
color 0A

echo ==============================================
echo    CLEANING TEMP FILES...
echo ==============================================
echo.

:: 1. Svuota la cartella TEMP dell'utente (%TEMP%)
echo [1/3] Pulizia cartella Temp Utente...
del /f /s /q "%TEMP%\*" >nul 2>&1
for /d %%p in ("%TEMP%\*") do rmdir "%%p" /s /q >nul 2>&1

:: 2. Svuota la cartella TEMP di sistema (C:\Windows\Temp)
echo [2/3] Pulizia cartella Temp di Sistema...
del /f /s /q "C:\Windows\Temp\*" >nul 2>&1
for /d %%p in ("C:\Windows\Temp\*") do rmdir "%%p" /s /q >nul 2>&1

:: 3. Svuota la cache DNS
echo [3/3] Svuotamento cache DNS...
ipconfig /flushdns >nul 2>&1

echo.
echo ==============================================
echo    TEMP FILE ERASED SUCCESFULY!
echo ==============================================
echo (I file attualmente in uso da Windows sono stati saltati in sicurezza)
echo.
timeout /t 3 >nul
exit