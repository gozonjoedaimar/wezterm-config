@echo off
setlocal

if not "%~1"=="" (
    echo Usage: wt init
    exit /b 1
)

powershell.exe -NoProfile -File "%~dp0..\powershell\install-profile.ps1"
exit /b %ERRORLEVEL%
