@echo off
title Push to GitHub
cd /d "%~dp0"

echo.
echo ============================================
echo   Employee Management System -> GitHub
echo ============================================
echo.
echo FIRST: Create empty repo on GitHub:
echo   https://github.com/new
echo   Name: EmployeeManagementSystem
echo.
set /p GH_USER=Enter your GitHub username: 
if "%GH_USER%"=="" (
    echo Username required.
    pause
    exit /b 1
)

if not exist ".git" (
    echo Initializing git...
    git init
)

echo.
echo Adding files...
git add .
git commit -m "Employee Management System - JSP Servlet MySQL" 2>nul
if errorlevel 1 (
    echo No new changes or commit failed.
)

git branch -M main 2>nul

git remote remove origin 2>nul
git remote add origin https://github.com/%GH_USER%/EmployeeManagementSystem.git

echo.
echo Pushing to GitHub...
git push -u origin main
if errorlevel 1 (
    echo.
    echo PUSH FAILED. Common fixes:
    echo   1. Create repo: https://github.com/new
    echo   2. Sign in: git config --global user.name "Your Name"
    echo              git config --global user.email "your@email.com"
    echo   3. Use GitHub Desktop or Personal Access Token if password fails
    pause
    exit /b 1
)

echo.
echo SUCCESS! Repo:
echo   https://github.com/%GH_USER%/EmployeeManagementSystem
echo.
echo Next: Vercel + Render - see GITHUB_PUSH.md
pause
