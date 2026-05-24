@echo off
title Deploy Backend to Render
cd /d "%~dp0"

echo.
echo ============================================
echo   Render Backend Deploy
echo ============================================
echo.
echo STEP 1 - GitHub (required once):
echo   1. https://github.com/new  -> EmployeeManagementSystem
echo   2. Run GITHUB_PUSH.bat
echo.
echo STEP 2 - Free MySQL (pick one):
echo   - https://railway.app  -> New MySQL
echo   - https://aiven.io     -> MySQL free trial
echo   Import: database\employee_db.sql
echo.
echo STEP 3 - Render:
echo   1. https://dashboard.render.com/blueprints
echo   2. New Blueprint Instance -> connect GitHub repo
echo   3. Set DB_URL, DB_USER, DB_PASSWORD when asked
echo   4. Wait ~10 min for Docker build
echo.
echo STEP 4 - Link Vercel:
echo   Copy Render URL (e.g. https://employee-management-system.onrender.com)
echo   Vercel -> vercel-dist -> Settings -> BACKEND_URL
echo   Run: DEPLOY_VERCEL.bat YOUR_RENDER_URL
echo.

set /p OPEN=Open Render Blueprint page now? [Y/n]: 
if /i "%OPEN%"=="n" goto :api
start https://dashboard.render.com/blueprints
start https://railway.app/new

:api
if not "%RENDER_API_KEY%"=="" (
    echo Trying Render API deploy...
    powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\render-api-deploy.ps1"
    goto :end
)

echo.
echo OPTIONAL - API deploy (no browser):
echo   1. Render Dashboard -> Account Settings -> API Keys -> Create
echo   2. set RENDER_API_KEY=rnd_xxxx
echo   3. Run this bat again
echo.

:end
pause
