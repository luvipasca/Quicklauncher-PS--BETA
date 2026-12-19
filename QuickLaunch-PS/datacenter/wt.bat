@echo off
chcp 65001 >nul
title J.A.R.V.I.S. - Live Weather
mode con: cols=130 lines=42
color 0B

:MENU
cls
echo ==================================================================================================================================
echo                                               LIVE WEATHER (wttr.in)
echo ==================================================================================================================================
echo.
set "CITY="
set /p "CITY=Enter city name (or press Enter for auto-location): "

if "%CITY%"=="" (
    set "CITY_DISPLAY=Auto-detected location"
    set "QUERY=wttr.in"
) else (
    set "CITY_DISPLAY=%CITY%"
    set "CITY_URL=%CITY: =+%"
    set "QUERY=wttr.in/%CITY_URL%"
)

:SHOW_WEATHER
cls
echo ==================================================================================================================================
echo   WEATHER FOR: %CITY_DISPLAY%
echo ==================================================================================================================================
echo.
curl -s "%QUERY%"
echo.
echo ==================================================================================================================================
echo   [C] Change city    ^|    [R] Refresh    ^|    [X] Exit
echo ==================================================================================================================================

:CHOICE
set "OPT="
set /p "OPT=Choose [C / R / X] and press Enter: "
if /i "%OPT%"=="C" goto MENU
if /i "%OPT%"=="R" goto SHOW_WEATHER
if /i "%OPT%"=="X" exit /b
goto CHOICE