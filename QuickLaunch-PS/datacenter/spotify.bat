@echo off
setlocal EnableExtensions

set "APP_URL=https://open.spotify.com"
set "APP_FOUND="

:: 1. Controlla installazioni desktop/Store comuni
for %%P in (
    "%AppData%\Spotify\Spotify.exe"
    "%LocalAppData%\Microsoft\WindowsApps\Spotify.exe"
    "%ProgramFiles%\Spotify\Spotify.exe"
    "%ProgramFiles(x86)%\Spotify\Spotify.exe"
) do (
    if exist "%%~P" (
        start "" "%%~P"
        goto :eof
    )
)

:: 2. Controlla tramite Start Apps (Microsoft Store / UWP)
for /f "usebackq delims=" %%A in (`powershell -NoProfile -Command "Get-StartApps | Where-Object { $_.Name -match 'Spotify' } | Select-Object -First 1 -ExpandProperty AppID"`) do (
    set "APP_FOUND=%%A"
)

if defined APP_FOUND (
    start "" "explorer.exe" "shell:AppsFolder\%APP_FOUND%"
) else (
    start "" "%APP_URL%"
)

endlocal