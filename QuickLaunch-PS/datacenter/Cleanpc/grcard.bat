@echo off
title GPU and Graphics Status
color 0A

echo ======================================================
echo    GPU / GRAPHICS CARD SPECIFICATIONS
echo ======================================================
echo.

powershell -NoProfile -Command "Get-CimInstance Win32_VideoController | ForEach-Object { $vram = [math]::Round($_.AdapterRAM / 1GB, 2); Write-Output ('GPU Model:      ' + $_.Name); Write-Output ('Status:         ' + $_.Status); Write-Output ('VRAM (Approx):  ' + $vram + ' GB'); Write-Output ('Driver Version: ' + $_.DriverVersion); Write-Output ('Resolution:     ' + $_.CurrentHorizontalResolution + 'x' + $_.CurrentVerticalResolution + ' @ ' + $_.CurrentRefreshRate + 'Hz'); Write-Output '------------------------------------------------------' }"

echo.
echo (Status "OK" means the GPU and drivers are working properly)
echo ======================================================
pause
exit