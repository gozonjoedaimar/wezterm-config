@echo off
setlocal

if "%~1"=="" (
    echo Usage: wtproj "Project name"
    exit /b 1
)
if not "%~2"=="" (
    echo Usage: wtproj "Project name"
    exit /b 1
)

where wezterm >nul 2>nul
if %ERRORLEVEL% neq 0 (
    echo WezTerm is not installed. Please install it first.
    exit /b 1
)

wezterm cli set-tab-title "proj: %~1"
exit /b %ERRORLEVEL%
