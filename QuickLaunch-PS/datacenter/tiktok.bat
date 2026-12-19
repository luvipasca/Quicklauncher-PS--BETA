@echo off
setlocal EnableExtensions

set "TIKTOK_URL=https://www.tiktok.com"
set "APP_FOUND="

:: 1. Controlla installazioni desktop/Store/PWA comuni
for %%P in (
    "%LocalAppData%\Microsoft\WindowsApps\TikTok.exe"
    "%LocalAppData%\Programs\TikTok\TikTok.exe"
    "%ProgramFiles%\TikTok\TikTok.exe"
    "%ProgramFiles(x86)%\TikTok\TikTok.exe"
) do (
    if exist "%%~P" (
        start "" "%%~P"
        goto :eof
    )
)

:: 2. Controlla tramite Start Apps (Microsoft Store / UWP)
for /f "usebackq delims=" %%A in (`powershell -NoProfile -Command "Get-StartApps | Where-Object { $_.Name -match 'TikTok' } | Select-Object -First 1 -ExpandProperty AppID"`) do (
    set "APP_FOUND=%%A"
)

if defined APP_FOUND (
    start "" "explorer.exe" "shell:AppsFolder\%APP_FOUND%"
) else (
    start "" "%TIKTOK_URL%"
)

endlocal