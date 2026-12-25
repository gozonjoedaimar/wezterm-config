@echo off
setlocal

if /i "%~1"=="t" goto tab
if /i "%~1"=="dir" goto directory
if /i "%~1"=="p" goto project
if /i "%~1"=="init" goto initialize
if "%~1"=="" goto help
if /i "%~1"=="help" goto help
if /i "%~1"=="--help" goto help
echo Unknown command: "%~1"
call :help
exit /b 1

:tab
if "%~2"=="" goto usage_error
if not "%~3"=="" goto usage_error
call "%~dp0wttab.bat" "%~2"
exit /b %ERRORLEVEL%

:directory
if not "%~2"=="" goto usage_error
call "%~dp0wtdir.bat"
exit /b %ERRORLEVEL%

:project
if "%~2"=="" goto usage_error
if not "%~3"=="" goto usage_error
call "%~dp0wtproj.bat" "%~2"
exit /b %ERRORLEVEL%

:initialize
if not "%~2"=="" goto usage_error
call "%~dp0wtinit.bat"
exit /b %ERRORLEVEL%

:usage_error
call :help
exit /b 1

:help
echo Usage:
echo   wt t "Tab name"     Set a custom tab title
echo   wt dir              Restore the automatic dir: folder title
echo   wt p "Project name" Set a proj: project title
echo   wt init             Install the portable PowerShell prompt
exit /b 0
