@echo off
title CPU Diagnostics and Status
color 0A

echo ======================================================
echo    CPU / PROCESSOR INFORMATION AND STATUS
echo ======================================================
echo.

powershell -NoProfile -Command "$cpu = Get-CimInstance Win32_Processor; Write-Output ('Model:        ' + $cpu.Name); Write-Output ('Status:       ' + $cpu.Status); Write-Output ('Cores:        ' + $cpu.NumberOfCores); Write-Output ('Threads:     ' + $cpu.NumberOfLogicalProcessors); Write-Output ('Max Clock:    ' + $cpu.MaxClockSpeed + ' MHz'); Write-Output ('Current Load: ' + $cpu.LoadPercentage + ' %%')"

echo.
echo (Status "OK" means the CPU is working properly)
echo ======================================================
pause
exit