@echo off
set "JAVA_HOME=C:\Program Files\Java\jdk1.8.0_202"
set "PATH=%JAVA_HOME%\bin;%PATH%"
set "AS_ADMIN=%ProgramFiles%\glassfish-4.1.1\bin\asadmin.bat"
set "WAR=%~dp0target\EmployeeManagementSystem.war"

if not exist "%WAR%" (
    echo WAR not found: %WAR%
    exit /b 1
)

call "%~dp0glassfish-clean.cmd"

echo Deploying EmployeeManagementSystem...
"%AS_ADMIN%" --port 4848 deploy --force --name EmployeeManagementSystem "%WAR%"
exit /b %ERRORLEVEL%
