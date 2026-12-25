@echo off
setlocal

if not "%~1"=="" (
    echo Usage: wtdir
    exit /b 1
)

where wezterm >nul 2>nul
if %ERRORLEVEL% neq 0 (
    echo WezTerm is not installed. Please install it first.
    exit /b 1
)

:: Clear the custom title so the Lua formatter follows the current directory.
wezterm cli set-tab-title ""
exit /b %ERRORLEVEL%
