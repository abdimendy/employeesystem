@echo off
title Deploy Frontend to Vercel
cd /d "%~dp0"
set "BACKEND_URL=https://employee-management-system.onrender.com"
if not "%1"=="" set "BACKEND_URL=%1"
echo BACKEND_URL=%BACKEND_URL%
call npm run build
node scripts\write-vercel-dist-config.js
npx vercel deploy vercel-dist --prod --yes --scope mahdi-abdi
echo.
echo LIVE: https://vercel-dist-psi.vercel.app
pause
