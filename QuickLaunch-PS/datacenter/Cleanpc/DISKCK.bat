@echo off
title Drive Health Check (SMART)
color 0A
echo ======================================================
echo    CHECKING HARD DRIVE / SSD HEALTH STATUS...
echo ======================================================
echo.
wmic diskdrive get model,status
echo.
echo (Status "OK" means the drive is healthy)
echo ======================================================
pause
exit
