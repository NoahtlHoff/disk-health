
@REM restart if not admin
net session >nul 2>nul
if %errorlevel% neq 0 (
    powershell -Command "Start-Process '%~f0' -Verb RunAs"
    exit /b
)

@REM run powerscript
powershell.exe -ExecutionPolicy Bypass -File "%~dp0Get-DiskHealth.ps1"
pause