@echo off
cd /d "%~dp0"
if "%PORT%"=="" set "PORT=5173"
set "PS_EXE=powershell.exe"
if exist "%ProgramFiles%\PowerShell\7\pwsh.exe" (
    set "PS_EXE=%ProgramFiles%\PowerShell\7\pwsh.exe"
) else if exist "%LOCALAPPDATA%\Microsoft\WindowsApps\pwsh.exe" (
    set "PS_EXE=%LOCALAPPDATA%\Microsoft\WindowsApps\pwsh.exe"
)
"%PS_EXE%" -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\ctl.ps1" %*
set "EXIT_CODE=%errorlevel%"
if "%EXIT_CODE%"=="9009" goto :fallback_ps
if "%EXIT_CODE%"=="9020" goto :fallback_ps
goto :after_ps
:fallback_ps
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\ctl.ps1" %*
set "EXIT_CODE=%errorlevel%"
:after_ps
if %EXIT_CODE% neq 0 (
    echo.
    echo ======================================================================
    echo [CRASH] Script terminated abnormally with exit code: %EXIT_CODE%
    echo Timestamp: %date% %time%
    echo ======================================================================
    echo [%date% %time%] scripts\ctl.ps1 failed with exit code: %EXIT_CODE% >> "%~dp0launcher_crash.log"
    pause
    exit /b %EXIT_CODE%
)
