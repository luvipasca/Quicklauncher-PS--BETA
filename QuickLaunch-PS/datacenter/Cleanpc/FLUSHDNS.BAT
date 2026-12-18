@echo off
title Svuota Cache DNS
color 0A

echo Svuotamento cache DNS di Windows in corso...
echo.

ipconfig /flushdns

echo.
echo ==============================================
echo    OPERAZIONE COMPLETATA!
echo ==============================================
timeout /t 3 >nul
exit