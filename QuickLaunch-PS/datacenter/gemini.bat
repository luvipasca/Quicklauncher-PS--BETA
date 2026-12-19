@echo off
setlocal EnableExtensions

set "APP_URL=https://gemini.google.com"
set "APP_FOUND="

:: 1. Controlla installazioni desktop/Store/PWA comuni
for %%P in (
    "%LocalAppData%\Microsoft\WindowsApps\Gemini.exe"
    "%LocalAppData%\Programs\Gemini\Gemini.exe"
    "%ProgramFiles%\Gemini\Gemini.exe"
    "%ProgramFiles(x86)%\Gemini\Gemini.exe"
) do (
    if exist "%%~P" (
        start "" "%%~P"
        goto :eof
    )
)

:: 2. Controlla tramite Start Apps (Microsoft Store / UWP / PWA)
for /f "usebackq delims=" %%A in (`powershell -NoProfile -Command "Get-StartApps | Where-Object { $_.Name -match 'Gemini' } | Select-Object -First 1 -ExpandProperty AppID"`) do (
    set "APP_FOUND=%%A"
)

if defined APP_FOUND (
    start "" "explorer.exe" "shell:AppsFolder\%APP_FOUND%"
) else (
    start "" "%APP_URL%"
)

endlocal