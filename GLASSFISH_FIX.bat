@echo off
title GlassFish Fix - Clean + Build + Deploy
cd /d "%~dp0"

set "JAVA_HOME=C:\Program Files\Java\jdk1.8.0_202"
set "MVN=C:\Program Files\NetBeans 8.2\java\maven\bin\mvn.bat"

echo.
echo ============================================
echo   GlassFish Fix
echo ============================================
echo.

echo [1/5] Start XAMPP MySQL (app needs database)...
echo       XAMPP Control Panel -^> MySQL START
echo.

echo [2/5] Clean old GlassFish deployments...
call glassfish-clean.cmd

echo [3/5] Remove broken MySQL JAR from target (if any)...
if exist "target\EmployeeManagementSystem\WEB-INF\lib\mysql-connector-j-8.0.33.jar" (
    for %%F in ("target\EmployeeManagementSystem\WEB-INF\lib\mysql-connector-j-8.0.33.jar") do if %%~zF LSS 1000 del "%%F"
)

echo [4/5] Maven clean package...
call "%MVN%" -q clean package -Dskip.glassfish.deploy=true
if errorlevel 1 (
    echo BUILD FAILED
    pause
    exit /b 1
)

echo [5/5] Deploy once to GlassFish...
call deploy-glassfish.cmd
if errorlevel 1 (
    echo DEPLOY FAILED - is GlassFish running?
    pause
    exit /b 1
)

echo.
echo DONE. Open:
echo   http://localhost:8080/EmployeeManagementSystem/employeeList.jsp
echo Login first: admin / admin123  (index.jsp)
echo.
start "" "http://localhost:8080/EmployeeManagementSystem/index.jsp"
pause
