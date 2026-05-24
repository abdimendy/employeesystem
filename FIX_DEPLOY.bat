@echo off
title Fix GlassFish Deploy
cd /d "%~dp0"

set "JAVA_HOME=C:\Program Files\Java\jdk1.8.0_202"
set "APP_URL=http://localhost:8080/EmployeeManagementSystem/"

echo.
echo ============================================
echo   GlassFish Deploy Fix
echo ============================================
echo.

if not exist "target\EmployeeManagementSystem.war" (
    echo Building WAR...
    call "C:\Program Files\NetBeans 8.2\java\maven\bin\mvn.bat" -q package -Dskip.glassfish.deploy=true
    if errorlevel 1 (
        echo BUILD FAILED.
        pause
        exit /b 1
    )
)

echo Deploying to GlassFish...
call "%~dp0deploy-glassfish.cmd"
if errorlevel 1 (
    echo.
    echo DEPLOY FAILED. Start GlassFish: Services -^> Servers -^> GlassFish -^> Start
    echo Stop XAMPP Tomcat if port 8080 is busy.
    pause
    exit /b 1
)

timeout /t 3 /nobreak >nul
start "" "%APP_URL%"

echo.
echo Done. URL: %APP_URL%
echo Login: admin / admin123
pause
