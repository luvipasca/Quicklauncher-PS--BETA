@echo off
title Network & IP Info
color 0A
echo ======================================================
echo    NETWORK DIAGNOSTICS
echo ======================================================
echo [Local IP Address]:
ipconfig | findstr /i "IPv4"
echo.
echo [Public IP Address]:
curl -s ifconfig.me
echo.
echo.
echo [Connection Test (Ping Google)]:
ping -n 3 8.8.8.8
echo ======================================================
pause
exit
