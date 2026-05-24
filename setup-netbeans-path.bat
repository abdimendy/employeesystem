@echo off
REM Creates path without spaces so NetBeans in-place deploy works
set "LINK=C:\Projects\EmployeeManagementSystem"
set "TARGET=%~dp0"
if "%TARGET:~-1%"=="\" set "TARGET=%TARGET:~0,-1%"

if exist "%LINK%" (
    echo Already exists: %LINK%
    echo Open this folder in NetBeans: File -^> Open Project
    pause
    exit /b 0
)

if not exist "C:\Projects" mkdir "C:\Projects"
mklink /J "%LINK%" "%TARGET%"
if errorlevel 1 (
    echo Failed. Right-click this file -^> Run as administrator
    pause
    exit /b 1
)

echo.
echo SUCCESS. In NetBeans open:
echo   %LINK%
echo.
pause
