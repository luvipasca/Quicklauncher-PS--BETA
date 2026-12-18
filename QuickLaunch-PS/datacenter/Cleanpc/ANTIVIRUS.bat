@echo off
title Windows Defender Quick Scan
color 0A

echo ======================================================
echo    STARTING WINDOWS DEFENDER QUICK SCAN...
echo ======================================================
echo Scanning critical system areas for malware.
echo Please wait until the scan finishes...
echo.

"%ProgramFiles%\Windows Defender\MpCmdRun.exe" -Scan -ScanType 1

echo.
echo ======================================================
echo    SCAN COMPLETED!
echo ======================================================
pause
exit