@echo off
title Employee Management System - Run
cd /d "%~dp0"

set "JAVA_HOME=C:\Program Files\Java\jdk1.8.0_202"
set "JRE_HOME=%JAVA_HOME%"
set "CATALINA_HOME=C:\xampp\tomcat"
set "APP_URL=http://localhost:8080/EmployeeManagementSystem/"

echo.
echo ============================================
echo   Employee Management System - Starting
echo   (NetBeans Run + Open Browser)
echo ============================================
echo.

echo [1/5] Building and deploying...
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0deploy.ps1"
if errorlevel 1 (
    echo.
    echo DEPLOY FAILED. Check Java/XAMPP paths in deploy.ps1
    pause
    exit /b 1
)

echo.
echo [2/5] Starting MySQL (if needed)...
powershell -NoProfile -Command ^
  "$ok = (Test-NetConnection localhost -Port 3306 -WarningAction SilentlyContinue).TcpTestSucceeded; ^
   if (-not $ok) { Start-Process -FilePath 'C:\xampp\mysql_start.bat' -WindowStyle Hidden; Start-Sleep 3 }"

echo [3/5] Starting Tomcat (if needed)...
powershell -NoProfile -Command ^
  "$ok = (Test-NetConnection localhost -Port 8080 -WarningAction SilentlyContinue).TcpTestSucceeded; ^
   if (-not $ok) { ^
     $env:JAVA_HOME='%JAVA_HOME%'; $env:JRE_HOME='%JRE_HOME%'; ^
     Start-Process -FilePath 'C:\xampp\tomcat\bin\startup.bat' -WindowStyle Minimized; ^
     Start-Sleep 5 ^
   }"

echo [4/5] Waiting for server...
powershell -NoProfile -Command ^
  "$url='%APP_URL%'; $ready=$false; ^
   for ($i=0; $i -lt 45; $i++) { ^
     try { ^
       $r = Invoke-WebRequest -Uri $url -UseBasicParsing -TimeoutSec 3; ^
       if ($r.StatusCode -eq 200) { $ready=$true; break } ^
     } catch {} ^
     Start-Sleep -Seconds 2 ^
   } ^
   if (-not $ready) { Write-Host 'WARNING: Server slow or not ready. Opening browser anyway...' -ForegroundColor Yellow; exit 1 } ^
   else { Write-Host 'Server is ready.' -ForegroundColor Green }"

echo.
echo [5/5] Opening browser...
start "" "%APP_URL%"

echo.
echo ============================================
echo   App URL : %APP_URL%
echo   Login   : admin / admin123
echo ============================================
echo.
echo Keep this window open while using the app.
echo To stop Tomcat: C:\xampp\tomcat\bin\shutdown.bat
echo.
pause
