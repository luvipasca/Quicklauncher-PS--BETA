@echo off
title Motherboard and BIOS Status
color 0A

echo ======================================================
echo    MOTHERBOARD AND BIOS SPECIFICATIONS
echo ======================================================
echo.

powershell -NoProfile -Command "$mb = Get-CimInstance Win32_BaseBoard; $bios = Get-CimInstance Win32_BIOS; Write-Output ('Manufacturer: ' + $mb.Manufacturer); Write-Output ('Model:        ' + $mb.Product); Write-Output ('Status:       ' + $mb.Status); Write-Output ('Serial Num:   ' + $mb.SerialNumber); Write-Output ('BIOS Version: ' + $bios.SMBIOSBIOSVersion); Write-Output ('BIOS Date:    ' + $bios.ReleaseDate.ToString('yyyy-MM-dd'))"

echo.
echo (Status "OK" means the Motherboard is working properly)
echo ======================================================
pause
exit