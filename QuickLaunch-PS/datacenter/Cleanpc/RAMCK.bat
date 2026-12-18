@echo off
title Windows Memory Diagnostic (RAM Check)
color 0A

echo ======================================================
echo    WINDOWS MEMORY DIAGNOSTIC TOOL
echo ======================================================
echo This tool will check your RAM for hardware errors.
echo Note: A system restart is required to run the test.
echo.
echo Opening Windows Memory Diagnostic...

start "" mdsched.exe

timeout /t 3 >nul
exit
