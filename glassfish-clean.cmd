@echo off
REM Undeploy duplicate apps from GlassFish (safe to run even if not deployed)
set "JAVA_HOME=C:\Program Files\Java\jdk1.8.0_202"
set "PATH=%JAVA_HOME%\bin;%PATH%"
set "AS_ADMIN=%ProgramFiles%\glassfish-4.1.1\bin\asadmin.bat"

echo Cleaning old deployments...
"%AS_ADMIN%" --port 4848 undeploy Employee_Management_System >nul 2>&1
"%AS_ADMIN%" --port 4848 undeploy EmployeeManagementSystem >nul 2>&1
"%AS_ADMIN%" --port 4848 undeploy employee-management-system >nul 2>&1
exit /b 0
